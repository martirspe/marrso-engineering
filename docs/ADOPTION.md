# Adopción de MDS

## Dos niveles

**Nivel 0 — este repositorio:** mantener estándar, catálogo, plantillas y decisiones en Git. Es independiente de todas las aplicaciones, incluida `marrso`.

**Nivel 1 — una aplicación piloto:** `marrso` se seleccionó para cambios **locales de configuración** por evidencia de topología y capacidad de prueba; la justificación y límites están en [PILOT.md](PILOT.md). Es una aplicación más, sin función especial en el estándar. El estado productivo debe confirmarse antes de cualquier despliegue.

## Secuencia por aplicación

1. Baseline: commit, comandos, variables, servicios, puertos, volúmenes, health, backups y destino reales, sin imprimir secretos.
2. Contrato completo: inventariar todos los consumidores de variables, alinear esquema, plantillas autónomas cuando desarrollo y producción difieren, Compose/CI y archivos `.env` locales existentes por nombre sin exponer ni reemplazar valores; probar rechazo de nombres retirados y `env:check`. Entregar checklist de nombres para entornos remotos inaccesibles.
3. Documentación: actualizar la guía vigente en el mismo cambio; README enlaza esa fuente. Tras revisar consumidores, consolidar en `docs/OPERATIONS.md` sin duplicar procedimientos, y retirar rutas obsoletas.
4. Comandos: aliases npm portables aplicables, sin romper los anteriores.
5. Docker/CI: solo si existen o están justificados; preservar topología y datos. Probar en entorno aislado.
6. Staging/producción: etapas posteriores, con aprobación, backup, digest promovido, smoke y rollback documentado.

Un PR por etapa cuando sea posible. El criterio de salida incluye cobertura de variables consumidas, rechazo de conflictos, builds/tests pertinentes, persistencia comprobada, recuperación y **retirada del legacy sin consumidores**. Si un consumidor remoto no puede verificarse, la adopción sigue en transición con una tarea concreta de corte; no se etiqueta como completa. No se migran todos los proyectos simultáneamente.

## Versiones

Cada aplicación registra en su guía operativa una línea `MDS: versión, commit SHA, fecha de adopción` cuando exista una versión publicada y realmente adoptada. Una actualización de MDS se propone por PR con diff y pruebas; no hay actualización automática de archivos de aplicación. `AGENTS.md` enlaza la guía y resume solo restricciones propias, sin duplicarla.

La auditoría inicial se conserva fuera de este repo. Sus hipótesis no son decisiones finales. El [piloto](PILOT.md) solo cubre cambios locales de configuración en esta etapa.
