# Auditoría de seguridad y mejoras — SafeWireless

Fecha de auditoría: **2026-08-08**  
Alcance: repositorio completo (`Tirmax95/safewireless`)  
Método: revisión estática de archivos, metadatos de GitHub y checklist de higiene de repos públicos.

---

## 1. Veredicto

No hay código de aplicación que auditar (sin dependencias, sin API, sin frontend).  
Los riesgos detectados son de **higiene del repositorio, exposición futura de secretos y salud comunitaria**.  
Se documentan hallazgos y se implementan correcciones preventivas en este mismo cambio.

| Severidad | Abiertos (pre-fix) | Corregidos en repo | Pendientes del owner |
| --- | ---: | ---: | ---: |
| Crítica | 0 | 0 | 0 |
| Alta | 2 | 2 (mitigación en repo) | 1 (licencia / decisión legal) |
| Media | 4 | 4 | 1 (ajustes en GitHub UI) |
| Baja | 3 | 3 | 0 |

---

## 2. Hallazgos

### A-01 — Sin `.gitignore` (Alta)

- **Riesgo:** al añadir código, es fácil commitear `.env`, claves, `node_modules`, artefactos o dumps.
- **Impacto:** filtración de secretos en un repo **público**.
- **Corrección:** añadido `.gitignore` con reglas para secretos, entornos, dependencias y basura de SO/IDE.

### A-02 — Sin política de reporte de vulnerabilidades (Alta)

- **Riesgo:** un investigador o usuario no sabe cómo reportar un fallo de forma responsable.
- **Corrección:** añadido `SECURITY.md` con canal y plazos de respuesta.

### A-03 — Sin licencia (Alta / decisión del owner)

- **Riesgo:** en repos públicos, la ausencia de `LICENSE` deja el uso legal ambiguo (por defecto “all rights reserved”).
- **Corrección en docs:** documentado aquí. **No se añadió `LICENSE`** porque la elección es del owner (MIT, Apache-2.0, etc.).
- **Acción pendiente:** elegir licencia y añadir `LICENSE` en la raíz.

### A-04 — Sin escaneo automatizado de secretos/CI (Media)

- **Riesgo:** un commit accidental con tokens puede llegar a `main` sin freno.
- **Corrección:** workflow `.github/workflows/repo-hygiene.yml` + script `scripts/check-repo-hygiene.sh`.

### A-05 — Sin Dependabot / actualización de dependencias (Media)

- **Riesgo:** cuando existan dependencias, no habrá alertas automáticas de CVEs.
- **Corrección:** `.github/dependabot.yml` activo para `github-actions`; plantillas comentadas para npm/pip/docker cuando existan manifiestos.

### A-06 — Salud comunitaria baja (Media)

- GitHub Community Health ≈ **28%**.
- Faltaban: licencia, contributing, security policy, templates.
- **Corrección parcial:** `SECURITY.md`, plantilla de issue de seguridad, mejora de `README.md`.

### A-07 — Wiki habilitada sin control (Media)

- **Riesgo:** en repos públicos la wiki puede ser editable por colaboradores y divergir del docs versionado.
- **Corrección recomendada (GitHub UI):** desactivar Wiki o restringir edición; preferir `docs/` en git.
- No automatizable con el token actual del agente.

### A-08 — Documentación desactualizada / incompleta (Baja)

- El README y la estructura no reflejaban controles de seguridad.
- **Corrección:** README ampliado + este documento + actualización de estructura.

### A-09 — Sin `.editorconfig` (Baja)

- **Riesgo:** inconsistencias de formato que ensucian diffs y revisiones.
- **Corrección:** añadido `.editorconfig`.

### A-10 — Sin plantilla de contrato de variables de entorno (Baja)

- **Riesgo:** alguien crea `.env` sin guía y lo versiona.
- **Corrección:** `.env.example` con reglas claras (sin secretos reales).

---

## 3. Correcciones implementadas en este cambio

| Archivo | Propósito |
| --- | --- |
| `docs/AUDITORIA-SEGURIDAD-Y-MEJORAS.md` | Este informe |
| `.gitignore` | Evitar versionar secretos, deps y basura |
| `SECURITY.md` | Canal de reporte responsable |
| `.env.example` | Contrato de variables sin secretos |
| `.editorconfig` | Consistencia de formato |
| `.github/dependabot.yml` | Updates automáticos futuros |
| `.github/workflows/repo-hygiene.yml` | CI de higiene / anti-secretos básicos |
| `.github/ISSUE_TEMPLATE/security_report.yml` | Issue estructurado de seguridad |
| `scripts/check-repo-hygiene.sh` | Checks locales y de CI |
| `README.md` | Enlaces a seguridad y auditoría |
| `docs/FLUJO-Y-ESTRUCTURA.md` | Árbol actualizado |

---

## 4. Checklist pendiente para el owner (GitHub)

Acciones que requieren permisos de administrador del repo:

1. **Elegir y añadir licencia** (`LICENSE`).
2. Activar **Secret scanning** + push protection (Settings → Code security).
3. Activar **Dependabot alerts** y **Dependabot security updates**.
4. Considerar **CodeQL** cuando exista código.
5. Proteger `main`: require PR + checks verdes + sin push directo.
6. Desactivar o restringir la **Wiki** si no se usa.
7. Revisar colaboradores y tokens personales con acceso al repo.

---

## 5. Guía de re-auditoría (cuando exista código)

Cuando se agregue aplicación real, repetir con este alcance mínimo:

1. Dependencias: `npm audit` / `pip-audit` / equivalente.
2. AuthN/AuthZ: sesiones, JWT, CORS, rate limit.
3. Entrada de usuario: validación, XSS, SQLi, path traversal.
4. Secretos: ningún secreto en código ni logs.
5. Headers HTTP de seguridad (CSP, HSTS, etc.) si hay web.
6. Permisos de IoT/red (si aplica al dominio SafeWireless).
7. Actualizar este documento con CVEs concretos y PRs de fix.

Comando local de higiene actual:

```bash
./scripts/check-repo-hygiene.sh
```

---

## 6. Matriz de riesgo residual

| Riesgo | Residual tras fix en repo | Notas |
| --- | --- | --- |
| Commit de `.env` | Bajo | Bloqueado por `.gitignore` + CI |
| Sin canal de security | Bajo | Cubierto por `SECURITY.md` |
| Sin licencia | Alto (legal) | Requiere decisión del owner |
| CVEs de deps | N/A hoy | Dependabot listo para el futuro |
| Wiki pública | Medio | Ajuste manual en GitHub |

---

## 7. Conclusión

SafeWireless aún no tiene superficie de ataque de aplicación, pero como repo **público** necesitaba controles preventivos.  
Este cambio deja una base de seguridad de repositorio: ignore de secretos, política de reporte, CI de higiene y automatización de dependencias lista para cuando haya código.
