# Interfaz operativa MARRSO

**Objetivo:** una entrada productiva en `scripts/`, sin duplicar preflight o despliegue. Si ya existe `scripts/deploy.sh`, ampliarlo. Desarrollo conserva sus comandos propios; Node no es necesario en el VPS.

## Propiedad y distribución

`marrso-engineering` posee la interfaz, los controles mínimos y las plantillas probadas. Cada aplicación mantiene solo la configuración y pasos propios de su stack. Las operaciones repetidas se extraen a una biblioteca compartida **cuando su implementación esté probada en dos proyectos**; no hace falta esperar a una CLI, registro privado o generador para usar el mismo comando.

No crear un archivo `ops` en la raíz ni un segundo despachador. Cada proyecto documenta una única entrada productiva dentro de `scripts/`; cuando ya existe `scripts/deploy.sh`, se amplía ese archivo en vez de añadir otro despachador. Los proyectos nuevos parten de una plantilla central mínima. Si se publica una biblioteca compartida, cada proyecto fija su versión y la actualiza por PR; los despliegues no descargan código sin verificar. Ninguna dependencia central es obligatoria para ejecutar la aplicación.

## Contrato común

| Contexto | Comando | Resultado |
|---|---|---|
| Producción, en destino autorizado | `bash scripts/deploy.sh check` | Preflight sin iniciar ni reemplazar servicios. |
| Producción, en destino autorizado | `bash scripts/deploy.sh first` | Primer despliegue con bootstrap propio del proyecto; nunca seed implícito. |
| Producción, en destino autorizado | `bash scripts/deploy.sh update` | Actualiza, protege datos y verifica health. |
| Producción, en destino autorizado | `bash scripts/deploy.sh logs` | Muestra logs operativos. |
| Producción, en destino autorizado | `bash scripts/deploy.sh status` | Muestra estado y salud. |
| Producción, en destino autorizado | `bash scripts/deploy.sh rollback` | Solo cuando existe reversión probada. |

Las acciones no aplicables fallan con código distinto de cero. El script comprueba el destino antes de modificar producción y deja visibles backup, migraciones y cambios de host. No ejecutar todo el script con `sudo`; elevar solo los pasos concretos que lo requieran.

## Automatización de producción

Un workflow autorizado y un operador en el host invocan **la misma acción `update`**; el workflow solo orquesta protección y ejecución remota. `update` incluye selección de versión: en el flujo actual basado en Git hace `git pull --ff-only` tras comprobar que el checkout está limpio; en un pipeline con artefactos recibe y despliega el digest aprobado. Ambos terminan con la misma verificación. No se afirma promoción inmutable mientras se despliega desde Git.

La preparación debe fallar antes de reemplazar contenedores: validar configuración, reservar bloqueo, respaldar datos cuando aplique y construir imágenes completas. Conservar imágenes anteriores hasta comprobar salud. No usar `--remove-orphans`, recreación forzada ni poda de imágenes como efecto lateral rutinario. Si falla la activación, recuperar imágenes anteriores automáticamente solo cuando esté demostrada su compatibilidad con el esquema y la configuración actuales. Ante migración fallida, DDL parcial o compatibilidad desconocida, detener la activación y requerir recuperación deliberada o reparación hacia adelante; nunca asumir que volver a una imagen revierte migraciones o datos. Una topología de una sola réplica puede tener una interrupción breve durante la recreación; la ausencia de downtime requiere una topología y prueba específicas.

El flujo automático estándar es: validar commit y checks, construir y escanear artefacto, fijar digest, promoverlo a entorno protegido, ejecutar `check`, adquirir bloqueo por entorno, verificar backup/compatibilidad cuando aplique, ejecutar `first` o `update`, comprobar `status` y smoke, registrar digest y resultado, liberar bloqueo. Un fallo devuelve código distinto de cero y conserva logs redactados y estado previo para recuperación; nunca se marca exitoso solo porque Compose aceptó el comando. Reintentos deben ser idempotentes o detenerse antes de repetir un paso irreversible. Migraciones y seed son etapas explícitas, no efectos ocultos de `update`.

El adaptador debe rechazar modo/host equivocado, configuración incompleta, artefacto ausente y operaciones concurrentes. No se pasan secretos por argumentos, logs ni variables impresas. La autenticación remota usa identidad de corta duración cuando sea viable; SSH se limita a clave/identidad y destino autorizados. El workflow tiene permisos mínimos y no ejecuta código de PR no confiable con secretos de producción. Un despliegue manual usa el mismo preflight, bloqueo y verificación.

El usuario de despliegue debe tener permisos mínimos practicables. Acceso al grupo `docker` en un daemon convencional concede capacidad equivalente a root; no se describe como una mejora de aislamiento. Docker rootless puede reducir privilegios, pero se evalúa por host y compatibilidad antes de migrar. Nunca cambiar permisos de un VPS activo solo para uniformar la sintaxis.

