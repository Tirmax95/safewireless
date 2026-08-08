# SafeWireless — Flujo y estructura del proyecto

Documento de referencia del repositorio [`Tirmax95/safewireless`](https://github.com/Tirmax95/safewireless).

Describe el estado real del código, la estructura de carpetas y el flujo de trabajo.  
Última revisión: documentación de estructura + controles de higiene/seguridad del repositorio.  
Ver también: [Auditoría de seguridad y mejoras](./AUDITORIA-SEGURIDAD-Y-MEJORAS.md).

---

## 1. Resumen del proyecto

| Campo | Valor |
| --- | --- |
| Nombre | **safewireless** |
| Repositorio | `https://github.com/Tirmax95/safewireless` |
| Descripción en GitHub | `prueba` |
| Rama por defecto | `main` |
| Lenguajes / runtime | Ninguno aún (sin código de aplicación) |
| Licencia | No definida |
| Estado | Bootstrap / repositorio inicial |

**SafeWireless** es un repositorio en fase inicial. Hoy no contiene aplicación, API, frontend ni infraestructura desplegable: solo el README raíz y esta documentación.

Cualquier flujo de “producto” (usuario → app → backend → datos) **aún no existe en código**. Lo que sí existe y se documenta aquí es el flujo de trabajo del repositorio y la estructura actual.

---

## 2. Estructura del proyecto (detalle)

### 2.1 Árbol de directorios

```text
safewireless/
├── README.md                              # Identidad y enlaces
├── SECURITY.md                            # Política de reporte de vulnerabilidades
├── .env.example                           # Contrato de variables (sin secretos)
├── .editorconfig                          # Formato de archivos
├── .gitignore                             # Ignora secretos, deps y basura
├── docs/
│   ├── FLUJO-Y-ESTRUCTURA.md              # Este documento
│   └── AUDITORIA-SEGURIDAD-Y-MEJORAS.md   # Hallazgos y correcciones
├── scripts/
│   └── check-repo-hygiene.sh              # Checks locales / CI
└── .github/
    ├── dependabot.yml                     # Updates automáticos
    ├── workflows/repo-hygiene.yml         # CI de higiene
    └── ISSUE_TEMPLATE/security_report.yml # Plantilla de reporte
```

### 2.2 Archivos y carpetas, uno por uno

#### `README.md` (raíz)

- **Rol:** Punto de entrada humano del repositorio.
- **Contenido actual:** identidad, enlaces a docs/seguridad y comando de higiene.
- **Quién lo usa:** cualquiera que abra el repo en GitHub o lo clone localmente.

#### `SECURITY.md`

- **Rol:** Canal y reglas para reportar vulnerabilidades de forma responsable.

#### `.gitignore` / `.env.example` / `.editorconfig`

- **Rol:** Prevenir commits de secretos, definir contrato de env y unificar formato.

#### `docs/`

- **Rol:** Documentación de diseño, operación y auditoría.
- **Contenido actual:** este archivo + `AUDITORIA-SEGURIDAD-Y-MEJORAS.md`.
- **Convención:** guías largas aquí; `README.md` como resumen con enlaces.

#### `docs/FLUJO-Y-ESTRUCTURA.md`

- **Rol:** Fuente de verdad sobre estructura y flujos mientras el proyecto crece.
- **Mantenimiento:** actualizar este archivo cuando se añadan carpetas, servicios o flujos reales.

#### `scripts/check-repo-hygiene.sh` y `.github/`

- **Rol:** Automatizar checks anti-secretos, Dependabot y plantillas de seguridad.

### 2.3 Lo que aún no existe (y por qué importa)

Estas piezas son habituales en un proyecto de software y **hoy no están presentes**:

| Pieza | Estado | Efecto |
| --- | --- | --- |
| Código fuente (`src/`, `app/`, etc.) | Ausente | No hay runtime que ejecutar |
| Dependencias (`package.json`, `requirements.txt`, `go.mod`, …) | Ausente | No hay instalación de libs |
| Tests de aplicación | Ausente | No hay verificación de producto |
| CI de higiene (`.github/workflows/repo-hygiene.yml`) | Presente | Anti-secretos / baseline |
| Contenedores (`Dockerfile`, `compose`) | Ausente | No hay empaquetado/despliegue local |
| Config / secretos de ejemplo (`.env.example`) | Presente | Contrato sin secretos reales |
| Controles de higiene (`.gitignore`, SECURITY, Dependabot) | Presente | Mitigan fugas futuras |
| Licencia (`LICENSE`) | Ausente | Uso/redistribución no declarados (decisión del owner) |

---

## 3. Flujo actual del repositorio

Como no hay aplicación, el flujo operativo real es el de Git + GitHub.

### 3.1 Diagrama del flujo actual

```mermaid
flowchart TD
    A[Desarrollador / agente] --> B[Clonar o abrir el repo]
    B --> C[Leer README.md]
    C --> D[Leer docs/FLUJO-Y-ESTRUCTURA.md]
    D --> E{¿Hay cambios?}
    E -->|No| F[Fin: solo consulta]
    E -->|Sí| G[Crear rama feature]
    G --> H[Editar / añadir archivos]
    H --> I[git add + git commit]
    I --> J[git push origin rama]
    J --> K[Abrir Pull Request hacia main]
    K --> L[Revisión]
    L --> M[Merge a main]
    M --> N[main actualizado en GitHub]
```

### 3.2 Flujo paso a paso

1. **Obtener el código**
   - Clonar: `git clone https://github.com/Tirmax95/safewireless.git`
   - O trabajar en un entorno ya montado sobre `/workspace` (agentes cloud).

2. **Orientarse**
   - Empezar por `README.md` (identidad).
   - Continuar por `docs/FLUJO-Y-ESTRUCTURA.md` (estructura y flujo).

3. **Trabajar en una rama**
   - La rama base es `main`.
   - Crear rama de trabajo (ejemplo): `git checkout -b cursor/descripcion-corta-c0a0`.

4. **Registrar cambios**
   - `git add <archivos>`
   - `git commit -m "mensaje claro"`
   - `git push -u origin <rama>`

5. **Integrar**
   - Abrir Pull Request hacia `main`.
   - Revisar, aprobar y fusionar.
   - Tras el merge, `main` refleja el nuevo estado del proyecto.

### 3.3 Flujo de lectura recomendado para un nuevo colaborador

```text
1. README.md
2. docs/FLUJO-Y-ESTRUCTURA.md   ← estás aquí
3. (futuro) docs de arquitectura / API / despliegue
4. (futuro) código de entrada de la app
```

---

## 4. Flujo de producto (objetivo / aún no implementado)

Cuando exista código, un flujo típico para un producto tipo “SafeWireless” podría verse así.  
Esto es una **guía orientativa**, no una implementación actual.

```mermaid
flowchart LR
    U[Usuario / dispositivo] --> C[Cliente UI o app]
    C --> A[API / backend]
    A --> S[Servicios de dominio]
    S --> D[(Persistencia)]
    S --> X[Integraciones externas]
    A --> O[Observabilidad: logs / métricas]
```

### 4.1 Capas candidatas (cuando se implemente)

| Capa | Responsabilidad | Ejemplos de ubicación |
| --- | --- | --- |
| Presentación | UI, rutas, formularios | `apps/web/`, `src/ui/` |
| API | HTTP/WebSocket, auth, validación | `apps/api/`, `src/api/` |
| Dominio | Reglas de negocio SafeWireless | `src/domain/`, `packages/core/` |
| Infraestructura | DB, colas, proveedores | `src/infra/`, `packages/db/` |
| Ops | CI, Docker, IaC | `.github/`, `deploy/`, `infra/` |

Hasta que esas carpetas existan, **no hay flujo de request/response ni datos en runtime**.

---

## 5. Estructura objetivo sugerida (para crecer sin caos)

Cuando se añada la primera funcionalidad real, conviene fijar una estructura explícita. Ejemplo para un monorepo ligero:

```text
safewireless/
├── README.md
├── docs/
│   ├── FLUJO-Y-ESTRUCTURA.md
│   └── adr/                      # Decisiones de arquitectura
├── apps/
│   ├── web/                      # Frontend
│   └── api/                      # Backend
├── packages/
│   └── shared/                   # Tipos/utilidades compartidas
├── scripts/                      # Automatizaciones locales
└── .github/
    └── workflows/                # CI
```

Reglas prácticas:

- **Una responsabilidad por carpeta de primer nivel.**
- **El README no sustituye a `docs/`**: resumen corto + enlaces.
- **Actualizar este documento** al introducir cada capa nueva (qué hace, cómo fluye).

---

## 6. Convenciones de ramas y cambios

Patrones alineados con el trabajo actual en el repo:

| Concepto | Convención |
| --- | --- |
| Rama base | `main` |
| Ramas de trabajo | `cursor/<descripcion-kebab>-c0a0` (u otro prefijo de equipo) |
| Commits | Mensajes descriptivos en imperativo o enunciado claro |
| Integración | Pull Request → revisión → merge a `main` |
| Docs | Español en este documento; mantener consistencia con el resto del repo |

---

## 7. Cómo verificar el estado del proyecto

Comandos útiles para confirmar la estructura y el flujo Git:

```bash
# Ver árbol de archivos versionados
git ls-tree -r HEAD --name-only

# Estado de trabajo
git status

# Historial reciente
git log --oneline -10

# Rama actual y remotes
git branch -vv
git remote -v
```

Interpretación hoy:

- Si solo aparecen `README.md` y `docs/FLUJO-Y-ESTRUCTURA.md`, el proyecto sigue en fase bootstrap.
- Si aparecen `package.json`, `src/`, `apps/`, etc., actualizar las secciones 2 y 4 de este documento.

---

## 8. Checklist al evolucionar el proyecto

Cuando se añada código real, completar y marcar:

- [x] Añadir `.env.example`, `.gitignore`, `SECURITY.md` y CI de higiene.
- [ ] Elegir y añadir `LICENSE`.
- [ ] Definir stack (lenguaje, framework, empaquetado).
- [ ] Crear punto de entrada ejecutable (script `dev` / `start`).
- [ ] Añadir tests de aplicación mínimos y cómo correrlos.
- [ ] Ampliar CI con lint + test de producto en PR.
- [ ] Actualizar `README.md` con instalación y arranque de la app.
- [ ] Actualizar este archivo con el flujo de request real (endpoints, módulos, datos).

---

## 9. Mapa mental rápido

```text
                    safewireless (hoy)
                           │
           ┌───────────────┴───────────────┐
           │                               │
      Identidad                       Documentación
      README.md                       docs/FLUJO-Y-ESTRUCTURA.md
           │                               │
           └───────────────┬───────────────┘
                           │
                    Flujo operativo
                 clone → rama → commit
                   → PR → merge main
                           │
                           ▼
              (pendiente) flujo de producto
                 UI → API → dominio → datos
```

---

## 10. Conclusión

- **Estructura actual:** mínima — `README.md` + `docs/`.
- **Flujo actual:** flujo de colaboración Git/GitHub (rama → commit → PR → `main`).
- **Flujo de producto:** no implementado; la sección 4 describe el mapa objetivo.
- **Próximo paso natural:** elegir stack, crear el primer módulo ejecutable y actualizar este documento con el flujo real de esa pieza.
