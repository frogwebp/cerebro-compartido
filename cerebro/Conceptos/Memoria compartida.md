---
type: concepto
---

# Memoria compartida

Un agente no recuerda conversaciones anteriores. Lo que el equipo aprende tiene que vivir fuera del agente, en archivos que todos pueden leer.

## Dos tipos de memoria

- **Memoria humana:** decisiones, progreso, ideas, reportes. Vive en `cerebro/` como markdown.
- **Memoria de máquina:** grafos del código que el agente consulta por MCP. Se genera en cada máquina.

## Compartida y personal

- Compartida: lo que otra persona del equipo necesitaría saber mañana.
- Personal: lo que solo te sirve a ti. Vive en `personal/` y no se sube.

## Por qué en archivos

Si la memoria vive dentro de una herramienta, cambiar de herramienta es empezar de cero. En markdown y git, la memoria es del equipo.

Relacionado: [[Empieza aqui]], [[Convenciones]]
