# Cerebro compartido

Plantilla para que todo un equipo trabaje con agentes de IA que recuerdan. Pensada para **Google Antigravity**.

Cada conversación con un agente empieza desde cero. En un equipo es peor: el agente de cada persona sabe cosas distintas, los errores que alguien corrigió ayer se repiten hoy y quien entra nuevo pasa días explicando el proyecto. Este repo resuelve eso con tres piezas simples:

1. **Un cerebro en markdown** (`cerebro/`): el estado de cada proyecto, las decisiones y los reportes del equipo. Se versiona en git y se puede abrir como vault de Obsidian.
2. **Reglas y skills** (`AGENTS.md` y `.agents/`): le dicen al agente cómo leer el cerebro al empezar y cómo escribir en él al terminar.
3. **Memoria personal separada** (`personal/`): lo que es solo tuyo se queda en tu máquina y nunca llega a git.

## Cómo funciona

```
Ana trabaja        ->  "cerrar"   ->  el agente escribe el progreso en cerebro/ y hace push
Luis empieza       ->  "empezar"  ->  el agente hace pull, lee cerebro/ y sabe lo que hizo Ana
Sofía entra nueva  ->  configurar + "soy nueva"  ->  su agente tiene el contexto del equipo desde el día uno
```

## Estructura

```
cerebro-compartido/
├── AGENTS.md                  reglas siempre activas para el agente
├── .agents/
│   ├── rules/                 reglas de memoria y seguridad
│   ├── skills/                empezar, cerrar, reporte, bienvenida
│   └── mcp_config.example.json
├── cerebro/                   memoria compartida del equipo (vault de Obsidian)
│   ├── Empieza aqui.md        el punto de entrada, siempre al día
│   ├── Equipo.md
│   ├── Convenciones.md
│   ├── Proyectos/
│   ├── Decisiones/
│   ├── Reportes/
│   └── Conceptos/
├── personal.ejemplo/          plantilla de memoria personal (se copia a personal/)
├── app/                       proyecto de ejemplo: agenda del DevFest
├── onboarding/                script de configuración y guía de herramientas
└── charla/                    guion de la demo y prompts
```

## Empezar

1. Instala [Google Antigravity](https://antigravity.google/download/) y git.
2. Clona el repo y corre el script de configuración:

   ```powershell
   ./onboarding/configurar.ps1
   ```

   En macOS o Linux: `bash onboarding/configurar.sh`

3. Abre la carpeta en Antigravity y escribe **soy nuevo** (o **soy nueva**).
4. Desde ahí, cada sesión empieza con **empezar** y termina con **cerrar**.

## Comandos

| Le dices al agente | Qué hace |
|---|---|
| `empezar` | Trae los cambios del equipo, lee el cerebro y tu memoria personal, y te dice en qué quedó todo |
| `cerrar` | Escribe tu progreso en el cerebro, revisa que no haya secretos y, con tu confirmación, hace commit y push |
| `reporte` | Escribe un reporte para quien revisa tu trabajo |
| `soy nuevo` / `soy nueva` | Te agrega al equipo y te explica el proyecto |

## Grafo del código (opcional)

Para que el agente entienda el código sin leerlo archivo por archivo, conecta un grafo de conocimiento por MCP. Copia `.agents/mcp_config.example.json` y ajusta la ruta del binario. Los detalles están en [onboarding/herramientas.md](onboarding/herramientas.md).

El grafo vive en cada máquina: no se comparte por git. Cada integrante lo genera con su propio índice.

## Lo que nunca va al cerebro

Contraseñas, tokens, llaves de API, datos personales de clientes ni nada que solo te importe a ti. Las reglas en `.agents/rules/seguridad.md` hacen que el agente lo revise antes de cada commit, pero la responsabilidad sigue siendo del equipo.

## Antes de usarlo en serio

Antigravity cambia rápido y las guías no coinciden en algunas rutas. Verifica contra la [documentación oficial](https://antigravity.google/docs/customization-discovery/) de la versión que uses:

- dónde lee `mcp_config.json` (en el workspace o en `~/.gemini/config/`)
- el campo de activación de las reglas en `.agents/rules/`

`AGENTS.md` y las skills en `.agents/skills/<nombre>/SKILL.md` sí están confirmados en la documentación.
