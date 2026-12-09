---
type: guia
---

# Herramientas

## Obligatorias

| Herramienta | Para qué | Dónde |
|---|---|---|
| Google Antigravity | El agente | [antigravity.google/download](https://antigravity.google/download/) |
| git | Compartir el cerebro | [git-scm.com](https://git-scm.com) |

## Recomendadas

### Obsidian

Abre la carpeta `cerebro/` como vault. No hace falta para que el agente funcione, pero la vista de grafo muestra cómo se conectan las notas y es la mejor forma de que una persona recorra la memoria del equipo.

### Un servidor estático para la app

La agenda no tiene build. Cualquiera de estos sirve:

```
npx serve app
python -m http.server 8000 --directory app
```

## Opcional: grafo del código por MCP

Un grafo de conocimiento deja que el agente pregunte "¿quién llama a esta función?" en lugar de leer archivos a ciegas. En proyectos pequeños como la agenda no hace falta. En proyectos grandes cambia mucho.

### codebase-memory-mcp

1. Instálalo desde [github.com/DeusData/codebase-memory-mcp](https://github.com/DeusData/codebase-memory-mcp).
2. Copia `.agents/mcp_config.example.json` a `.agents/mcp_config.json` y cambia las dos rutas.
3. Revisa en la documentación de tu versión de Antigravity si lee la configuración desde el workspace o desde `~/.gemini/config/mcp_config.json`. Si es la segunda, pon ahí el mismo bloque.
4. Reinicia Antigravity y pídele al agente que indexe el repo.

`mcp_config.json` está en `.gitignore` porque cada máquina tiene sus propias rutas.

### Problemas conocidos

- **Rutas con tildes o ñ en Windows:** algunos binarios fallan en silencio si la carpeta de usuario tiene caracteres como `ñ`. Usa una ruta sin tildes para los índices (por ejemplo `C:\indices\`) y apúntala con `CBM_CACHE_DIR`.
- **El índice no se actualiza solo:** después de cambios grandes, pide al agente que detecte cambios o vuelva a indexar. La skill `empezar` ya lo intenta.

## Opcional: indexar notas con Gemini

Los grafos de código se arman leyendo la sintaxis, sin IA. Las notas en prosa necesitan un modelo para extraer conceptos y relaciones. Si usas una herramienta de grafos que lo permita, una llave de la API de Gemini (con su plan gratuito) alcanza para un vault pequeño. Guarda la llave en una variable de entorno, nunca en el repo.
