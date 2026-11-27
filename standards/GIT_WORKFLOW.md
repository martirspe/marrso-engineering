# Git y cambios

- Cada producto conserva su repositorio, ramas y estrategia de release. El estándar central se versiona aparte.
- Un PR declara objetivo, alcance, riesgo, pruebas, compatibilidad y recuperación cuando el cambio afecta operación o datos.
- CI de PR usa permisos mínimos y datos sintéticos. Producción requiere entorno protegido y artefacto verificado; el commit o digest queda registrado.
- Dependencias y workflows compartidos se fijan por commit/digest revisado; las actualizaciones se proponen por PR con changelog.
- No mezclar refactor, formato masivo y cambio funcional en el mismo PR salvo razón explícita. Mantener commits revisables.
- Repositorios con cambios locales existentes no se limpian, resetean ni sobrescriben para adoptar una plantilla.

El responsable de cada proyecto define aprobadores y reglas de rama. Este estándar no hace commits, push o merge por sí mismo.
