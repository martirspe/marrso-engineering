# Stack tecnológico de referencia

**Estado:** preferencias para proyectos nuevos, sujetas al dominio y a evidencia. Las versiones se fijan por repositorio y se actualizan mediante PR; este documento no exige migraciones.

| Necesidad | Preferencia cuando aporta valor | Excepción normal |
|---|---|---|
| Web interactiva | TypeScript estricto y Angular, SSR si SEO/latencia lo requieren | Sitio estático o tecnología existente adecuada |
| API Node | NestJS o servidor existente con validación y contratos | Express/Fastify directo para servicio pequeño o legado estable |
| Datos relacionales | PostgreSQL y migraciones versionadas | Base actual de un producto, como MySQL de Reclamo Fácil |
| ORM | Prisma en productos que ya lo usan | Sequelize u otro ORM existente sin motivo de migración |
| Caché/colas | Redis/BullMQ solo cuando hay caso de uso | Proceso sin cola ni caché |
| Vector/RAG | Qdrant cuando recuperación vectorial es necesaria | Sin base vectorial |
| Infra/CI | Docker Compose V2 y GitHub Actions donde ya encajan | cPanel, n8n o exportador local con operación distinta |

No se fija un package manager global: el lockfile existente gobierna builds reproducibles. No se impone Tailwind, una librería de UI, DDD, Terraform u observabilidad distribuida a todos los productos. Un perfil nuevo se decide por costo total, rendimiento, seguridad y capacidad de operación, no por uniformidad visual o nominal.
