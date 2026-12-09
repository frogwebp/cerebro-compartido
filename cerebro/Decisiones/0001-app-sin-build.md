---
type: decision
numero: 1
fecha: 2026-11-20
autor: Luis
estado: aceptada
---

# 0001: La agenda no usa build

## Contexto

La app es pequeña, la va a tocar gente distinta en cada sesión y tiene que poder abrirse en cualquier máquina sin instalar nada.

## Decisión

HTML, CSS y JavaScript sin frameworks ni paso de build. Se sirve como archivos estáticos.

## Consecuencias

- Cualquiera la corre con un servidor estático (`npx serve app` o `python -m http.server`).
- Si un agente propone agregar React, Vite u otra dependencia, primero tiene que proponer cambiar esta decisión.
