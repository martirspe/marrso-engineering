# Piloto local: `marrso`

La aplicación `marrso` se eligió **por criterios técnicos**, no por compartir el nombre de la empresa. El inventario encontró un servicio `app` en Compose, health check `/healthz`, Dockerfile multi-stage, ninguna base ni volumen persistente declarado, y scripts de build/test existentes. Hay un despliegue VPS documentado con SES, nginx y Certbot; su estado real no se verificó.

## Implementado localmente

- `APP_ENV=production` fijado por Compose; `NODE_ENV=production` conservado.
- Validador tipado compartido por el arranque SSR y `npm run env:check`; el `APP_ENV` ausente se infiere temporalmente de `NODE_ENV` para compatibilidad.
- Conflicto explícito entre `AWS_REGION` y `SES_REGION` para el cliente SES de esta aplicación, sin mostrar valores.
- Plantilla `.env.example` de desarrollo y notas operativas breves que enlazan el `DEPLOY.md` existente; se conserva `.env.production.example`.
- Pruebas negativas de configuración, typecheck, tests unitarios y build SSR.

## Brechas para adopción completa

- Confirmar destino y estado productivo, mecanismo de secretos y procedimiento de restauración/verificación real.
- Incorporar CI apropiado para esta aplicación; la plantilla central actual no es un workflow activo.
- Definir registro privado, staging, aprobación y promoción de imagen por digest antes de sustituir el build en VPS.
- Verificar que el `.env` productivo existente satisface el nuevo validador sin inspeccionar o copiar sus valores a estos documentos.
- La guía vigente usa un archivo privado preparado en el equipo como fuente para el VPS. Su ubicación local no lo convierte en configuración de desarrollo; antes de habilitar correo en desarrollo, usar credenciales independientes o mantener ese envío desactivado.

No se ejecutaron despliegues, migraciones, restores ni cambios de infraestructura.
