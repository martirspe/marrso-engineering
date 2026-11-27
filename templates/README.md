# Plantillas

Son puntos de partida **para proyectos nuevos** o cambios revisados en PR. No son una instalación ni un mecanismo de sincronización. Eliminar campos y servicios no utilizados. Nunca copiar directamente sobre un despliegue existente: revisar nombres de servicios, volúmenes, redes, puertos y dependencias.

| Ruta | Uso |
|---|---|
| `environment/.env.example` | Ejemplo mínimo; añadir solo claves consumidas, grupos útiles y comentarios necesarios |
| `docker/Dockerfile.node` | Esqueleto de build Node; fijar digest, revisar rutas/comandos y verificar permisos antes de usar |
| `docker/.dockerignore` | Exclusiones básicas de build |
| `compose/compose.yaml` | Esqueleto de servicio sin base de datos ni proxy impuestos |
| `github-actions/node-ci.yml` | Ejemplo de llamada al workflow reutilizable; requiere dueño y commit MDS publicados |
| `operations/deploy.sh` | Punto de partida para el comando común; conectar acciones reales del proyecto y probarlas antes de uso productivo |
| `operations/OPERATIONS.md` | Estructura breve de la guía operativa única; reemplazar instrucciones con las capacidades reales |

El workflow reusable de Node está en `.github/workflows/node-ci.yml`. Requiere `package-lock.json` en la raíz y los scripts habilitados por sus inputs. Para llamarlo desde un repo privado, GitHub Actions debe permitir acceso al repositorio privado de MDS. Un workflow de despliegue se añadirá cuando un piloto demuestre registro y destino.
