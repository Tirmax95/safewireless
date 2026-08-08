# safewireless

Repositorio en fase inicial (bootstrap). Hoy contiene documentación y controles de higiene/seguridad del repo; aún no hay código de aplicación.

## Documentación

- [Flujo y estructura del proyecto](docs/FLUJO-Y-ESTRUCTURA.md)
- [Auditoría de seguridad y mejoras](docs/AUDITORIA-SEGURIDAD-Y-MEJORAS.md)
- [Política de seguridad](SECURITY.md)

## Higiene local

```bash
./scripts/check-repo-hygiene.sh
```

## Variables de entorno

Copia `.env.example` a `.env` cuando exista aplicación. **Nunca** subas `.env` ni secretos al repositorio.
