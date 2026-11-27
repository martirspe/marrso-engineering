# ADR 0002 — Apps locales e infraestructura Docker

**Estado:** aceptado como estándar local del borrador. **Fecha:** 2026-11-27.

## Contexto

El montaje y la detección de cambios de apps Angular dentro de Docker Desktop añaden espera al desarrollo. gohabix ofrece procesos locales en paralelo; Agopify adoptó ese modelo conservando una alternativa completa en Docker. La configuración de red, SSR, puertos y pruebas requiere un contrato explícito para evitar migraciones parciales.

## Decisión

Adoptar [Desarrollo local](../../standards/LOCAL_DEVELOPMENT.md): apps en el host con recarga nativa e infraestructura necesaria en Docker. Un comando dev inicia el entorno; comandos individuales permiten trabajar cada app. Mantener el stack del producto, sus puertos y datos. Documentar excepciones y adoptar por proyecto, sin sincronización automática.

## Compatibilidad y evidencia

Consumidores observados: package.json y scripts/dev/ de Agopify, package.json y docker-compose.dev.yml de gohabix. Agopify conserva dev:docker y los volúmenes; gohabix conserva su alternativa Compose. No se modifican producción ni otros productos por esta decisión. Las tres apps de Agopify compilan, pero no se certifica adopción completa: faltan verificaciones de ejecución conjunta y existen fallos de tests. La guía central exige registrar esas limitaciones.

## Consecuencias y revisión

Se requiere el runtime del producto en el host y endpoints distintos según la topología. Las pruebas deben declarar todos sus servicios, aislar datos y limpiar recursos temporales. Los proyectos con dependencias incompatibles con el host documentan una excepción. Revisar esta decisión cuando un consumidor aporte evidencia de incompatibilidad o una alternativa que conserve un ciclo de edición rápido y verificable.
