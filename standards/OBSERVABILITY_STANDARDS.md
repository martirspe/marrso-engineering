# Observabilidad

- Cada servicio operado declara health de vida y, si aplica, readiness de dependencias críticas. La ruta puede conservar el nombre existente.
- Logs estructurados o consistentes incluyen nivel, servicio, entorno, versión/digest y correlación cuando aporta diagnóstico; excluyen secretos, tokens y PII innecesaria.
- Métricas y alertas se eligen por fallos reales del producto: disponibilidad, latencia, errores, cola, base, pagos o correo según uso. No instalar una plataforma de telemetría global sin necesidad.
- Identificar versión desplegada y origen del artefacto sin exponer configuración privada.
- Un runbook de incidente indica dónde verificar, cómo contener, cómo revertir aplicación y cuándo escalar recuperación de datos.

Los presupuestos de rendimiento existentes se conservan. Cualquier instrumentación nueva se mide por costo y efecto en rutas críticas.
