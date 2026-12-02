# Contrato de despliegue

## Aplicabilidad

El proyecto conserva su topología existente. Docker Compose V2 aplica donde ya se usa Docker. No se exige Docker, Kubernetes ni un gestor de paquetes específico a otros proyectos. Antes de renombrar archivos Compose, servicios, redes, volúmenes o proyecto Compose, se inventarían dependencias y se prueba persistencia y restauración. Los nombres existentes son parte del contrato operativo.

## Organización del VPS

La ruta recomendada para código de instalaciones nuevas es `/opt/<proyecto>`, coherente con las actuales. No mover aplicaciones existentes a `/opt/apps/` solo por uniformidad: pueden depender de rutas absolutas, bind mounts, permisos, CI o del nombre de proyecto Compose. Si una migración de ruta tiene otra justificación, comprobar esos consumidores y los volúmenes antes y después, con recuperación preparada. Fijar explícitamente el nombre de proyecto Compose cuando se necesite continuidad.

Separar código, configuración privada y backups. Para instalaciones nuevas, preferir un archivo protegido por aplicación en `/etc/marrso/<proyecto>/production.env` o un gestor de secretos existente; no exigir ambos. Un `.env` ignorado y protegido dentro de `/opt/<proyecto>` puede permanecer en instalaciones actuales hasta verificar que Compose, scripts y CI leen el nuevo origen. El archivo externo no se versiona. Su propietario es quien realmente necesita leerlo; usar `0600`, o `0640` solo cuando un grupo autorizado necesite acceso.

Para backups locales nuevos, preferir `/var/backups/marrso/<proyecto>/` con acceso restringido, retención y restauración ensayada. Un backup en el mismo VPS no cubre la pérdida del host: definir copia externa según los datos del proyecto. Los volúmenes Docker son datos persistentes, no backups. No mover backups existentes ni volúmenes automáticamente por adoptar el estándar.

Para proyectos nuevos con Compose, preferir `compose.yaml`, `compose.override.yaml` solo para desarrollo local y `compose.production.yaml` para diferencias productivas. Crear `compose.staging.yaml` únicamente si hay diferencias que no se expresan con configuración. En proyectos existentes se permiten los nombres actuales hasta una migración comprobada.

## Imagen y runtime

- Dockerfile multi-stage, base soportada fijada por digest verificado y lockfile usado para instalación reproducible.
- Proceso sin privilegios, directorios de escritura explícitos y sin contenedor `privileged`; `read_only` cuando sea compatible.
- `.dockerignore` excluye secretos, dependencias del host, cachés, builds y backups.
- Health check liviano, sin información sensible, y cierre ordenado ante `SIGTERM` con tiempo suficiente.
- Base de datos, Redis y otros servicios internos en red privada; no publicar puertos en interfaces públicas sin necesidad documentada.
- Restart policy para servicios de larga duración; migraciones como tarea de una sola ejecución. Límites de recursos medidos por proyecto.

## Artefacto y promoción

CI construye una vez, prueba y publica un artefacto identificado por digest. Staging, cuando exista, despliega ese digest y ejecuta smoke tests. Producción promueve el mismo digest con protección de entorno y aprobación según riesgo. Registrar digest anterior y verificación posterior. Un tag mutable no identifica por sí solo una versión productiva. La automatización sigue la interfaz y el orden de [operaciones](OPERATIONS.md); no crea una segunda implementación de despliegue dentro del workflow.

Las migraciones se ejecutan en una etapa controlada y compatible con la versión anterior. Antes de cambios de datos hay backup verificable. Volver a una imagen anterior no revierte automáticamente un esquema o datos; el procedimiento de restauración es específico de cada aplicación.

## Comandos Node

