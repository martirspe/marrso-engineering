# Operación de <proyecto>

> Plantilla: reemplazar marcadores, borrar secciones no aplicables y comprobar comandos antes de publicar.

## Antes de empezar

| Dato | Valor |
|---|---|
| Destino y directorio | `<host autorizado>; /opt/<proyecto>` |
| Herramientas y acceso | `<solo lo imprescindible>` |
| Configuración | `<plantilla .env*example y ubicación privada>` |

Validar: `<comando real>`. Si falla, corregir la configuración antes de continuar.

## Desarrollo

```sh
<instalar dependencias>
<iniciar infraestructura necesaria>
<iniciar aplicación>
```

Abrir `<URL>` y comprobar `<señal de salud>`. Pruebas: `<comando>`. Parada: `<comando o Ctrl+C>`. Indicar qué procesos corren en el host y cuáles en Docker si afecta al operador.

## Despliegue

**Destino:** `<host autorizado>`. **Antes:** `<precondición y backup, si aplica>`. **Versión:** `update` usa `<git pull --ff-only o digest aprobado>`.

```sh
cd /opt/<proyecto>
bash scripts/deploy.sh check
bash scripts/deploy.sh first   # solo instalación inicial
bash scripts/deploy.sh update  # solo instalación existente
bash scripts/deploy.sh status
```

Ejecutar `first` o `update`, nunca ambos en la misma operación. Éxito: `<health y smoke reales>`. Diagnóstico: `bash scripts/deploy.sh logs`. Efecto en datos o disponibilidad: `<migraciones e interrupción, si existen>`. Si falla: `<paso seguro y ruta de escalamiento>`.

## Recuperación

Backup: `<comando, alcance, ubicación, frecuencia y retención>`. Restauración ensayada: `<pasos exactos y verificación posterior>`. Rollback: `<comando y límites; solo si existe y está probado>`. Marcar **pendiente** cualquier procedimiento aún no ensayado.
