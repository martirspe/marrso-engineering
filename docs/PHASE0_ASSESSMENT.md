# Fase 0 — evaluación de ingeniería transversal

**Fecha:** 2026-11-26. **Método:** lectura local de archivos de 10 repositorios Git y dos carpetas sin `.git` en su raíz (`htg`, `mycv`). Se excluyeron dependencias, builds y artefactos generados. No se inspeccionaron valores de `.env`, historia Git, servidores ni servicios activos; no se ejecutaron scripts de aplicación, migraciones o despliegues. Esta evaluación complementa la auditoría detallada de entorno y operación conservada en `../mds-evaluation/`.

## Resumen

Los productos comparten sobre todo **problemas de ingeniería**, no necesariamente implementaciones intercambiables. Angular y Node/NestJS aparecen con frecuencia, pero `reclamofacil` usa Express/Sequelize/MySQL, `cotizador` es un exportador Python y `n8n-workflows` contiene flujos por cliente. Una migración a un stack único dañaría la independencia y añadiría riesgo sin beneficio probado. MDS es el primer estándar listo para adopciones locales; Constitución y estándares amplios son guías borrador. No hay todavía evidencia suficiente para publicar un paquete compartido de auth, pagos o IA.

## Inventario arquitectónico

| Proyecto | Forma observable | Datos / infraestructura | Contratos y riesgo principal |
|---|---|---|---|
| agopify | npm workspaces; API NestJS, consola y tienda Angular SSR | Prisma/PostgreSQL, Redis, Qdrant, Compose | Multi-tenant, pagos y agentes; preservar contratos de tienda y aislamiento. Evidencia: `AGENTS.md`, `apps/api/AGENTS.md`, `docker-compose.yml`. |
| aloja | npm workspaces; API NestJS y cliente Angular | Prisma/PostgreSQL, Redis, Compose y publicación de sitios | Editor y sitios de clientes; riesgos de aislamiento y contenido generado. Evidencia: `AGENTS.md`, `apps/api/package.json`. |
| cotizador | Python/Playwright, exportador local | Sin servidor ni base declarada | No necesita runtime web ni Compose. Evidencia: `README.md`, `requirements.txt`. |
| gohabix | npm workspaces; API NestJS y Angular | Prisma/PostgreSQL, Redis, Compose, Terraform | Discovery inmobiliario, IA y datos; contratos de búsqueda y marketplace. Evidencia: `AGENTS.md`, `apps/api/package.json`. |
| htg | Angular 17 SSR | Sin Git en raíz, sin Compose observado | Proyecto posiblemente legado; destino y propiedad por confirmar. Evidencia: `package.json`, `README.md`. |
| marrso | Angular SSR y Express | Compose de un servicio; SES y analítica | Formulario y credenciales; piloto local MDS. Evidencia: `src/server.ts`, `docker-compose.yml`. |
| mindiq | Angular y API NestJS | Prisma/PostgreSQL, Compose; VPS y cPanel documentados | Variantes de despliegue y proveedores de pago. Evidencia: `backend/package.json`, `docs/DEPLOY-VPS.md`, `docs/DEPLOY-CPANEL.md`. |
| mycv | Angular SSR y API NestJS | Sin Git en raíz ni Compose observado | Career Graph e IA; confirmar operación. Evidencia: `AGENTS.md`, `apps/api/package.json`. |
| n8n-workflows | JSON de n8n por cliente | Qdrant/S3 referidos por documentación | Secretos y despliegue pertenecen a n8n/cliente, no al repo. Evidencia: `README.md`. |
| reclamofacil | npm workspaces; frontends Angular y API Express | Sequelize/MySQL, Redis, Compose | PII, dinero y tenants; no sustituir ORM/base. Evidencia: `AGENTS.md`, `server/package.json`. |
| vampireza | npm workspaces; NestJS y Angular | Prisma/PostgreSQL, Compose | Pagos, correo y contenido; preservar contratos y backups. Evidencia: `apps/api/package.json`, `docker-compose.yml`. |
| zendix | npm workspaces; NestJS y Angular | Prisma/PostgreSQL, Redis, Compose por capas | Correo, tenant y secretos por archivo. Evidencia: `AGENTS.md`, `compose.production.yaml`. |

Las versiones, lockfiles, nombres de variables y topologías detalladas figuran en el inventario MDS anterior. El estado real de producción no puede inferirse de esta lectura.

## Funciones repetidas: oportunidades y límites

