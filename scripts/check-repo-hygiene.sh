#!/usr/bin/env bash
# Basic repository hygiene / anti-secret checks for SafeWireless.
# Exit codes: 0 = ok, 1 = findings.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

failures=0
warn() { printf 'WARN: %s\n' "$*" >&2; }
fail() { printf 'FAIL: %s\n' "$*" >&2; failures=$((failures + 1)); }
ok() { printf 'OK:   %s\n' "$*"; }

echo "== SafeWireless repo hygiene =="

# 1) Required baseline files
required_files=(
  ".gitignore"
  "SECURITY.md"
  ".env.example"
  "docs/AUDITORIA-SEGURIDAD-Y-MEJORAS.md"
  "docs/FLUJO-Y-ESTRUCTURA.md"
)
for f in "${required_files[@]}"; do
  if [[ -f "$f" ]]; then
    ok "required file present: $f"
  else
    fail "missing required file: $f"
  fi
done

# 2) Dangerous tracked paths (should never be versioned)
dangerous_patterns=(
  '.env'
  '.env.local'
  '.env.production'
  'id_rsa'
  'id_ed25519'
  'credentials.json'
)
while IFS= read -r path; do
  base="$(basename "$path")"
  for danger in "${dangerous_patterns[@]}"; do
    if [[ "$base" == "$danger" || "$path" == *"/secrets/"* ]]; then
      fail "tracked sensitive path: $path"
    fi
  done
done < <(git ls-files)

# 3) High-signal secret-like content in tracked text files
#    Heuristic only — not a replacement for GitHub secret scanning.
secret_regex='(-----BEGIN (RSA |OPENSSH |EC |DSA )?PRIVATE KEY-----)|(AKIA[0-9A-Z]{16})|(ghp_[A-Za-z0-9]{36})|(github_pat_[A-Za-z0-9_]{82})|(xox[baprs]-[A-Za-z0-9-]{10,})|(AIza[0-9A-Za-z_-]{35})'

mapfile -t tracked_files < <(git ls-files)
for path in "${tracked_files[@]}"; do
  # Skip binary-ish and this script's own patterns documentation if needed
  case "$path" in
    *.png|*.jpg|*.jpeg|*.gif|*.webp|*.ico|*.pdf|*.zip|*.gz|*.woff|*.woff2) continue ;;
  esac
  if ! git grep -nI -E "$secret_regex" -- "$path" >/tmp/safewireless-secret-hits.txt 2>/dev/null; then
    continue
  fi
  if [[ -s /tmp/safewireless-secret-hits.txt ]]; then
    fail "possible secret material in $path"
    cat /tmp/safewireless-secret-hits.txt >&2 || true
  fi
done

# 4) .env.example must not hold obvious real tokens
if [[ -f .env.example ]]; then
  if grep -nE '(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|sk_live_[A-Za-z0-9]+)' .env.example >/dev/null 2>&1; then
    fail ".env.example appears to contain a real-looking secret"
  else
    ok ".env.example looks free of real-looking tokens"
  fi
fi

# 5) .gitignore must ignore .env
if grep -qE '^\.env$' .gitignore 2>/dev/null || grep -qE '^\.env\b' .gitignore 2>/dev/null; then
  ok ".gitignore ignores .env"
else
  fail ".gitignore does not ignore .env"
fi

echo
if [[ "$failures" -gt 0 ]]; then
  echo "Hygiene check failed with $failures finding(s)."
  exit 1
fi

echo "Hygiene check passed."
exit 0
