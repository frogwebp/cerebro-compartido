---
type: guion
duracion_demo: 20 min
---

# Guion de la demo

Todo con Google Antigravity. Los prompts exactos están en [prompts.md](prompts.md).

## Antes del evento

- [ ] Fijar la versión de Antigravity con la que ensayas. No actualizar la semana del evento.
- [ ] Correr `./charla/preparar-demo.ps1` (crea `C:\demo-cerebro\` con el remoto, Ana, Luis y `sin-cerebro`).
- [ ] Confirmar que Antigravity carga `AGENTS.md`, las reglas y las 4 skills en las carpetas `ana` y `luis`.
- [ ] Ensayar completo 3 veces, con cronómetro. En cada ensayo, al terminar cada acto: `git tag acto-N` y `git push --tags` desde la carpeta de quien trabajó.
- [ ] Grabar un video de respaldo de cada acto.
- [ ] Obsidian con `C:\demo-cerebro\luis\cerebro` abierto en la vista de grafo.
- [ ] Plan pagado del modelo, hotspot propio y el portátil conectado a la corriente.

## Acto 1: un agente sin memoria (2 min)

1. Abrir `C:\demo-cerebro\sin-cerebro` en Antigravity.
2. Prompt 1.1. El agente lee el código pero no sabe quién es el equipo, qué se decidió ni qué falta.
3. Mensaje para el público: el código dice *qué hay*, no *por qué* ni *qué sigue*.

## Acto 2: Ana trabaja (7 min)

1. Abrir `C:\demo-cerebro\ana`.
2. Prompt 2.1 (`empezar`). Responde con el estado, sabe que a Ana le toca el filtro por track.
3. Prompt 2.2. Mostrar el plan (Artifact) antes de aprobar. Que respete la decisión 0001 (sin build) sin que nadie se lo diga.
4. Que el agente abra la app en el navegador integrado y muestre la captura con el filtro funcionando.
5. Prompt 2.3 (`cerrar`). Mostrar la entrada nueva en `Progreso.md`, la acción marcada en `Empieza aqui.md` y el push.

Plan B: si el agente se traba, `git checkout acto-2` en la carpeta de Ana y seguir.

## Acto 3: Luis retoma (6 min)

1. Abrir `C:\demo-cerebro\luis`.
2. Prompt 3.1 (`empezar`). El agente hace pull y dice: Ana terminó el filtro por track.
3. Prompt 3.2 (favoritos). Remate: usa `localStorage` con la clave `agenda-favoritos` porque lo dice la decisión 0002, escrita por Ana. Nadie se lo explicó a Luis.
4. Prompt 3.3 (`reporte`). Queda un reporte para que Ana revise.
5. Prompt 3.4 (`cerrar`).

## Acto 4: Sofía entra al equipo (4 min)

1. En una terminal:

   ```powershell
   git clone C:\demo-cerebro\remoto.git C:\demo-cerebro\sofia
   C:\demo-cerebro\sofia\onboarding\configurar.ps1 -Nombre "Sofía" -Rol "Diseño"
   ```

2. Abrir `C:\demo-cerebro\sofia` y usar el prompt 4.1 (`soy nueva`).
3. El agente la agrega a `Equipo.md`, le explica el proyecto y le propone una tarea sin dueño (compartir charla o mostrar la sala).

## Cierre (1 min)

Mostrar el grafo de Obsidian: las notas nuevas de Ana, Luis y Sofía conectadas a las decisiones. "La memoria no vive en ningún agente. Vive en el repo del equipo."

## Si algo falla

| Falla | Qué hacer |
|---|---|
| El agente se traba o tarda | `git checkout acto-N` y seguir desde ahí |
| Se cae el internet | Pasar al video del acto |
| Conflicto en el push | Dejar que el agente lo resuelva (la skill `cerrar` lo contempla); si tarda, `acto-N` |
| Se acaba la cuota | Video del acto |