La interfaz objetivo usa scripts npm **solo cuando aplican**: `setup`, `dev`, `build`, `start`, `test`, `lint`, `env:check`, `db:migrate`, `db:seed`, `docker:up`, `docker:down`, `docker:logs`, `health`. Los aliases previos sobreviven solo durante el corte y se retiran tras migrar consumidores. Los scripts comunes funcionan en Windows y Linux. `docker:down` no elimina volúmenes. La invocación productiva uniforme es `bash scripts/deploy.sh <acción>` en el destino autorizado o desde el workflow protegido que lo ejecuta allí.

## CI/CD

Los workflows compartidos serán opcionales y versionados. Cada repo activa solo jobs pertinentes: validación, lint, test, build, escaneo de secretos y dependencias; si hay imagen, escaneo de contenedor, SBOM y publicación privada; si hay staging, deploy, smoke y promoción. Permisos mínimos por job, concurrencia por entorno, protección de producción e identidad temporal cuando esté disponible. La configuración de despliegue particular queda en el repo de aplicación.

## Garantías de preparación, activación y recuperación

**Obligatorio al adoptar este contrato en un proyecto con despliegue propio:**

- Conservar una entrada operativa por proyecto. Las acciones existentes se mantienen; la recuperación, cuando esté implementada y probada, es otra acción de esa entrada. No convertir helpers internos en una segunda interfaz de despliegue.
- Preparar todas las imágenes antes de detener aplicaciones. Construir en serie cuando el host lo requiera y medir RAM/disco para convivir con los servicios activos. Documentar una ventana de mantenimiento si esa convivencia no es viable; no prometer cero downtime en una réplica.
- Antes de sustituir la revisión o configuración, conservar identificadores inmutables de las imágenes efectivamente desplegadas, revisión anterior, configuración efectiva y mounts necesarios para recuperar. Guardar copias que contengan secretos fuera de Git, contextos de build y logs, con acceso restringido y retención definida; no imprimir Compose renderizado.
- Ejecutar migraciones como tarea explícita y única antes de activar la nueva aplicación. Los reinicios y la recuperación de imágenes no ejecutan migraciones implícitas. Definir el control de escritores y el comportamiento ante DDL parcial según el motor real; no reiniciar automáticamente código incompatible.
- Ante fallos, conservar la fase y la revisión seleccionada y devolver error. Una recuperación de imágenes no revierte esquema, datos ni configuración global del host. Automatizarla solo con compatibilidad comprobada; en otro caso exigir decisión explícita. No restaurar bases ni borrar volúmenes como efecto secundario de un deploy fallido.
- Separar bootstrap del host (paquetes, firewall, certificados y cambios globales) de las actualizaciones ordinarias. Regenerar o recargar mounts y upstreams solo cuando la topología lo requiera, de forma acotada y comprobada. Esta necesidad justifica recrear un proxy concreto, no recrear servicios indiscriminadamente.
- Verificar identidad del servicio además de HTTP/health: en varias superficies, detectar un frontend equivocado servido con HTTP 200, bundles ausentes y políticas de indexación. Comprobar routing interno y HTTPS/vhosts del host por separado; registrar qué borde/CDN queda sin verificar.

**Pruebas mínimas:** build fallido antes de detener servicios, migración fallida sin activación, activación fallida sin falso éxito, recuperación sin migraciones ni reemplazo de datos, aislamiento de volúmenes y fallo ante aplicación equivocada. Dobles de Docker prueban orquestación; no sustituyen un ensayo aislado de Compose, persistencia, restore y recuperación en Linux antes de certificar producción.

**Recomendado:** conservar releases por ID inmutable, tags de retención para imágenes previas y un procedimiento deliberado de limpieza tras ensayar recuperación. Evolucionar a artefactos construidos en CI y promoción por digest cuando exista registro y destino; el flujo Git en un VPS sigue siendo una modalidad distinta y debe declararse como tal.

**Evidencia y límites:** Reclamo Fácil incorpora estas garantías con pruebas locales de fases simuladas y HTTP. El ensayo real de actualización, migración, recuperación y TLS en Linux permanece pendiente; esta referencia no certifica gohabix, agopify ni otros consumidores.
