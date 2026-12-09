---
type: decision
numero: 2
fecha: 2026-11-21
autor: Ana
estado: aceptada
---

# 0002: Los favoritos se guardan en el dispositivo

## Contexto

No queremos pedir cuenta ni login para algo tan simple como marcar charlas.

## Decisión

Los favoritos se guardan en `localStorage` del navegador, con la clave `agenda-favoritos` y una lista de ids.

## Consecuencias

- No hay backend ni datos personales que cuidar.
- Si alguien cambia de teléfono, pierde sus favoritos. Es aceptable para un evento de un día.
