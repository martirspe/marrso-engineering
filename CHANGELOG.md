# Changelog

## Sin publicar — 2026-12-02

- Precisa preparación sin detener aplicaciones, snapshots privados de configuración e imágenes, migraciones explícitas, recuperación condicionada a compatibilidad, separación de bootstrap y update, verificación de identidad por superficie y pruebas de fallos. La evidencia local de Reclamo Fácil no certifica un despliegue productivo ni otros consumidores.

## Sin publicar — 2026-11-27

- Define una raíz breve para `docs/` y `scripts/`: guía operativa e índice, entradas shell productivas estables y subcarpetas por responsabilidad real. Exige migrar referencias y retirar rutas legacy o temporales sin consumidores; sincroniza la skill fuente e instalada.

- Aclara el formato breve de las guías: comandos y resultados visibles primero, pasos concretos, efectos y recuperación; la plantilla exige retirar marcadores y verificar instrucciones.

- Extiende la cobertura funcional a `.env.example`: arranque, funciones locales y controles de pruebas reproducibles; grupos opcionales seguros, endpoints por proceso y autonomía respecto de producción. Preserva ajustes explícitos útiles aunque coincidan con defaults y sincroniza la skill fuente e instalada.

- Exige cobertura funcional y autonomía en plantillas de producción: claves mínimas y grupos necesarios al habilitar proveedores, sin secretos ni manuales extensos. Impide confundir función opcional con configuración prescindible y protege integraciones configuradas y controles explícitos de pruebas al limpiar defaults. Sincroniza la skill fuente e instalada.

- Añade como gate de cierre la revisión de código muerto, legacy, archivos sin uso y carpetas vacías de todo el proyecto; exige pruebas de referencias y protege contratos activos, migraciones, datos y secretos. La skill rechaza conservar aliases sin autorización explícita y exige un corte remoto verificable.

- Corrige la skill fuente e instalada para preservar `bash scripts/deploy.sh <acción>` como única entrada productiva, sin lanzador raíz. Documenta el riesgo de mounts de configuración tras Git y exige comprobar identidad del frontend y vhost/TLS en apps con varios dominios. La evidencia de HABIX corresponde a corrección local; producción permanece pendiente.

- Define desarrollo local con apps en el host, infraestructura necesaria en Docker, comandos comunes, endpoints por proceso, recarga y parada verificables. Conserva excepciones y alternativas explícitas. Añade ADR 0002, aislamiento de todos los servicios de pruebas y referencias desde operación, proyectos nuevos, plantilla y skill de adopción. La adopción sigue siendo explícita por producto; no certifica los consumidores por documentación o builds.

## 0.1.0-draft — 2026-11-26

- Precisa la organización de `scripts/` por responsabilidad cuando el tamaño lo justifique: preservar entradas productivas y verificar imports, rutas relativas, Docker, CI y consumidores antes de mover archivos. Agopify agrupa tareas no productivas sin cambiar las rutas del VPS.

- Consolida la entrada de producción en `scripts/deploy.sh` para proyectos que ya lo usan; la plantilla deja de requerir un lanzador raíz. Exige preparación antes de reemplazar contenedores, conservar imágenes anteriores y documentar el límite de disponibilidad de una sola réplica.

- Define `META_CAPI_APP_SECRET` y `META_CAPI_GRAPH_VERSION` para CAPI de la web propia; separa ese contrato de la app y versión Graph usadas por canales Meta. Agopify migra los nombres `MARKETING_META_*` en código, Compose y ejemplos, con corte remoto pendiente.

