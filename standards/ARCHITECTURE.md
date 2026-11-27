# Arquitectura

**Estado:** guía para decisiones nuevas; no autoriza refactorización de aplicaciones actuales.

- Delimitar responsabilidades por dominio y mantener dependencias visibles. Elegir módulo dentro de un monolito antes de crear servicios separados sin necesidad operativa comprobada.
- El contrato público se versiona; cambios de cliente y servidor que comparten contrato se prueban juntos.
- Identidad, tenant, precios, stock y permisos provienen de fuentes confiables del servidor, nunca de valores que el cliente afirma tener.
- Elegir integración síncrona, cola o evento según necesidad de latencia, fiabilidad e idempotencia; documentar reintentos y duplicados.
- Registrar un ADR si la decisión afecta varios repositorios, datos persistentes, interoperabilidad o costos operativos.

HABIX, Agopify, Reclamo Fácil y otros productos pueden mantener patrones diferentes. El [catálogo tecnológico](TECHNOLOGY_STACK.md) y las [arquitecturas de referencia](../architecture/reference-architectures/README.md) orientan productos nuevos; no reemplazan las constituciones de producto.
