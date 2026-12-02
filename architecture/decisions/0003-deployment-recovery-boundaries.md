# 0003 — Límites de recuperación del despliegue

- Fecha: 2026-12-02
- Estado: aceptado como contrato objetivo; adopción explícita por producto.

## Contexto

Gohabix conserva referencias a imágenes anteriores y verifica identidad de superficies; agopify contempla recuperación de imágenes. Reclamo Fácil separa ahora build, migración, activación y consulta de recuperación. Estos mecanismos tienen distinto alcance: una imagen anterior no garantiza compatibilidad con una migración aplicada o parcialmente fallida.

## Decisión

El contrato de despliegue exige preparar antes de detener, registrar configuración e imágenes previas con acceso privado, ejecutar migraciones como tarea explícita y verificar identidad de aplicaciones y routing. El bootstrap global del host queda separado de update.

La recuperación automática requiere compatibilidad demostrada de aplicación, esquema y configuración. Ante DDL parcial o incertidumbre, el flujo falla y exige una decisión explícita de recuperación o reparación hacia adelante. Nunca restaura bases, revierte migraciones ni elimina volúmenes de manera implícita. La interfaz de recuperación permanece dentro de la entrada operativa existente.

## Consecuencias y evidencia

Las pruebas de fases simuladas y HTTP detectan errores de orquestación y superficies cruzadas, pero no certifican persistencia, restore, TLS ni compatibilidad de un VPS real. Reclamo Fácil tiene evidencia local de esas pruebas; el ensayo aislado de Linux y el destino productivo permanecen pendientes. No se certifica a los otros consumidores ni se extrae una biblioteca compartida sin equivalencia y pruebas en dos proyectos.

Los requisitos verificables y las recomendaciones están en [DEPLOYMENT_STANDARDS](../../standards/DEPLOYMENT_STANDARDS.md); la interfaz y el criterio de recuperación están en [OPERATIONS](../../standards/OPERATIONS.md).
