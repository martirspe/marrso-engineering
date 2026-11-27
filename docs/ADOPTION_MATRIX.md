# Estado de adopción

Snapshot local del 26-11-2026. `Inventariado` significa presencia de archivos, no verificación de producción. La aplicación `marrso` tiene un piloto **local** de configuración. Ningún proyecto tiene despliegue MDS publicado.

| Proyecto | Perfil observado | Estado MDS | Siguiente verificación |
|---|---|---|---|
| agopify | npm workspaces, Compose, PostgreSQL/Redis/Qdrant | Inventariado | Contrato de variables por servicio y volúmenes |
| aloja | npm workspaces, Compose, PostgreSQL/Redis | Inventariado | Cobertura de plantillas y despliegue Cloudflare |
| cotizador | Python/exportador local | Inventariado | Confirmar si necesita contrato de entorno mínimo |
| gohabix | npm workspaces, Compose, Prisma, VPS | Inventariado | Estado productivo y restauración |
| htg | Angular sin Git en raíz | Inventariado | Confirmar checkout y destino |
| marrso | Angular SSR, Compose de un servicio | Piloto local de entorno | Confirmar producción; CI, digest y staging posteriores |
| mindiq | Angular/NestJS, Compose y cPanel | Inventariado | Elegir destino vigente y contratos por proveedor |
| mycv | Angular/NestJS sin Git en raíz | Inventariado | Confirmar checkout y operación real |
| n8n-workflows | Workflows JSON por cliente | Inventariado | Credenciales y proceso de publicación en n8n |
| reclamofacil | Angular/Express, Compose, MySQL/Redis | Inventariado | Persistencia y migraciones antes de cambios |
| vampireza | Angular/NestJS, Compose, PostgreSQL | Inventariado | Pago, backup y configuración de runtime |
| zendix | Angular/NestJS, Compose, PostgreSQL/Redis | Inventariado | Secretos por archivo y workflow de deploy |

La evidencia detallada está en la evaluación local separada. Este registro se actualiza tras cada PR de adopción; no se interpreta como certificación de seguridad.
