# MARRSO Engineering

Framework de ingeniería interno para los productos de MARRSO. Su fuente de principios es la [Engineering Constitution](ENGINEERING_CONSTITUTION.md). `marrso` es una aplicación más: este repositorio no contiene su lógica de negocio ni secretos.

**Estado:** `0.1.0-draft`, sin publicación. La primera capacidad aplicada localmente es **MDS (Deployment Standard)**: contratos de entorno, operación y despliegue. Los demás estándares orientan decisiones futuras y se adoptan por proyecto; no cambian aplicaciones automáticamente.

**Prioridad actual:** alinear variables equivalentes y usar los mismos comandos de desarrollo y despliegue en todos los proyectos. Se comparten plantillas y controles probados; una CLI central no es requisito.

## Mapa

- [Constitución](ENGINEERING_CONSTITUTION.md): prioridades, autoridad, obligaciones y límites.
- [Estándares](standards/): arquitectura, stack, estructura, código, nombres, API, datos, seguridad, pruebas, documentación, despliegue, observabilidad, IA y Git.
- [Arquitectura](architecture/decisions/README.md): ADRs, referencias y patrones con evidencia.
- [MDS](standards/ENVIRONMENT_VARIABLES.md): entorno; [despliegue](standards/DEPLOYMENT_STANDARDS.md), [operación](standards/OPERATIONS.md) y [CI/CD](standards/CI_CD.md).
- [Desarrollo local](standards/LOCAL_DEVELOPMENT.md): apps en el host, infraestructura Docker, comandos y pruebas aisladas.
- [Catálogo de variables](catalog/VARIABLES.md) y [plantillas](templates/README.md): seleccionar y adaptar, nunca sobrescribir automáticamente.
- [Adopción](docs/ADOPTION.md), [gobierno](docs/GOVERNANCE.md) y [proyecto nuevo](docs/NEW_PROJECT.md).
- [Roadmap](docs/ROADMAP.md): estado real de constitución, MDS, paquetes, tooling y portal.
- [Preparación para adopción](docs/READINESS.md): verificaciones locales y condiciones para activar CI o despliegue.
- [Evaluación transversal de fase 0](docs/PHASE0_ASSESSMENT.md): arquitectura, funciones repetidas, riesgos y prioridades basados en los proyectos locales.
- [Skill de adopción](skills/adopt-marrso-engineering/SKILL.md): instrucciones breves para aplicar el estándar a un proyecto en un chat nuevo.

## Cómo se usa

1. Leer la constitución y el estándar pertinente.
2. Inspeccionar el código, reglas y constitución del producto; registrar baseline y excepciones.
3. Proponer un PR pequeño en el producto, con pruebas y recuperación cuando aplique.
4. Registrar versión y commit de este framework adoptados; actualizar por PR, no por sincronización automática.

El [workflow Node reutilizable](.github/workflows/node-ci.yml) aporta checks de solo lectura a repositorios npm compatibles, una vez publicado y autorizado por GitHub. El comando común objetivo es `cd /opt/<proyecto> && bash scripts/deploy.sh update`; todavía no está implementado en todas las apps. La [auditoría inicial](docs/ADOPTION_MATRIX.md) es inventario, no certificación de los productos.

## Versionamiento

`VERSION` y `CHANGELOG.md` versionan este repositorio. Cada release tiene tag y commit verificable. Los workflows consumidores se fijan por SHA. El repositorio todavía no tiene commit, remoto ni release; los archivos están listos para revisión local.
