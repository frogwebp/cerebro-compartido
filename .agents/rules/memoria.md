---
trigger: always_on
description: Qué se guarda en la memoria compartida, qué en la personal y cómo se escribe
---

# Memoria

## Qué va en cada lugar

| Tipo de información | Dónde |
|---|---|
| Estado del proyecto, próximas acciones | `cerebro/Empieza aqui.md` |
| Lo que se hizo en una sesión | `cerebro/Proyectos/<proyecto>/Progreso.md` |
| Una decisión que el equipo debe respetar | `cerebro/Decisiones/NNNN-titulo.md` |
| Una idea o patrón reutilizable | `cerebro/Conceptos/` |
| Trabajo para que alguien lo revise | `cerebro/Reportes/` |
| Preferencias, pendientes y notas propias | `personal/notas.md` |
| Contraseñas, tokens, datos de clientes | En ningún lado del repo |

## Cómo se escribe en el cerebro

- Toda nota lleva frontmatter con al menos `type`, y si es una entrada, `fecha` y `autor`.
- Las entradas de progreso van arriba (la más nueva primero) con fecha `AAAA-MM-DD` y el nombre de quien trabajó.
- Escribe hechos verificables: qué cambió, en qué archivos, qué se probó y qué quedó pendiente.
- Enlaza notas relacionadas con `[[Nombre de la nota]]` para que el grafo de Obsidian las conecte.
- Antes de crear una nota, busca si ya existe una sobre lo mismo. Actualiza en lugar de duplicar.
- Corto es mejor. Si una entrada pasa de 15 líneas, probablemente sean dos.

## Lo que no se guarda

- Lo que ya está en el código o en el historial de git.
- Conversaciones completas. Solo las conclusiones.
- Opiniones sobre personas del equipo.
