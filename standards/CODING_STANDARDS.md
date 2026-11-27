# Código

- Usar tipos estrictos y validar entradas en la frontera; no dispersar lecturas de configuración ni convertir errores de parsing en valores silenciosos.
- Mantener efectos externos (base, pagos, correo, webhooks, LLM) detrás de interfaces o servicios existentes cuando eso facilita pruebas y control de fallos; no crear capas por plantilla.
- Evitar trabajo innecesario en rutas críticas. Medir antes de introducir caché, concurrencia o abstracciones que dificulten rendimiento.
- Los errores operativos indican acción y campo sin revelar secretos, PII ni detalles internos al cliente.
- Cambios de comportamiento llevan prueba que podría fallar antes de la corrección; ediciones de documentación o configuración de bajo impacto pueden verificarse con build y chequeos pertinentes.
- Mantener estilo, nombres y formatter del repositorio. No hacer reformato masivo junto a un cambio funcional.

Las convenciones de UI, dominio y lenguaje visible siguen las reglas propias de cada producto. La ingeniería transversal no impone el mismo diseño o copy.

## Limpieza como criterio de cierre

Cada cambio debe retirar el código muerto, aliases legacy, flags, adaptadores, archivos y documentación que deje sin uso. La revisión incluye todo el proyecto para detectar restos del cambio, no solo el diff. Comprobar imports estáticos y dinámicos, rutas, plantillas, pruebas, assets públicos, scripts, Docker, CI y consumidores externos antes de eliminar. Una carpeta vacía sin función se retira; directorios necesarios para mounts, generación o distribución se conservan con una razón verificable. No borrar migraciones aplicadas, datos, volúmenes ni archivos privados. No confundir un contrato externo activo con código muerto.

No conservar aliases como solución permanente. Completar el corte de nombres y consumidores en el mismo cambio; si un destino remoto no es accesible, entregar la lista exacta de cambios, rechazar explícitamente la configuración retirada en el preflight y dejar la verificación remota pendiente. No añadir una capa de compatibilidad sin una autorización específica que justifique su alcance y retirada.

La limpieza se realiza en lotes pequeños y verificables; ejecutar builds y pruebas afectados y registrar qué se retiró, qué se conservó y qué evidencia falta. No eliminar archivos por extensión, antigüedad o ausencia en una búsqueda aislada.
