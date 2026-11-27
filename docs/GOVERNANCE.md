# Gobierno de MDS

La [Engineering Constitution](../ENGINEERING_CONSTITUTION.md) gobierna los principios de ingeniería transversales. MDS gobierna **configuración de entornos y despliegue**. Los demás estándares son guías versionadas para adopción progresiva; ninguno decide por sí solo el framework, estructura funcional, base de datos, diseño visual o package manager de una aplicación existente. La mejora buscada es reducir tareas repetidas y errores sin afectar rendimiento o funcionalidad.

## Autoridad y excepciones

1. La configuración ejecutable de cada aplicación describe su estado actual.
2. Este repositorio define la convención objetivo y los criterios para adoptarla.
3. Una discrepancia se resuelve por PR de la aplicación con prueba y plan de compatibilidad. No se sobreescribe silenciosamente.

Una excepción es válida si registra: regla MDS, proyecto, motivo técnico, impacto, responsable y condición de revisión. No se requiere excepción para omitir servicios que la aplicación no usa. En particular, no se exige Docker, Redis, Terraform o un gestor de secretos único a todos los proyectos.

## Cambios y versiones

| Tipo | Ejemplo | Versión |
|---|---|---|
| Corrección | Aclarar un procedimiento sin cambiar el contrato | Patch |
| Adición compatible | Nueva plantilla opcional o variable catalogada | Minor |
| Ruptura de contrato | Eliminar alias o cambiar semántica de una variable | Major |

Cada release tiene `VERSION`, changelog, tag y commit verificable. El proyecto consumidor fija el **commit**, no solo el tag. Una actualización se propone por PR individual con diff, pruebas afectadas y reversión. No hay instalación ni sincronización automática de archivos de aplicación.

## Criterios antes de promover una regla a obligatoria

- Evidencia de al menos un consumidor real y semántica comprobada.
- Beneficio operativo claro frente al costo de migración.
- Compatibilidad con Windows de desarrollo y Linux de producción donde aplique.
- Prueba de comportamiento anterior y nuevo, incluidos errores por configuración inválida.
- Revisión de secretos, datos persistentes, puertos y exposición pública.
- Documentación corta en la aplicación: contrato, comando y excepción, enlazando guías existentes.

La auditoría inicial es evidencia de partida, no una autorización de cambios en producción.
