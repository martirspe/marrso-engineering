# Evolución de MARRSO Engineering

El framework crece por evidencia y adopción, no por completar carpetas. **La fase activa alinea variables equivalentes, comandos y controles operativos con soluciones sencillas.** Una capacidad se considera implementada solo cuando tiene contrato, consumidor real, pruebas, dueño y mecanismo de actualización.

| Capacidad | Estado actual | Siguiente gate |
|---|---|---|
| Engineering Constitution | Borrador local | Revisar con reglas de producto y aprobar primera versión |
| Arquitectura y estructura | Guías y evaluación transversal local | ADRs con casos reales de dos productos |
| Entornos y despliegue (MDS) | Piloto local en `marrso`; estándar central | Confirmar producción, CI, secretos y recuperación antes de ampliar |
| Seguridad y calidad | Reglas transversales | Integrar checks según riesgo sin romper CI existente |
| Documentación y agentes | Guías y fuente de verdad | Adoptar enlaces y excepciones en cada repo, sin duplicación |
| Plantillas de proyectos | Ejemplos de entorno/Docker/CI | Probar en un proyecto nuevo; no imponer stack universal |
| Paquetes compartidos | Pospuestos por decisión del usuario; ninguno extraído | Reabrir solo en una fase futura solicitada explícitamente |
| Comando operativo común | Contrato definido; falta adopción por app | `bash scripts/deploy.sh update` probado en dos topologías y después migración gradual |
| Toolkit o generador adicional | Opcional; no iniciado | Considerar solo si dos apps muestran repetición equivalente que las plantillas no resuelven |
| Portal interno | No iniciado | Necesidad operativa clara que un índice de repositorios no resuelva |

## Secuencia

1. **Publicar base revisada:** Constitución, MDS, catálogo, plantillas, versionamiento y repositorio remoto privado.
2. **Probar MDS:** completar un piloto sin despliegue automático inicial; medir tiempo de setup, errores de configuración y facilidad de recuperación.
3. **Extender por riesgo:** priorizar productos con CI y operación conocida; preservar datos y contratos; registrar excepciones.
4. **Adopción operativa:** probar el comando común en dos topologías, actualizar guías y retirar comandos antiguos cuando no tengan consumidores. Extraer código compartido solo donde haya repetición comprobada.

No se impone una fecha ni una migración masiva. Cada etapa puede detenerse si costo, rendimiento o riesgo superan el beneficio.
