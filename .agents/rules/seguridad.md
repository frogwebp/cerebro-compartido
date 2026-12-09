---
trigger: always_on
description: Qué revisar antes de escribir en el cerebro o hacer commit
---

# Seguridad

Todo lo que entra a `cerebro/` termina en git y lo lee todo el equipo. Lo que llega al historial de git es muy difícil de borrar.

## Nunca escribas en el repo

- Contraseñas, tokens, llaves de API, cookies o credenciales de sesión.
- Cadenas de conexión a bases de datos con usuario y contraseña.
- Datos personales de clientes o usuarios (nombres completos, cédulas, teléfonos, correos).
- Nada de `personal/`.

## Antes de cada commit

1. Revisa el diff completo (`git diff --staged`).
2. Busca patrones sospechosos: `password`, `secret`, `token`, `api_key`, `sk-`, `AIza`, `BEGIN PRIVATE KEY`, y cadenas largas que parezcan llaves.
3. Si encuentras algo, **detente**. No hagas commit. Dile a la persona qué encontraste y dónde.
4. Si un secreto ya llegó a un commit, no basta con borrarlo en el siguiente: hay que rotarlo. Avisa.

## Si te piden algo de esto

Si la persona te pide guardar una credencial en el cerebro "para que el equipo la tenga", explica que va en el gestor de contraseñas del equipo, no aquí.
