# Decisiones pendientes

| ID | Estado | Decisión |
|---|---|---|
| MDS-001 | Acordada para el borrador | Repositorio independiente `marrso-engineering`; `marrso` es una aplicación igual que las demás |
| MDS-002 | Vigente | Alcance centrado en entorno y despliegue; sin CLI obligatoria, paquetes runtime compartidos ni refactor de producto |
| MDS-003 | Decidida para cambios locales | `marrso` es piloto de contrato de entorno por su Compose de un servicio, ausencia de base persistente declarada y tests/build disponibles; no se le otorga función especial en MDS ni se autoriza despliegue |
| MDS-004 | Pendiente | Confirmar equivalencias de variables por consumidor antes de activar aliases |
| MDS-005 | Pendiente | Seleccionar registro privado, protección de entornos y mecanismo de identidad por destino |
| MDS-006 | Pendiente | Validar backups y restauración de cada proyecto antes de cambios operativos |
| MDS-007 | Acordada | Un archivo `.env` privado activo por instalación cuando se use archivo; el destino fija `APP_ENV`/`NODE_ENV`. Las credenciales siguen aisladas por aplicación y entorno |
| MDS-008 | Vigente | La fase activa prioriza configuración, pruebas y operación; extracción de paquetes compartidos pospuesta hasta demostrar equivalencia |
| MDS-009 | Sustituida | Interfaz única `bash ops <dev|prod> <acción>` para desarrollo y producción en todo proyecto con la capacidad; adaptador delgado y scripts antiguos conservados durante adopción |
| MDS-010 | Acordada | Todo cambio de comandos o comportamiento operativo actualiza la guía de despliegue vigente del proyecto, con información concreta y sin duplicación |
| MDS-011 | Acordada | La adopción cubre todas las variables consumidas y alinea esquema, plantillas y `.env` locales existentes preservando valores; los entornos remotos se verifican antes de declararlos adoptados |
| MDS-012 | Acordada | El estado final no conserva aliases ni código muerto; compatibilidad temporal se retira tras migrar y verificar todos sus consumidores, incluidos los de despliegue |
| MDS-013 | Acordada | Seguridad verificable y proporcional al riesgo es requisito de adopción; OWASP ASVS y NIST SSDF guían controles, y la infraestructura remota requiere evidencia propia |
| MDS-014 | Acordada | Despliegue automático y manual invocan la misma entrada productiva del proyecto; CI orquesta artefacto y protección y la implementación local verifica el resultado |
| MDS-015 | Sustituida por MDS-016 | Se había propuesto un toolkit obligatorio; se simplifica para evitar complejidad prematura |
| MDS-016 | Sustituida por MDS-017 | Se había propuesto un lanzador `ops` uniforme; el flujo productivo existente debe mantener un único dueño |
| MDS-017 | Acordada para el borrador | Entrada productiva única bajo `scripts/`, preferentemente `deploy.sh` donde ya existe; preflight y build antes de reemplazar servicios, imágenes previas conservadas y recuperación explícita sin prometer reversión de datos ni cero downtime en una sola réplica |
| MDS-018 | Acordada para el borrador | Mantener `/opt/<proyecto>` y recomendarlo para nuevas instalaciones; separar secretos y backups por aplicación sin mover checkouts, proyectos Compose o volúmenes solo por uniformidad |
| MDS-019 | Acordada para el borrador | Archivos de entorno breves: solo claves consumidas y comentarios necesarios; `.env.production` privado se conserva según consumidores, y el ejemplo productivo es autónomo cuando se necesita |
| MDS-020 | Acordada para el borrador | `.env.example` y, si producción difiere materialmente, `.env.production.example`; cada instalación usa un archivo privado activo creado desde su ejemplo, y archivos adicionales requieren propósito comprobado |
| MDS-021 | Acordada para el borrador | Variables ordenadas por prioridad operativa y bloques funcionales; comentarios breves solo para reglas que el nombre y el validador no aclaran |

El archivo no sustituye ADRs del proyecto de aplicación. Las decisiones de despliegue reales se registran allí.
