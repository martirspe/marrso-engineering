# Pruebas y calidad

La prueba mínima depende del riesgo, no de un número universal de tests. Antes de un PR, ejecutar build, typecheck/lint y pruebas afectadas que existan. Un cambio de contrato compartido ejecuta pruebas de productores y consumidores.

| Cambio | Evidencia requerida |
|---|---|
| Configuración | Valor válido, ausente, inválido y alias en conflicto; error sin valor secreto |
| Auth/tenant/dinero/webhook | Prueba negativa de acceso, firma, duplicado o monto, además del caso válido |
| Base de datos | Migración en base aislada con datos representativos y restauración para cambios de riesgo |
| Despliegue | Build reproducible, health, parada ordenada, persistencia y rollback de aplicación |
| UI | Flujos afectados, accesibilidad y presupuestos de rendimiento existentes |

No añadir tests que solo copian la implementación ni suites costosas sin riesgo concreto. Una advertencia preexistente se registra; no se declara regresión ni éxito de rendimiento sin comparar evidencia.

Las pruebas locales con infraestructura siguen [Desarrollo local](LOCAL_DEVELOPMENT.md#pruebas-y-verificación-obligatorias): servicios reales inventariados, red y datos aislados, limpieza de recursos temporales y concurrencia adecuada al equipo.
