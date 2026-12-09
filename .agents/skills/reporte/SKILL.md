---
name: reporte
description: Escribe un reporte de trabajo para quien revisa a esta persona. Úsala cuando digan "reporte", "report" o pidan que alguien revise su trabajo.
---

# Reporte

## Pasos

1. Busca en `cerebro/Equipo.md` quién revisa el trabajo de esta persona (columna "Revisa a"). Si no hay nadie asignado, pregunta.
2. Reúne lo hecho desde el último reporte de esta persona en `cerebro/Reportes/` (o desde el principio, si es el primero), usando `Progreso.md` y `git log --author`.
3. Crea `cerebro/Reportes/AAAA-MM-DD-<nombre>.md`:

   ```markdown
   ---
   type: reporte
   fecha: AAAA-MM-DD
   autor: <nombre>
   para: <revisor>
   estado: pendiente
   ---

   # Reporte de <nombre>

   ## Qué hice
   ## Qué necesito que revises
   ## Dudas o bloqueos
   ```

4. "Qué necesito que revises" debe nombrar archivos o pantallas concretas. Nada de "todo".
5. No hagas commit aquí. El reporte se sube con el próximo `cerrar`, salvo que la persona pida subirlo ya.

Cuando el revisor lo lea en su `empezar` y termine la revisión, cambia `estado: pendiente` a `estado: revisado` y agrega sus comentarios al final.
