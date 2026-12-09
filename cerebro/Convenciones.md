---
type: convenciones
---

# Convenciones

## Código

- La app de la agenda no usa build: HTML, CSS y JavaScript sin dependencias. Ver [[0001-app-sin-build]].
- Los datos viven en `app/data/agenda.json`. La interfaz nunca tiene charlas escritas a mano.
- Primero el teléfono: todo se diseña a 375 px de ancho y luego se adapta.
- Textos de la interfaz en español.

## Notas

- Toda nota lleva frontmatter con `type`.
- Las entradas de progreso llevan fecha y autor, la más nueva arriba.
- Se enlaza con `[[ ]]` para que el grafo de Obsidian muestre las relaciones.

## Git

- Commits en español, en presente: "agrega filtro por track".
- Los cierres de sesión usan `cerebro: cierre de sesion de <nombre>`.
