# Documentación de proyectos

**Criterio de lectura:** el operador debe encontrar primero dónde ejecutar, qué comando usar y cómo reconocer el resultado. El contexto adicional solo se incluye cuando cambia una decisión.

La documentación operativa debe permitir iniciar, comprobar, desplegar y recuperar cualquier proyecto sin buscar entre varios manuales. Mantener **una fuente de verdad por hecho**: código/esquema para variables, el script operativo real para comandos, Compose para servicios y una guía para decisiones y pasos humanos. README y AGENTS enlazan la guía; no repiten procedimientos.

## Estructura mínima común

| Archivo | Contenido |
|---|---|
| `README.md` | Propósito del producto, inicio rápido local con los comandos reales, enlace visible a `docs/OPERATIONS.md` y al contrato de entorno. Máximo detalle necesario para orientarse. |
| `docs/OPERATIONS.md` | Guía única de configuración, desarrollo, pruebas, despliegue y recuperación. Es la ruta objetivo para proyectos nuevos y migrados. |
| `.env.example` y `.env.production.example` si aplica | Plantillas completas para crear el `.env` privado de cada instalación; nombres canónicos y valores sintéticos sin secretos. Los tipos y reglas viven en el validador. |
| `AGENTS.md` (si existe) | Reglas para agentes y enlaces a las fuentes; sin copiar comandos que puedan quedar obsoletos. |

Un proyecto existente puede conservar temporalmente `docs/DEPLOY.md` u otra guía vigente si hay enlaces o consumidores externos. En esa etapa, README enlaza la guía real y no se crea otra copia. Al migrar, consolidar el contenido útil en `docs/OPERATIONS.md`, actualizar enlaces y retirar la guía anterior cuando se verifiquen sus consumidores. No crear archivos vacíos ni documentación por cada subsistema sin una necesidad de operación real.

## Orden de la guía operativa

1. **Requisitos y alcance:** sistema, herramientas y destino de cada comando; indicar cuando una capacidad no aplica.
2. **Configuración:** origen de variables, plantilla de desarrollo y, si existe, plantilla de producción; enlace al esquema, nombres obligatorios y `env:check`; nunca valores privados.
3. **Desarrollo y pruebas:** comandos locales aplicables y comandos de tests que `check` ejecuta.
4. **Producción:** desde `/opt/<proyecto>`, `bash scripts/deploy.sh check`, `first` (si aplica), `update`, `status` y `logs`; CI usa la misma acción. Indicar qué hace `update` en ese proyecto: `git pull --ff-only` o promoción de digest.
5. **Datos y recuperación:** alcance/frecuencia/ubicación de backup, procedimiento de restauración ensayado y rollback solo cuando existe; efectos sobre datos y servicios compartidos.
6. **Verificación y fallos:** health/smoke, cómo reconocer éxito o fallo y dónde consultar logs redactados.

Cada sección ocupa solo lo que el operador necesita. Usar comandos exactos y comprobados, tablas breves para diferencias, y enlaces al estándar central solo para reglas transversales. No copiar listados de todas las variables, opciones no usadas, textos genéricos ni historiales extensos. Los ADR documentan decisiones duraderas, no cada edición.

## Regla de cambio y cierre

Antes de publicar una guía, comprobar que cada paso sea una acción concreta, que los comandos se puedan copiar, y que los pasos sobre datos o disponibilidad indiquen precondición, efecto, señal de éxito y recuperación. Evitar marcadores de posición, secciones no aplicables y repeticiones. La brevedad no justifica omitir una advertencia operativa necesaria.

Todo cambio de variable, comando, CI, despliegue o recuperación actualiza README, las plantillas `.env*example` aplicables, guía y enlaces afectados **en el mismo cambio**. Eliminar instrucciones antiguas tras migrar consumidores; una nota temporal de compatibilidad incluye su condición de retirada. Contrastar cada comando con scripts/CI y cada nombre de variable con esquema y consumidores. Revisar enlaces, lenguaje y ausencia de secretos. Si no se comprobó en producción, decirlo sin presentar la guía como validada allí.

## Organización de `docs/`

Mantener la raíz de `docs/` corta: `README.md` como índice, `OPERATIONS.md` como guía única y `ENVIRONMENT.md` si existe un contrato de configuración separado. Agrupar el resto por propósito estable, por ejemplo `architecture/` y `decisions/`, `product/`, `design/`, `ux/`, `operations/`, `reviews/`, `agents/` y `sales/`. Crear solo carpetas con contenido real; conservar nombres de dominio propios del proyecto.

Al reorganizar un proyecto existente, inventariar archivos y enlaces antes de moverlos. Actualizar referencias relativas y rutas literales en README, AGENTS, skills, scripts, CI, ejemplos y documentos; verificar enlaces y comandos después. Retirar rutas legacy cuando todos los consumidores conocidos estén migrados. Si existe un consumidor externo que no puede actualizarse, documentar la transición y su criterio de retirada, sin duplicar manuales. Mantener los ADR y reportes históricos identificables sin mezclarlos con la guía operativa.