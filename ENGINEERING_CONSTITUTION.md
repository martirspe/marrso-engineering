# MARRSO Engineering Constitution

**Estado:** borrador `0.1.0-draft`. Esta constitución define cómo evolucionan los productos de MARRSO desde ingeniería. Cada producto conserva su constitución funcional, experiencia, datos y despliegue. Una regla de este repositorio solo rige una aplicación después de adoptarse explícitamente en ella.

## Propósito

Reducir trabajo repetido y errores de operación, acelerar cambios seguros y mantener calidad, rendimiento y autonomía de cada producto. La plataforma de ingeniería centraliza conocimiento y automatizaciones reutilizables; no se convierte en un servicio obligatorio en runtime.

## Jerarquía de decisión

1. La instrucción vigente del responsable del proyecto define el trabajo autorizado.
2. Las restricciones de seguridad y datos del proyecto se respetan antes de cualquier cambio.
3. El código, pruebas y configuración ejecutable muestran el comportamiento actual; los estándares MARRSO muestran el comportamiento objetivo una vez adoptado.
4. La constitución de producto gobierna identidad, funciones y experiencia de ese producto. Esta constitución gobierna prácticas de ingeniería transversales. Un conflicto se registra y se resuelve en el proyecto, sin reemplazo silencioso.
5. ADRs documentan decisiones con efectos duraderos y excepciones justificadas.

## Obligatorio para toda adopción

- **Cambios pequeños y reversibles:** baseline, diff acotado, pruebas del comportamiento afectado y plan de recuperación cuando hay datos o despliegue.
- **Seguridad y privacidad:** mínimo privilegio, secretos fuera de Git y bundles, validación en fronteras, autorización desde contexto confiable, logs sin credenciales ni datos personales innecesarios.
- **Configuración explícita:** cada proceso valida su contrato antes de servir tráfico; nombres equivalentes no se unifican sin comprobar semántica. El entorno operativo y el modo del runtime son conceptos distintos.
- **Compatibilidad:** no romper comandos, consumidores, esquemas, volúmenes, redes o datos persistentes sin plan de migración y prueba.
- **Calidad proporcional al riesgo:** build y pruebas afectadas; cambios de dinero, identidad, tenant, webhooks, secretos y datos requieren pruebas negativas de frontera.
- **Operación verificable:** health, logs, backup/restauración cuando hay datos, y procedimiento de rollback apropiado al proyecto.
- **Documentación útil:** una fuente de verdad por hecho; enlazar información existente antes de duplicarla.

## Recomendado, no impuesto

- Perfiles tecnológicos para proyectos nuevos; reutilizar stack y librerías existentes en aplicaciones actuales.
- Módulos por dominio y contratos claros entre capas cuando el tamaño del producto lo justifique.
- Artefactos inmutables, CI reutilizable y credenciales temporales donde el destino lo permita.
- Extraer paquetes compartidos solo tras observar repetición estable y semántica equivalente en al menos dos productos, con dueño, versión y pruebas de compatibilidad.

## No hacer por estandarización

- Reorganizar código, cambiar framework, ORM, base de datos, package manager o estilo visual de una aplicación solo para parecerse a otra.
- Introducir CLI, portal, microservicio, capa DDD o dependencia de la aplicación en runtime cuando el mismo comando y plantillas probadas resuelven la necesidad.
- Copiar secretos, datos de clientes o lógica comercial entre productos.
- Convertir una plantilla en sobrescritura automática de archivos particulares.
- Desplegar, migrar datos, rotar credenciales o eliminar volúmenes como efecto secundario de adoptar una guía.

## Evolución del framework

MDS (entorno y despliegue) es la primera capacidad implementada. Los demás estándares de [`standards/`](standards/) son contratos de diseño para adopción progresiva, no certificaciones de los repositorios actuales. Las decisiones transversales se registran en [`architecture/decisions/`](architecture/decisions/); las guías de adopción y excepciones están en [`docs/GOVERNANCE.md`](docs/GOVERNANCE.md). `VERSION` y `CHANGELOG.md` describen este repositorio, no la versión de las aplicaciones.
