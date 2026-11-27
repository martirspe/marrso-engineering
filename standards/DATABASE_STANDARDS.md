# Datos y migraciones

- El esquema y la herramienta actuales de cada producto gobiernan sus datos. No cambiar PostgreSQL, MySQL, Prisma o Sequelize por estandarización.
- Toda migración tiene alcance, compatibilidad entre versión anterior/nueva, prueba en datos representativos y camino de recuperación.
- En datos multi-tenant, cada consulta y restricción de propiedad usa contexto de tenant verificado; los índices y claves compuestas protegen ese aislamiento cuando corresponde.
- Cambios destructivos usan etapas expand/contract. Backup antes de aplicar y restauración ensayada en entorno aislado. Un rollback de imagen no revierte datos.
- Las migraciones productivas se ejecutan una vez desde etapa controlada; seed de demo/test queda separado y desactivado por defecto en producción.
- Nombres de volúmenes y bases existentes no se cambian sin inventario de persistencia y prueba de recuperación.

Las reglas detalladas de cada ORM viven en el repositorio del producto. Ver [operación](OPERATIONS.md) y [despliegue](DEPLOYMENT_STANDARDS.md).
