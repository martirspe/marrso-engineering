# Desarrollo local

**Estado:** estándar del borrador MARRSO Engineering. Obligatorio en proyectos nuevos y adopciones explícitas que incluyan desarrollo local. Los proyectos existentes conservan su comportamiento hasta revisar y verificar su migración.

## Modelo de ejecución obligatorio

Ejecutar las aplicaciones del producto en el host, desde consola, con el runtime y el gestor de paquetes propios del proyecto. Esto incluye frontend, backend, SSR y workers cuando existan. Usar Docker para la infraestructura realmente necesaria: bases de datos, cachés, colas o motores de búsqueda. Un proyecto sin esas dependencias no necesita Docker.

El ciclo de edición del frontend usa la vigilancia nativa de archivos y la recarga del framework. No depender de sincronización de código o sondeo de Docker Desktop para el desarrollo cotidiano. Las aplicaciones no necesitan contenedores para cumplir este estándar.

**Excepción documentada:** una app puede ejecutarse en Docker cuando una dependencia nativa, un runtime no disponible en el host o una prueba de compatibilidad lo requiera. Registrar el motivo, alcance y verificación. Si ya existe un modo completo en Docker, conservarlo como alternativa explícita mientras tenga consumidores; no convertirlo en el arranque cotidiano ni retirarlo sin revisar compatibilidad.

## Contrato de comandos

Los nombres siguientes son obligatorios para proyectos npm donde aplique la capacidad. Otros gestores conservan su sintaxis equivalente documentada; no se cambia el gestor para adoptar el estándar.

| Comando | Comportamiento |
|---|---|
| npm run dev | Inicia la infraestructura necesaria, espera su disponibilidad y ejecuta todas las apps locales del producto con recarga. Si no hay infraestructura, solo ejecuta las apps. |
| npm run dev:<app> | Ejecuta una app concreta; documenta su preparación y dependencias. No inicia otras apps. |
| npm run docker:up | Inicia solo la infraestructura de desarrollo aplicable. |
| npm run docker:down | Detiene la infraestructura sin borrar volúmenes persistentes. |
| npm run docker:logs | Muestra logs de infraestructura; admite selección cuando el proyecto la implemente. |
| npm run docker:ps | Muestra el estado real de los servicios de desarrollo. |
| npm run dev:docker | Alternativa completa en Docker, solo cuando exista y se mantenga. |

Los servicios opcionales se habilitan mediante comandos o perfiles explícitos. Un comando dev:all, si existe, inicia todas las capacidades locales documentadas. No crear aliases que prometan capacidades inexistentes. No imponer nombres de apps, números de puerto ni servicios ajenos al dominio.

## Arranque, configuración y parada

- Resolver rutas desde el propio lanzador y propagar fallos. Comprobar herramientas, configuración y puertos antes de iniciar las apps. Esperar health o disponibilidad de infraestructura; no usar pausas fijas para simular preparación.
- Mantener los puertos del proyecto salvo una decisión de migración. Proyectos que se usan por separado pueden compartir puertos; detectar el conflicto y explicar cómo liberar el recurso. No detener otros proyectos automáticamente.
- Al pasar desde apps en Docker a apps locales, detener únicamente los contenedores de aplicación del proyecto que ocupen sus puertos, de forma explícita y documentada. Conservar nombres y datos de los volúmenes existentes.
- Configurar cada proceso por separado: conexiones desde el host usan endpoints accesibles desde el host; las conexiones entre contenedores usan su red. Configurar también el servidor SSR y sus proxies. Una variable PORT del backend no debe cambiar el puerto del frontend.
- Aplicar el contrato de entorno existente: modo de desarrollo desde el lanzador, secretos privados fuera de Git y sin imprimir valores. Conservar credenciales; no copiarlas desde otros proyectos ni reescribirlas para cambiar de topología. Preparar dependencias en el host con el lockfile del proyecto.
- Identificar los logs de cada app. Ctrl+C detiene el árbol de procesos iniciado por el lanzador, sin dejar watchers huérfanos. Documentar si la infraestructura queda disponible y cómo detenerla.
- Las migraciones automáticas de desarrollo, si existen, son visibles y documentadas. Nunca cargar datos comerciales o ejecutar un seed implícito; cargas de referencia requieren alcance e idempotencia comprobados.

## Pruebas y verificación obligatorias

Las pruebas de integración usan bases y servicios aislados de los datos de desarrollo y producción. Cuando se usan contenedores temporales, crear una red de pruebas, evitar puertos publicados si no son necesarios y retirar los recursos temporales al terminar o fallar. Nunca eliminar volúmenes persistentes del proyecto durante la limpieza.

Inventariar las dependencias reales de los tests: incluir caché, colas y búsqueda si alguna prueba las usa directamente, aunque sean opcionales para desarrollo. Limitar la concurrencia según recursos y aislamiento. No ocultar fallos con timeouts mayores, saltos silenciosos o códigos de salida exitosos.

Antes de declarar la adopción verificada, comprobar:

1. Arranque de todas las apps, comandos individuales, URLs, SSR/proxies y comunicación con la infraestructura.
2. Recarga al editar un archivo y parada de todos los procesos iniciados.
3. Diagnóstico de puerto ocupado, servicio no disponible y fallo de una app.
4. Persistencia tras reiniciar infraestructura y separación de la base de pruebas.
5. Builds y pruebas afectadas; validar también la configuración de Compose cuando exista.
6. Compatibilidad del modo completo en Docker si se conserva, o registrar su verificación pendiente.

Registrar resultados reales y bloqueos. Una configuración válida o un build correcto no demuestra arranque, recarga ni suites aprobadas. Los fallos funcionales detectados se reportan por separado y la adopción se marca provisional si falta evidencia requerida.

## Documentación y referencias

La guía operativa del producto indica requisitos del host, instalación, comandos exactos, URLs, variables por proceso, servicios opcionales, efectos sobre datos y cierre del entorno. Actualizar comandos anteriores y consumidores verificados sin duplicar guías. Ver [operación](OPERATIONS.md) y [pruebas](TESTING_STANDARDS.md).

**Evidencia de origen:** gohabix ejecuta API y apps Angular en paralelo desde npm run dev y conserva un modo completo en Docker. Agopify incorpora un lanzador local de API, consola y tienda con infraestructura Docker y servicios de pruebas temporales. La implementación de Agopify compiló las tres apps; el arranque conjunto quedó pendiente por puertos ocupados y las suites detectaron fallos funcionales. Estas referencias motivan el contrato; no certifican adopción completa en esos proyectos.