## Implementación en cada proyecto

La unidad de estandarización es **el comportamiento operativo**, no solo el nombre del comando. La implementación interna puede estar en `scripts/` o `infra/scripts/`; se reutilizan módulos comunes cuando haya equivalencia demostrada. Cada capacidad tiene una responsabilidad clara:

| Capacidad | Contrato |
|---|---|
| Preflight | Comprueba host, entorno, permisos, dependencias, configuración, espacio y conectividad necesarios sin mutar servicios ni imprimir secretos. |
| First | Prepara una instalación nueva; comprueba ausencia o estado esperado de datos y exige pasos explícitos para esquema/seed. |
| Update | Selecciona versión, respalda cuando aplique, despliega, verifica salud y registra el resultado; falla si cualquier etapa obligatoria falla. |
| Host/TLS | Configuración de proxy, firewall y certificados separada del ciclo ordinario de actualización; cambios globales del VPS requieren validación de todos los sitios. |
| Backup/restore | Backup con alcance, retención y protección definidos; restore independiente, deliberado y ensayado, nunca como efecto oculto de update o rollback. |
| Status/logs | Diagnóstico de la versión y salud reales, con secretos redactados. |

El adaptador traduce la interfaz común al script, Compose o pipeline existente **durante la transición**. No reimplementa backups, migraciones, nginx ni TLS. Antes de implementar `first` se verifican precondiciones de datos y permisos propias de cada proyecto. `check` debe ser realmente no mutante; si un script existente no tiene preflight seguro, se implementa un chequeo acotado. Al completar el corte, queda **una sola implementación operativa**: eliminar wrappers, flags, scripts y documentación antiguos que ya no tengan consumidores. No retirar una ruta usada por VPS/CI sin verificar y migrar primero esos consumidores.

Los proxies que montan configuración desde Git deben montar el directorio de configuración o renovar los mounts de manera deliberada; una recarga no garantiza que un bind mount de archivo vea el inode nuevo. En aplicaciones con varios dominios, el smoke verifica identidad del frontend por host, redirecciones y assets, tanto en el proxy interno como en el vhost/TLS público del origen. Un HTTP 200 o el health de API no demuestra que login esté disponible.

La suite sigue convenciones Bash consistentes: `set -euo pipefail`, argumentos estrictos y `--help`, rutas resueltas desde el propio script, errores propagados, `trap` para liberar recursos temporales/bloqueos y escrituras atómicas cuando corresponda. No se usa `chmod ... || true`, `sudo` implícito para todo el despliegue ni `|| true` en pasos críticos para simular éxito. No se hace `source` de un `.env` no confiable; el parser o validador debe tratar los valores como datos. Se limita la salida a nombres de variables y diagnósticos seguros. Las operaciones de host son idempotentes y prueban configuración antes de recargar servicios compartidos.

Al introducir o cambiar una acción, actualizar **la guía de despliegue que ya usa ese proyecto** con la nueva invocación exacta y la verificación posterior. Eliminar pasos duplicados u obsoletos; documentar diferencias propias solo cuando cambien la decisión del operador. Ver [estándar de documentación](DOCUMENTATION_STANDARDS.md).

El bootstrap de un VPS usa este orden: preparar `/opt/<proyecto>` con propietario de despliegue, clonar la URL específica, instalar la configuración privada en la ubicación documentada, ejecutar `bash scripts/deploy.sh check` y después `first`. Actualizaciones posteriores usan `update`. La ubicación de secretos y backups sigue [el contrato de despliegue](DEPLOYMENT_STANDARDS.md). Adaptar la ruta del script solo si el proyecto ya tiene otra entrada única.

## Seguridad y recuperación

Las acciones `first` y `update` son operaciones de producción; no se ejecutan durante una adopción local ni desde un portátil por accidente. La automatización CI futura llama al mismo script en el destino autorizado. Hasta entonces se conserva el flujo manual vigente. Backups, migraciones y rollback siguen las reglas específicas de [despliegue](DEPLOYMENT_STANDARDS.md) y [datos](DATABASE_STANDARDS.md). Los nombres de servicios, redes y volúmenes existentes se preservan.

## Desarrollo local

El contrato de desarrollo es [apps en el host e infraestructura en Docker](LOCAL_DEVELOPMENT.md). Define comandos, endpoints por proceso, recarga, parada, persistencia y pruebas aisladas. La adopción es explícita por proyecto; la alternativa completa en Docker requiere un comando distinto.

## Comandos de proyecto Node

`setup`, `dev`, `build`, `start`, `test`, `lint`, `env:check`, `db:migrate`, `db:seed`, `docker:up`, `docker:down`, `docker:logs` y `health` pueden existir como scripts npm cuando aplican. Son conveniencias para desarrolladores; `scripts/deploy.sh` es la entrada productiva cuando el proyecto ya lo utiliza. No crear stubs ni exigir un package manager global.
