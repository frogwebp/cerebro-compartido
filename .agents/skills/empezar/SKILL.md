---
name: empezar
description: Inicia una sesión de trabajo cargando la memoria del equipo. Úsala cuando la persona diga "empezar", "start" o pregunte en qué quedó el trabajo.
---

# Empezar sesión

## Pasos

1. **Identifica a la persona.** Lee `personal/notas.md`. Si no existe, usa `git config user.name` y menciona que conviene correr `onboarding/configurar.ps1`.

2. **Trae los cambios del equipo.**
   - Corre `git status --porcelain`.
   - Si no hay cambios locales, corre `git pull --rebase`.
   - Si hay cambios locales, no hagas pull. Avisa que hay trabajo sin guardar y sigue con lo que hay.

3. **Lee el cerebro, en este orden:**
   1. `cerebro/Empieza aqui.md`
   2. `cerebro/Equipo.md`
   3. El `Progreso.md` de cada proyecto activo listado en `Empieza aqui.md` (solo las 3 entradas más recientes)
   4. Los reportes en `cerebro/Reportes/` dirigidos a esta persona que sigan con `estado: pendiente`
   5. Las decisiones en `cerebro/Decisiones/` de los últimos 14 días

4. **Si hay un grafo del código conectado por MCP**, pide que detecte cambios desde la última indexación. Si no hay ninguno, sigue sin él.

5. **Responde en máximo 6 líneas:**
   - Qué cambió desde la última sesión de esta persona y quién lo hizo.
   - Qué le toca a ella según `Empieza aqui.md` o sus notas personales.
   - Reportes pendientes de revisar, si hay.
   - Cualquier contradicción que encontraste entre el cerebro y el código.

No escribas nada en el cerebro durante este paso. Solo lees.
