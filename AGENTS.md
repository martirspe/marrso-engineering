# MARRSO Engineering — instrucciones del repositorio

- Leer `ENGINEERING_CONSTITUTION.md` antes de modificar un estándar.
- Mantener reglas transversales, decisiones, referencias y plantillas en este repo; nunca lógica de negocio, `.env` reales ni datos de clientes.
- Distinguir **obligatorio**, **recomendado** y **pendiente**. No afirmar que una aplicación ya cumple una regla sin evidencia.
- No imponer framework, base de datos, package manager, estructura de código o UI a productos existentes por uniformidad.
- Un cambio de contrato requiere evidencia de consumidores, compatibilidad, pruebas y entrada en `CHANGELOG.md`.
- Plantillas y workflows son opcionales, versionados y adaptados por PR. No hay dependencia de runtime obligatoria.
- No ejecutar despliegues, migraciones, restores ni cambios remotos desde este repositorio por seguir una guía.
- Decisiones duraderas van a `architecture/decisions/`; excepciones de producto permanecen en su repositorio.
