# Ingeniería asistida por IA

Codex y Cursor trabajan con la instrucción vigente, el `AGENTS.md`/reglas del repositorio y el código verificable. Un estándar central no reemplaza la constitución de producto. El agente debe citar la fuente local de hechos, verificar el diff y ejecutar pruebas proporcionales antes de informar resultados.

- No inventar credenciales, datos de usuarios, precios, stock, hechos profesionales ni resultados de tests.
- Mantener prompts, herramientas, retrieval y evaluaciones cerca del producto que los usa; compartir solo contratos estables y genéricos.
- Cambios de IA con efectos comerciales o sobre datos requieren límites, trazabilidad, fallback y evaluaciones específicas del dominio.
- Skills y plantillas pueden vivir en este repositorio como **opciones versionadas** cuando benefician a varios productos; no se copian automáticamente ni se imponen a agentes de un repo.
- Los agentes no despliegan, migran ni rotan secretos por seguir una sugerencia de este documento.

La gobernanza de agentes se ampliará cuando exista evidencia de prácticas repetidas entre productos; este borrador no crea un framework runtime de IA.
