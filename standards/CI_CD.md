# Contrato CI/CD

## Etapas por capacidad

| Etapa | Aplicación | Resultado requerido |
|---|---|---|
| PR | Todas | Configuración sintética válida, lint/tests/build aplicables, detector de secretos y revisión de dependencias |
| Imagen | Solo Docker | Imagen reproducible, escaneo, SBOM, digest y publicación en registro privado |
| Staging | Solo proyectos con destino | Despliegue del digest, migración compatible separada y smoke test |
| Producción | Solo después de staging | Aprobación del entorno, promoción del **mismo digest**, verificación y referencia anterior disponible |

El [workflow Node reutilizable](../.github/workflows/node-ci.yml) implementa el tramo de instalación, entorno, lint, test y build para npm con lockfile raíz. **No implementa aún** detector de secretos, escaneo de dependencias, imagen ni deploy. Ningún proyecto debe considerar sus checks una aprobación de producción. Se activan capacidades adicionales en workflows revisados cuando exista destino, política de registro y baseline de hallazgos.

## Reglas de seguridad

- El workflow llamado se fija por **commit SHA** desde el consumidor; las acciones internas también se fijan por SHA revisado.
- `GITHUB_TOKEN` comienza con `contents: read`; jobs de publicación reciben permisos específicos. Nunca se usa `pull_request_target` para ejecutar código no confiable con secretos.
- PR de forks no reciben secretos de staging/producción. Los secretos pertenecen a GitHub Environments o proveedor externo; no a variables del repositorio ni al repo MDS.
- Concurrencia por aplicación y entorno evita dos deploys simultáneos al mismo destino. Un deploy productivo no se cancela automáticamente a mitad de migración.
- Preferir OIDC y credenciales temporales para registro/AWS cuando el destino lo soporte. Auditar permisos por job.
- El resultado de un escáner debe tener dueño y política de excepción; no ocultar hallazgos con `continue-on-error` sin decisión registrada.

## Build once, deploy many

Un job construye y publica `imagen@sha256:...`, guarda el digest como salida y evidencia de pruebas/escaneo. Staging y producción consumen ese identificador, no un tag reconstruido. Configuración privada se inyecta en runtime. Si Angular u otro frontend compila configuración pública dentro del bundle, esa configuración forma parte del artefacto: se necesita una estrategia de configuración de runtime o artefactos distintos claramente identificados; no se afirma paridad de bytes cuando no existe.

## Activación del workflow compartido

El repositorio MDS debe estar publicado y permitir que repositorios privados autorizados llamen su workflow. El proyecto consumidor usa el ejemplo de `templates/github-actions/node-ci.yml` y sustituye dueño y SHA. La [documentación de GitHub](https://docs.github.com/en/actions/reference/workflows-and-actions/reusing-workflow-configurations) exige configurar el acceso del repositorio privado que aloja el workflow. Solo se habilita tras ejecutar los mismos comandos localmente y comprobar compatibilidad de versión Node/runner.