| Capacidad | Evidencia local | Qué podría compartirse | Por qué no extraer todavía |
|---|---|---|---|
| Configuración | `agopify/apps/api/src/config/env.validation.ts`, `vampireza/apps/api/src/config/env.validation.ts`, `reclamofacil/server/src/config/validateEnv.js`, `marrso/src/server-env.mts` | Esquema de metadatos, reglas de alias y tests de contrato | Los stacks y variables difieren; una dependencia runtime central haría el arranque más frágil. Prioridad: **estándar y plantilla**, no paquete. |
| Auth y sesiones | `agopify/apps/api/src/auth/`, `aloja/apps/api/src/auth/`, `zendix/apps/api/src/auth.controller.ts`, `reclamofacil/server/src/services/authSessionService.js` | Casos de prueba y checklist de seguridad | Tenancy, cookies, roles y flujos de cuenta varían. Extraer `@marrso/auth` ahora arriesga permisos y sesiones. |
| Pagos | `gohabix/apps/api/src/payment/`, `mindiq/backend/src/modules/payment/`, `reclamofacil/server/src/payments/`, `vampireza/apps/api/src/payment/` | Contrato conceptual de idempotencia, webhooks y configuración de proveedor | Montos, producto, estados y pasarelas son verdad de cada dominio. No centralizar ejecución ni credenciales. |
| Almacenamiento | `gohabix/apps/api/src/storage/`, `reclamofacil/server/src/services/storage/`, publicación en Aloja | Guía de acceso privado, URLs firmadas y pruebas | Diferentes políticas de propiedad, CDN y publicación. Evaluar adaptadores solo con dos consumidores equivalentes. |
| Correo | `marrso/src/contact-email.ts`, `reclamofacil/server/src/services/notifications/email/`, `zendix/packages/email/` | Reglas de remitente, eventos y plantillas seguras | Zendix es producto de correo; su compilador no debe convertirse en dependencia de otros por similitud nominal. |
| IA/RAG | `agopify/apps/api/src/agent-runtime/`, `gohabix/apps/api/src/`, `mycv/apps/api/src/`, JSON de n8n | Evaluaciones, límites de herramientas y trazabilidad | Objetivos y fuentes de verdad distintos (ventas, inmuebles, trayectoria, cliente). No compartir memoria o prompts de negocio. |
| Observabilidad | `gohabix/apps/api/src/observability/`, health en Compose de varias apps | Campos mínimos de log, health y runbook | No hay mediciones comparables que justifiquen instalar OpenTelemetry/Pino globalmente. |

## Seguridad y operación: prioridades verificables

1. **Configuración y secretos:** completar cobertura esquema ↔ plantilla por aplicación; no copiar credenciales. El inventario MDS encontró variables referidas en código pero ausentes de ejemplos. Esta es una brecha de reproducibilidad, no evidencia de secreto filtrado.
2. **Datos y migración:** Reclamo Fácil y proyectos Prisma requieren confirmar ejecución real de migraciones, backup y restore antes de cambiar pipelines. La presencia de scripts no demuestra recuperación probada.
3. **CI:** existen workflows en agopify, gohabix, mindiq, reclamofacil y vampireza; el workflow central Node aún no se ha ejecutado desde un consumidor. Protección de ramas, entornos, escaneos y registro no se verificaron.
4. **Identidad/tenant/pagos:** hay implementaciones locales, pero ninguna auditoría de código completa de esas fronteras en esta fase. Requieren revisión específica antes de extraer código o cambiar flujos.
5. **Despliegue:** nombres de servicios, redes y volúmenes existentes son contratos operativos. No se renuevan por estética; primero se documentan persistencia y rollback.

## Decisión de arquitectura objetivo

Mantener **multi-repositorio** con un repositorio paraguas `marrso-engineering`. Compartir principios, catálogos, plantillas y workflows versionados; dejar lógica de producto y secretos en cada aplicación. Un paquete privado requiere dos consumidores con semántica equivalente, dueño, API estable, versionamiento, pruebas de compatibilidad y menor costo total que mantener implementaciones locales. CLI o portal requieren una necesidad repetida que scripts, documentación y GitHub no resuelvan.

## Plan priorizado

| Orden | Trabajo | Evidencia de salida |
|---|---|---|
| 1 | Publicar y revisar Constitución + MDS | Commit/tag/remoto privado, enlaces y workflow CI ejecutado en PR piloto |
| 2 | Adopción local por proyecto, comenzando por menor riesgo demostrado | Contrato env validado, comandos/documentación breve y pruebas afectadas |
| 3 | Completar baseline de seguridad/recuperación de productos con datos | Restore aislado, migraciones compatibles y controles de CI observados |
| 4 | Evaluar primera extracción de código compartido | ADR con dos consumidores, API, costos, rollback y prueba de integración |
| 5 | Golden path y tooling opcional | Proyecto nuevo real creado y mantenido con menor esfuerzo medido |

## Decisiones pendientes

Dueño/organización GitHub del repo paraguas; estado productivo de cada producto; registro privado y protección de entornos; pruebas de restauración; dueños de paquetes futuros; elección del primer candidato de extracción tras medir duplicación real. Estas decisiones no bloquean el uso local de las guías, pero sí la publicación de workflows o un despliegue centralizado.
