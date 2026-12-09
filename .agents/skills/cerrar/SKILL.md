---
name: cerrar
description: Cierra una sesión de trabajo guardando el progreso en la memoria del equipo y subiéndolo a git. Úsala cuando la persona diga "cerrar", "close" o que terminó por hoy.
---

# Cerrar sesión

## Pasos

1. **Reconstruye lo que pasó.** Revisa la conversación y `git diff` / `git status`. Arma una lista corta: qué cambió, en qué archivos, qué se probó y qué no.

2. **Confirma con la persona.** Muestra la lista y pregunta: "¿Falta algo o hay algo que no deba quedar?" Ajusta con su respuesta.

3. **Escribe en el cerebro:**
   - Agrega una entrada arriba de `cerebro/Proyectos/<proyecto>/Progreso.md`:

     ```markdown
     ## AAAA-MM-DD · <nombre>

     - Qué se hizo, con archivos concretos.
     - Qué se probó y cómo.
     - Qué quedó pendiente o sin probar.
     ```

   - Actualiza `cerebro/Empieza aqui.md`: marca con `[x]` lo terminado, agrega las nuevas próximas acciones con el nombre de quien las toma y cambia la fecha de `actualizado`.
   - Si se tomó una decisión que el equipo debe respetar, crea `cerebro/Decisiones/NNNN-titulo.md` con el siguiente número libre (formato en `cerebro/Decisiones/0001-app-sin-build.md`).
   - Si hay algo que solo le sirve a esta persona, va a `personal/notas.md`, no al cerebro.

4. **Revisa seguridad.** Aplica `.agents/rules/seguridad.md` sobre todo lo que vas a subir. Si encuentras algo, detente.

5. **Guarda y comparte, con confirmación:**
   - Muestra el resumen de archivos que vas a incluir.
   - Si la persona confirma, corre:

     ```
     git add -A
     git commit -m "cerebro: cierre de sesion de <nombre>"
     git pull --rebase
     git push
     ```

   - Si `git pull --rebase` da conflicto en un archivo de `cerebro/`, resuélvelo conservando las entradas de ambas personas (nunca borres la entrada de otro) y continúa.

6. **Confirma en una línea** qué quedó guardado y dónde.