- Crea el repositorio independiente de estándares MDS y lo renombra a `marrso-engineering` al confirmar el objetivo de framework de ingeniería.
- Añade `ENGINEERING_CONSTITUTION.md`, estándares de arquitectura/código/calidad y áreas de ADR, referencias y patrones; MDS permanece como primera capacidad implementada.
- Define roadmap con gates explícitos para paquetes compartidos, tooling y portal, sin convertirlos en dependencias prematuras.
- Añade checklist de preparación y parametriza el script de pruebas del workflow Node para evitar imponer el mismo comando a todos los proyectos.
- Incorpora evaluación transversal de arquitectura, funciones repetidas y riesgos con evidencia local; no declara paquetes compartidos listos sin compatibilidad probada.
- Acota la fase activa a configuración, pruebas y operación; posterga explícitamente la extracción de paquetes compartidos.
- Añade una skill reutilizable para la adopción incremental de MARRSO Engineering en un proyecto.
- Define una entrada de despliegue VPS uniforme (`check`, `first`, `update`) que adapta scripts existentes sin eliminar sus pasos específicos.
- Amplía la interfaz uniforme a desarrollo y producción mediante `bash ops <dev|prod> <acción>`, sin exigir npm ni una CLI central.
- Define alcance, contratos iniciales de entorno y despliegue, seguridad operativa y adopción.
- Añade catálogo base y plantillas ilustrativas; la versión aún no está publicada.
- Registra `marrso` como piloto local de validación de entorno; el despliegue y CI de producción permanecen pendientes.
- Añade workflow reutilizable de CI Node de solo lectura, con acciones fijadas por SHA; no se activa hasta publicar MDS y configurar el repositorio llamador.
- Define gobierno, guía para nuevos proyectos y matriz de adopción sin imponer estructura funcional.
- Documenta las etapas CI/CD y los procedimientos operativos, distinguiendo controles implementados de objetivos pendientes.
- Fija el modo desde el destino de ejecución y evita archivos locales duplicados solo para distinguir desarrollo de producción.

- Exige actualizar la guía de despliegue vigente de cada proyecto al cambiar comandos u operación, con pasos concretos y sin duplicación.
- Define la retirada de aliases, scripts y código obsoleto como criterio de cierre, tras verificar consumidores locales y remotos.
- Exige adopción integral del contrato de variables por proyecto, incluidos ejemplos y archivos .env locales, sin exponer ni alterar valores privados.
- Convierte seguridad en gate de adopción: controles verificables de aplicación, secretos, CI, cadena de suministro, contenedores y operación, basados en OWASP ASVS y NIST SSDF.
- Unifica la semántica de despliegue automático y manual en `ops prod`, con artefacto identificado, preflight, exclusión de concurrencia, comprobación de salud y recuperación.
- Aclara que la estandarización cubre toda la suite de scripts de producción (preflight, first/update, host/TLS, backup/restore y diagnóstico), no solo un wrapper de comandos.
- Decide centralizar la implementación operativa en un toolkit MDS versionado, con manifiesto mínimo por aplicación; evita reproducir la suite en cada proyecto nuevo.
- Amplía la skill de adopción a proyectos nuevos y existentes, con alcance integral, pruebas y criterio de cierre explícito; impide declarar completa una integración provisional.
- Simplifica la meta operativa: mismo comando por VPS y nombres canónicos para variables equivalentes; elimina la CLI central como requisito de adopción.
- Fija una estructura documental mínima y una guía operativa única por proyecto, con migración segura de guías existentes y verificación de comandos, variables y enlaces.
- Hace explícita la comprobación de cada nombre contra el catálogo y fija GA4/Meta de la web propia como nombres canónicos; distingue alcance de plataforma, URL con ruta y configuración de varios orígenes.
- Define organización de VPS sin migración forzada: `/opt/<proyecto>` para código, configuración privada por aplicación y backups protegidos con copia externa según riesgo.
- Simplifica el formato de archivos de entorno: claves consumidas, grupos breves, comentarios útiles y ejemplos productivos separados solo cuando aportan diferencias reales.
- Aclara limpieza de `.env.production` privado y `.env.production.example`: comprobar consumidores, conservar valores y precedencia, eliminar ruido y duplicación documental sin borrar secretos ni funciones.
- Limita el conjunto de archivos de entorno a los necesarios y exige justificar cada archivo adicional por consumidor o propósito distinto.
- Define un orden de variables por prioridad operativa y comentarios breves, útiles y profesionales en ejemplos y archivos privados.
- Aclara que `.env.production.example`, cuando existe, es una plantilla productiva completa para crear el `.env` privado sin combinar archivos.
