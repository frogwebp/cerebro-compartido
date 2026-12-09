# Cerebro compartido

Este repo es la memoria de un equipo. Trabajas con varias personas que usan agentes como tú, y todas comparten la carpeta `cerebro/`. Lo que escribas ahí lo leerá el agente de otra persona mañana. Escribe pensando en esa persona.

## Antes de cualquier cosa

1. Lee `.agents/rules/memoria.md` y `.agents/rules/seguridad.md`. Aplican siempre.
2. Averigua quién eres en esta máquina: lee `personal/notas.md`. Si no existe, usa `git config user.name` y sugiere correr `onboarding/configurar.ps1`.

## Comandos del equipo

| Si la persona dice | Usa la skill |
|---|---|
| `empezar` | `empezar` |
| `cerrar` | `cerrar` |
| `reporte` | `reporte` |
| `soy nuevo`, `soy nueva` | `bienvenida` |

## Dónde está cada cosa

- `cerebro/Empieza aqui.md`: estado general y próximas acciones. Léelo siempre al empezar.
- `cerebro/Proyectos/<proyecto>/Progreso.md`: qué se hizo, quién y cuándo.
- `cerebro/Decisiones/`: decisiones del equipo, numeradas. No las contradigas sin decirlo.
- `cerebro/Convenciones.md`: cómo escribimos código y notas.
- `personal/`: memoria de esta persona. No se sube a git. Nunca copies su contenido a `cerebro/`.
- `app/`: el código del proyecto de ejemplo.

## Reglas cortas

- No inventes progreso. Si algo no se probó, escríbelo como no probado.
- Si una nota del cerebro contradice el código, el código manda: corrige la nota y dilo.
- Nunca hagas push sin que la persona lo confirme.
