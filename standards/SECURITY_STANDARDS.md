# Seguridad

Este estándar es obligatorio en cada adopción MARRSO Engineering y se aplica según el riesgo del proyecto. [OWASP ASVS 5.0](https://asvs.owasp.org/) guía la verificación de aplicaciones web y [NIST SSDF](https://csrc.nist.gov/pubs/sp/800/218/final) guía el proceso de desarrollo seguro. Cada proyecto registra controles aplicables, evidencia y excepciones con responsable y fecha de revisión.

## Aplicación y datos

- Revisar fronteras de confianza al cambiar autenticación, permisos, pagos, webhooks, datos sensibles, uploads, integraciones o despliegue; probar casos negativos relevantes.
- Derivar identidad y permisos del contexto autenticado. Comprobar autorización en servidor por recurso y operación, restringir consultas multi-tenant y probar accesos cruzados.
- Validar entradas en la frontera, parametrizar consultas y codificar salidas según destino. Limitar uploads y controlar solicitudes salientes y redirecciones cuando existan.
- Verificar autenticidad de webhooks antes de efectos y hacer idempotentes los reintentos. Precios, inventario y estados comerciales proceden del servidor.
- Usar TLS según exposición; proteger sesiones y cookies, restringir CORS y limitar intentos en endpoints sensibles. Minimizar datos personales y evitar exponerlos en errores o telemetría.

## Configuración, secretos e identidad

- Separar credenciales por aplicación, entorno y función, con permisos mínimos. Nunca incluir valores en Git, ejemplos, logs, CI, imágenes, frontend ni reportes.
- Mantener `.env` local ignorado; en servidores, usar almacén de secretos o archivo privado fuera del checkout. Preferir secretos de Compose cuando el servicio los soporte. Excluir secretos del contexto de build.
- Preferir OIDC y credenciales breves en CI/CD cuando el destino lo permita; limitar la confianza por repositorio, rama y entorno. Documentar alcance, custodio y rotación de credenciales persistentes.
- Validar presencia, formato, conflictos y entorno de variables sin imprimir valores. Rotación y revocación son operaciones separadas y autorizadas.

## Repositorio, CI y cadena de suministro

- Proteger ramas y entornos de producción. Declarar permisos mínimos de `GITHUB_TOKEN`, fijar acciones externas a SHA completo o lockfile verificable y evitar código no confiable con secretos o permisos de escritura.
- Usar lockfiles reproducibles y revisar actualizaciones. Detectar secretos y vulnerabilidades de dependencias e imágenes; clasificar por explotación y exposición. Corregir hallazgos bloqueantes antes de desplegar o registrar excepción temporal aprobada.
- Construir una vez y desplegar el artefacto verificado. Registrar versión, digest y origen; generar SBOM y procedencia cuando la plataforma lo permita. No afirmar integridad sin verificación del destino.

## Host, contenedores y despliegue

- Tratar el acceso al socket o grupo `docker` como acceso privilegiado al host. Preferir rootless cuando sea viable; restringir operadores si no. No exponer el daemon sin transporte autenticado.
- Ejecutar aplicaciones sin root cuando sea viable; evitar `privileged`, montaje del socket y capacidades innecesarias. Limitar puertos, redes, recursos y escritura según necesidad.
- `bash scripts/deploy.sh ...` comprueba destino, prerrequisitos y configuración antes de producción y falla ante ambigüedad. Proteger el entorno, controlar concurrencia y verificar salud y versión después del cambio.
- Verificar backup, recuperación y compatibilidad antes de migrar datos. Ensayar restauración en aislamiento. Separar rollback de aplicación de recuperación de datos.
- Registrar eventos operativos útiles sin secretos ni datos privados y alertar sobre fallas de despliegue, autenticación anómala y disponibilidad según riesgo.

## Evidencia de adopción

La adopción exige inventario de superficies sensibles, controles aplicables, pruebas negativas, resultados de análisis automatizados, revisión de permisos y secretos, y verificación operativa cuando corresponda. Los controles remotos quedan **pendientes de verificación** hasta comprobarlos en destino. Una excepción indica riesgo, compensación, responsable y fecha de revisión.

Referencias: [GitHub Actions](https://docs.github.com/en/actions/reference/security/secure-use), [OIDC para despliegues](https://docs.github.com/en/actions/how-tos/secure-your-work/security-harden-deployments), [Docker Engine](https://docs.docker.com/engine/security/), [Docker rootless](https://docs.docker.com/engine/security/rootless/) y [secretos de Compose](https://docs.docker.com/compose/how-tos/use-secrets/).
