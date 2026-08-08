# Política de seguridad — SafeWireless

Agradecemos los reportes responsables de vulnerabilidades.

## Cómo reportar

**No abras un issue público** con detalles explotables.

Opciones:

1. **Preferido:** email a `tirmax95@gmail.com` con asunto `[SECURITY] safewireless`.
2. **Alternativa:** abre un issue usando la plantilla *Security report* **sin** incluir exploits, tokens ni datos sensibles; indica que enviarás el detalle por canal privado.

Incluye, si puedes:

- Descripción del impacto
- Pasos para reproducir
- Versión / commit afectado
- Posible mitigación

## Compromiso de respuesta

| Etapa | Objetivo |
| --- | --- |
| Acuse de recibo | ≤ 72 horas |
| Evaluación inicial | ≤ 7 días |
| Fix o plan público | Según severidad (críticos con prioridad máxima) |

## Alcance

En este momento el repositorio es principalmente documentación y controles de higiene.  
Cuando exista código de aplicación, esta política cubre:

- Filtración de secretos
- Fallos de autenticación / autorización
- Inyección, XSS y corrupción de datos
- Dependencias con CVEs explotables en el contexto del proyecto

Fuera de alcance (salvo abuso claro):

- DoS volumétrico contra infra de terceros
- Reportes sin impacto demostrable
- Vulnerabilidades solo en forks no sincronizados

## Divulgación

Pedimos no publicar detalles explotables hasta que exista un fix o acuerdo de divulgación.  
Créditos: con tu permiso, reconoceremos el reporte en el changelog o release notes.
