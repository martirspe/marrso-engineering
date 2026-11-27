# Proyecto nuevo con MARRSO Engineering

Leer primero la [Engineering Constitution](../ENGINEERING_CONSTITUTION.md) y elegir el perfil tecnológico por dominio. Los pasos siguientes aplican MDS, la primera capacidad operativa del framework.

1. Definir cómo se ejecuta y despliega el proyecto según [Desarrollo local](../standards/LOCAL_DEVELOPMENT.md): apps en el host con recarga nativa e infraestructura necesaria en Docker. Seleccionar solo las capacidades necesarias; no crear Docker, base de datos o Terraform por plantilla.
2. Elegir nombres del [catálogo](../catalog/VARIABLES.md) y registrar tipos, obligatoriedad por entorno, exposición y sensibilidad en el esquema local.
3. Crear `.env.example` sin secretos y `.env.production.example` si producción requiere un contrato distinto; cada ejemplo debe bastar para crear el `.env` privado de su instalación. Mantener un solo archivo privado activo por instalación. Fijar `APP_ENV` y, si es Node.js, `NODE_ENV` desde el proceso/Compose/CI según [el contrato](../standards/ENVIRONMENT_VARIABLES.md), sin mantener copias privadas redundantes para cambiar de modo.
4. Exponer `env:check` y validar también antes del arranque. Los errores nombran campos, nunca valores. Probar ausencia, tipo incorrecto y rechazo de nombres retirados.
5. Si usa Docker, adaptar las plantillas de [contenedor y Compose](../templates/README.md), fijar imagen base, usuario, health y red; definir volúmenes persistentes solo cuando existan datos.
6. Crear una única entrada productiva en `scripts/deploy.sh` desde la plantilla, con acciones reales y guardas de destino. Implementar los comandos de desarrollo aplicables del estándar, con su sintaxis propia del gestor del proyecto.
7. Activar CI de solo lectura, seguridad aplicable y pruebas de los comandos. El [workflow Node](../.github/workflows/node-ci.yml) sirve a proyectos npm con lockfile raíz; otros stacks conservan checks equivalentes.
8. Crear un README breve que enlace `docs/OPERATIONS.md`, la guía única con configuración, desarrollo, pruebas, producción, health y recuperación según [el estándar documental](../standards/DOCUMENTATION_STANDARDS.md). Preparar registro, protección de producción y promoción de digest antes de activar deploy automático.

**Revisión final:** variables equivalentes con nombres canónicos en consumidores/esquema/plantilla; secretos fuera de Git y bundle; build/tests y seguridad aplicables pasan; comandos funcionan en Windows y Linux aplicables; persistencia y recuperación verificadas según riesgo; CI llama al mismo procedimiento y la guía coincide con comandos reales. Si falta verificación remota, la adopción queda provisional con tareas exactas. El proyecto funciona aunque este repositorio central no esté disponible durante runtime.
