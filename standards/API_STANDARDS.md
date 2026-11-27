# APIs e integraciones

- Documentar rutas, autenticación, entradas, salidas y errores en el mecanismo existente del proyecto (OpenAPI si ya lo usa).
- Validar datos en la frontera; usar autorización desde sesión/credencial verificada y contexto de tenant del servidor.
- Mantener compatibilidad de clientes al cambiar contratos: campos nuevos opcionales primero, retirada planificada y pruebas de consumidores.
- Para webhooks, comprobar autenticidad sobre el cuerpo requerido por el proveedor antes de efectos; tratar reintentos y duplicados de forma idempotente.
- Definir timeouts, límites y errores seguros para llamadas externas. No registrar tokens ni payloads con PII por defecto.
- Versionar API solo cuando los consumidores y la evolución lo justifiquen; preservar prefijos/rutas existentes durante adopción.

Los contratos de pago, inventario, IA y otros dominios conservan su fuente de verdad local. Este estándar no cambia endpoints de productos actuales.
