# MARRSO Engineering

**Estándares de ingeniería para construir, desplegar y operar los productos de MARRSO.**

MARRSO Engineering reúne contratos, plantillas y criterios de verificación que los equipos adoptan en sus propios repositorios. Busca reducir el trabajo repetido y los errores de operación. Cada producto conserva su arquitectura, sus datos y su ciclo de publicación.

[Constitución](./ENGINEERING_CONSTITUTION.md) · [Cómo adoptar](#cómo-adoptar-el-estándar) · [Catálogo de variables](./catalog/VARIABLES.md) · [Plantillas](./templates/README.md) · [Estado y versiones](#estado-y-versiones)

## Qué estandariza

**MDS** es la primera capacidad operativa de MARRSO Engineering. Define cómo configurar entornos, desarrollar en local, verificar cambios y operar un despliegue.

| Área | Contrato |
|---|---|
| **Entorno** | Nombres canónicos, plantillas autónomas, un `.env` privado por instalación y validación antes del arranque. [Variables de entorno](./standards/ENVIRONMENT_VARIABLES.md) |
| **Desarrollo local** | Aplicaciones en el host con recarga nativa e infraestructura necesaria en Docker. [Desarrollo local](./standards/LOCAL_DEVELOPMENT.md) |
| **Despliegue y recuperación** | Entrada de producción común, preflight, backup cuando hay datos, comprobación de salud y recuperación según el esquema. [Operación](./standards/OPERATIONS.md) · [Despliegue](./standards/DEPLOYMENT_STANDARDS.md) |
| **Calidad y seguridad** | Pruebas proporcionales al riesgo, controles de frontera y CI reproducible. [Pruebas](./standards/TESTING_STANDARDS.md) · [Seguridad](./standards/SECURITY_STANDARDS.md) · [CI/CD](./standards/CI_CD.md) |
| **Estructura y documentación** | Entradas operativas en `scripts/`, un README de entrada y una guía operativa por producto. [Estructura](./standards/PROJECT_STRUCTURE.md) · [Documentación](./standards/DOCUMENTATION_STANDARDS.md) |

El resto de los [estándares](./standards/) cubre arquitectura, stack, código, API, datos, observabilidad, IA y flujo de trabajo en Git.

## Cómo adoptar el estándar

Para un **proyecto nuevo**, sigue la [guía de inicio](./docs/NEW_PROJECT.md). Para un **producto existente**, empieza por la [guía de adopción](./docs/ADOPTION.md) y aplica el cambio por etapas.

1. **Levanta la línea base.** Identifica los comandos, variables, servicios, datos persistentes y destinos que el producto utiliza hoy.
2. **Alinea un contrato.** Adapta las plantillas al stack del proyecto y conserva los valores privados, la compatibilidad y los datos.
3. **Verifica y documenta.** Prueba los comandos, registra el alcance comprobado y actualiza `docs/OPERATIONS.md` en el mismo cambio.
4. **Registra el corte.** Alinea los consumidores antes de retirar rutas antiguas. Anota la versión y el commit del estándar cuando se adopte una referencia publicada.

La [skill de adopción](./skills/adopt-marrso-engineering/SKILL.md) lleva este procedimiento a un proyecto de MARRSO.

### Operación común

En los productos que ya implementan MDS, el operador ejecuta estos comandos desde el checkout del producto en el destino autorizado:

```bash
bash scripts/deploy.sh check
bash scripts/deploy.sh update
bash scripts/deploy.sh status
```

Consulta `docs/OPERATIONS.md` en el producto antes de ejecutar `first` o `update`. La guía identifica el destino, los datos que protege el despliegue y cómo verificar el resultado. [Estándar de la guía operativa](./standards/DOCUMENTATION_STANDARDS.md)

## Referencias del repositorio

| Recurso | Cuándo consultarlo |
|---|---|
| [Engineering Constitution](./ENGINEERING_CONSTITUTION.md) y [gobernanza](./docs/GOVERNANCE.md) | Para resolver prioridades, excepciones y cambios de contrato. |
| [Catálogo de variables](./catalog/VARIABLES.md) y [plantillas](./templates/README.md) | Para elegir nombres y adaptar archivos de entorno, Docker, CI u operación. |
| [Decisiones de arquitectura](./architecture/decisions/README.md), [patrones](./architecture/patterns/README.md) y [referencias](./architecture/reference-architectures/README.md) | Para entender decisiones transversales y sus antecedentes. |
| [Piloto](./docs/PILOT.md), [matriz de adopción](./docs/ADOPTION_MATRIX.md) y [hoja de ruta](./docs/ROADMAP.md) | Para consultar el alcance registrado y las verificaciones pendientes. La [evaluación inicial](./docs/PHASE0_ASSESSMENT.md) recoge la evidencia de los proyectos. |

## Estado y versiones

[Versión de trabajo](./VERSION) **`0.1.0-draft`**. La [guía de preparación](./docs/READINESS.md) reúne la evidencia disponible y las condiciones para activar CI compartido o automatizar producción. El [workflow Node reutilizable](./.github/workflows/node-ci.yml) ejecuta comprobaciones de solo lectura. Para consumirlo, el producto necesita acceso al repositorio y una referencia publicada fijada por SHA.

Para proponer un cambio transversal, aporta evidencia de los consumidores, explica el impacto de compatibilidad y actualiza el [changelog](./CHANGELOG.md) cuando cambie un contrato. Consulta las [instrucciones del repositorio](./AGENTS.md) antes de editar un estándar.
