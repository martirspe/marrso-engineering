# Catálogo de variables

Este catálogo fija nombres canónicos solo para conceptos con semántica comprobada; no obliga a usar variables que una aplicación no consume. `requiredIn` y defaults se definen por proceso. Los nombres con alcance propio (por ejemplo, una cuenta de cobro de la plataforma frente a la cuenta de un comercio) no se fusionan aunque compartan proveedor.

| Nombre | Tipo/validación mínima | Sensibilidad | Exposición | Uso / evidencia |
|---|---|---|---|---|
| `APP_ENV` | enum `development,test,staging,production` | No | Servidor/CI | Nuevo selector operativo; no reemplaza `NODE_ENV` |
| `NODE_ENV` | enum Node | No | Servidor/build | Existente en varios proyectos; staging usa `production` |
| `PORT` | entero 1–65535 | No | Servidor | Puerto interno de proceso, no siempre puerto publicado |
| `DATABASE_URL` | URL del driver correspondiente | **Sí** | Servidor | Prisma/ORM en agopify, aloja, gohabix, mindiq, vampireza y zendix |
| `REDIS_URL` | URL Redis | **Sí si incluye credencial** | Servidor | Cache/colas en varios proyectos |
| `POSTGRES_DB`, `POSTGRES_USER` | cadenas no vacías | No / según política | Infraestructura | Inicialización del contenedor PostgreSQL |
| `POSTGRES_PASSWORD` | cadena no vacía | **Sí** | Infraestructura | Inicialización del contenedor PostgreSQL |
| `JWT_SECRET` | secreto fuerte, sin default productivo | **Sí** | Servidor | Nombre actual en varios proyectos; semántica por revisar |
| `JWT_ACCESS_SECRET`, `JWT_REFRESH_SECRET` | secretos separados | **Sí** | Servidor | Agopify y otros; no fusionar con `JWT_SECRET` automáticamente |
| `CORS_ORIGIN` | un origen exacto | No | Servidor | Canónico solo si el consumidor admite un origen |
| `CORS_ORIGINS` | lista de orígenes explícitos | No | Servidor | Canónico si el consumidor admite varios; migrar `CORS_ORIGIN` usado como lista solo con prueba del parser y de usos que exigen uno |
| `PUBLIC_API_URL` | origen público del API | No | Público **solo si se usa en cliente** | No incluye ruta versionada |
| `PUBLIC_API_BASE_URL` | URL pública con prefijo de ruta del API | No | Público **solo si se usa en cliente** | Incluye `/api/v1` u otro prefijo; no equivale al origen |
| `OPENAI_API_KEY` | secreto no vacío si IA activa | **Sí** | Servidor | Aloja, gohabix, mycv y otros |
| `OPENAI_MODEL` | identificador permitido | No | Servidor | Requerido solo si proveedor activo lo necesita |
| `AWS_REGION` | región AWS válida | No | Servidor/CI | Región de servicios AWS; puede diferir de la región de S3/SES de una app |
| `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY` | credencial AWS | **Sí** | Servidor/CI | Nombre oficial SDK; preferir identidad temporal cuando sea viable |
| `MERCADOPAGO_ACCESS_TOKEN`, `MERCADOPAGO_WEBHOOK_SECRET` | secreto | **Sí** | Servidor | Solo proyectos con Mercado Pago activo |
| `MERCADOPAGO_PUBLIC_KEY` | clave pública | No | Público si la integración lo requiere | No autoriza exponer el access token |
| `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` | host, puerto, usuario, secreto | `SMTP_PASS`: **sí** | Servidor | Conservar nombres existentes; `SMTP_PASSWORD` requiere migración explícita |
| `EMAIL_PROVIDER`, `EMAIL_MODE` | enum por proyecto | No | Servidor | Nombres relacionados, semántica no necesariamente igual |
| `GA4_MEASUREMENT_ID` | identificador GA4 `G-...` | No | Público con consentimiento | Canónico para la propiedad web de la aplicación; `GA_MEASUREMENT_ID` y `MARKETING_GA4_ID` son nombres a migrar donde tengan este significado |
| `META_PIXEL_ID` | identificador del píxel Meta | No | Público con consentimiento | Canónico para el píxel propio de la aplicación; no es el píxel de cada tenant |
| `META_CAPI_ACCESS_TOKEN` | token Conversions API del píxel propio | **Sí** | Servidor | Canónico cuando corresponde a `META_PIXEL_ID`; no confundir con tokens de canales Meta |
| `META_CAPI_APP_SECRET` | secreto de la aplicación Meta que emitió el token CAPI | **Sí** | Servidor | Opcional para `appsecret_proof`; puede diferir del `META_APP_SECRET` de canales |
| `META_CAPI_GRAPH_VERSION` | versión `vN.0` de Graph API | No | Servidor | Versión usada por CAPI; puede avanzar separada de los canales |
| `META_CAPI_TEST_EVENT_CODE` | código temporal de Test Events | No | Servidor | Canónico para pruebas CAPI; retirar antes de medir campañas reales |
| `TIKTOK_PIXEL_ID` | identificador del píxel TikTok propio | No | Público con consentimiento | Canónico para la web de la aplicación; no confundir con píxeles de tenants |
| `TURNSTILE_SITE_KEY` | clave pública | No | Público | Distinta de `TURNSTILE_SECRET_KEY` |
| `TURNSTILE_SECRET_KEY` | secreto | **Sí** | Servidor | Nunca compilar en frontend |

## Política de nombres nuevos

Usar nombre oficial del SDK/proveedor cuando exista. Para un concepto propio, prefijo semántico y nombre explícito. Antes de inventar un nombre, buscar en este catálogo y en contratos de aplicaciones similares. El nombre canónico se aprueba cuando se comprueba igualdad de propósito, formato y consumidor; un parecido textual no basta.

El prefijo de alcance se conserva cuando evita mezclar credenciales o datos de actores distintos. En Agopify, `PLATFORM_MERCADOPAGO_*` pertenece al cobro de planes de la plataforma; las credenciales de los comercios viven en la base cifrada. `JWT_ACCESS_SECRET` y `JWT_REFRESH_SECRET` son claves distintas, no aliases de `JWT_SECRET`. `SES_REGION` puede diferir de `AWS_REGION`. `CORS_ORIGIN` y `CORS_ORIGINS`, y `PUBLIC_API_URL` y `PUBLIC_API_BASE_URL`, tienen contratos distintos como se indica arriba.

## Aliases comprobados por aplicación

| Aplicación | Canónico | Alias existente | Justificación | Conflicto |
|---|---|---|---|---|
| `marrso` (servidor SES) | `AWS_REGION` | `SES_REGION` | Ambos alimentan el mismo `SESv2Client` en `src/server.ts`; se conserva la lectura legacy durante el piloto | El validador falla antes de escuchar si ambos difieren |

Esto **no** convierte `SES_REGION` en alias global: en otra aplicación SES y otros servicios AWS pueden usar regiones diferentes. Los demás candidatos del inventario (`GA_MEASUREMENT_ID`/`GA4_MEASUREMENT_ID`, URLs públicas, correos TLS, etc.) siguen pendientes. Cada alias adicional requiere aplicaciones afectadas, semántica, versión de introducción y condición de retirada.
