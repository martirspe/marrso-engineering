# Preparación para adoptar MARRSO Engineering

**Estado local:** listo como referencia versionable para iniciar PRs de adopción por proyecto. No es una plataforma productiva desplegada ni un release publicado.

## Verificado en este repositorio

- Existe `ENGINEERING_CONSTITUTION.md` y los quince estándares previstos, más contratos MDS de CI y operación.
- Los enlaces relativos de Markdown resuelven localmente.
- El workflow Node compartido usa acciones fijadas por SHA, permisos de lectura y un script de test elegido explícitamente por el consumidor. No recibe secretos ni despliega.
- Las plantillas son ejemplos que requieren adaptar imagen, rutas, puertos, scripts y destino; no se copian automáticamente.
- El piloto local `marrso` validó entorno, typecheck, tests unitarios y build SSR; no validó deploy remoto.

## Condiciones antes de usar CI compartido

1. Revisar contenido y crear primer commit de este repositorio.
2. Crear remoto privado con el dueño GitHub decidido por MARRSO y publicar una versión etiquetada.
3. Configurar acceso de GitHub Actions desde los repositorios consumidores al repositorio privado.
4. Sustituir `OWNER` y `MDS_COMMIT_SHA` en el ejemplo de caller por valores reales; elegir versión Node y un script de test no interactivo.
5. Ejecutar y revisar el workflow en un PR del proyecto piloto antes de hacerlo requisito de rama.

## Condiciones antes de CI/CD productivo

Registro privado, identidad temporal, protección/aprobadores de entornos, staging, escaneo de secretos/dependencias/imágenes, backup y recuperación probada. El workflow actual no implementa esas etapas. Cada destino necesita su diseño y prueba; no activar una plantilla genérica de producción.

## Condiciones antes de otros proyectos

Inspeccionar reglas locales y cambios Git, verificar variables realmente consumidas y servicios persistentes, y adoptar por PR pequeño. El inventario inicial no demuestra equivalencias entre variables ni estado de producción. Documentar excepciones y comandos reales, sin duplicar guías existentes.
