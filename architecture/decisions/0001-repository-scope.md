# ADR 0001 — Repositorio paraguas de ingeniería

**Estado:** aceptado como estructura local del borrador. **Fecha:** 2026-11-26.

## Contexto

MDS nació como repositorio `marrso-standards` para entornos y despliegue. La intención de largo plazo es un framework de ingeniería que pueda incluir constitución, estándares, referencias y, solo cuando se justifique, herramientas o paquetes compartidos. El nombre anterior acotaba el crecimiento y confundía el estándar MDS con el repositorio principal.

## Decisión

Renombrar el repositorio local a `marrso-engineering`. Mantener MDS como primera capacidad dentro de `standards/`, `catalog/`, `templates/` y workflows reutilizables. `marrso` sigue siendo un producto independiente. No extraer paquetes ni modificar arquitecturas de aplicaciones por esta decisión.

## Consecuencias

El repositorio central puede alojar estándares futuros sin renombrarse otra vez. Sus reglas necesitan versionamiento, excepciones y adopción explícita por aplicación. Al no existir aún commit ni remoto, no hay URLs de Git o consumidores publicados que migrar.
