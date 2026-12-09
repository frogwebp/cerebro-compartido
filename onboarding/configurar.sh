#!/usr/bin/env bash
# Configura esta maquina para trabajar con el cerebro compartido.
# Uso: bash onboarding/configurar.sh [nombre] [rol]
# Solo crea archivos locales (personal/). No toca cerebro/ ni hace commits.

set -euo pipefail
raiz="$(cd "$(dirname "$0")/.." && pwd)"

echo
echo "Cerebro compartido: configuracion local"
echo

# 1. git
if ! command -v git >/dev/null 2>&1; then
  echo "Falta git. Instalalo desde https://git-scm.com y vuelve a correr este script."
  exit 1
fi
echo "[ok] git instalado"

# 2. Datos de la persona
nombre="${1:-}"
rol="${2:-}"
[ -z "$nombre" ] && read -r -p "Tu nombre: " nombre
[ -z "$rol" ] && read -r -p "Tu rol en el equipo: " rol
if [ -z "$nombre" ]; then
  echo "El nombre es obligatorio."
  exit 1
fi

# 3. Memoria personal
notas="$raiz/personal/notas.md"
if [ -f "$notas" ]; then
  echo "[ok] personal/notas.md ya existe, no lo toco"
else
  mkdir -p "$raiz/personal"
  NOMBRE="$nombre" ROL="$rol" awk '{ gsub(/\{\{NOMBRE\}\}/, ENVIRON["NOMBRE"]); gsub(/\{\{ROL\}\}/, ENVIRON["ROL"]); print }' \
    "$raiz/personal.ejemplo/notas.md" > "$notas"
  echo "[ok] creado personal/notas.md (solo en esta maquina)"
fi

# 4. Identidad en git para este repo
cd "$raiz"
# Solo mira la configuracion de este repo: la global puede ser de otra persona.
usuario="$(git config --local user.name || true)"
if [ -z "$usuario" ]; then
  git config --local user.name "$nombre"
  echo "[ok] git user.name = $nombre (solo en este repo)"
else
  echo "[ok] git user.name = $usuario"
fi

# 5. Grafo del codigo (opcional)
if [ -f "$raiz/.agents/mcp_config.json" ]; then
  echo "[ok] .agents/mcp_config.json configurado"
else
  echo "[--] Sin grafo del codigo. Es opcional: ver onboarding/herramientas.md"
fi

echo
echo "Listo. Abre esta carpeta en Google Antigravity y escribe: soy nuevo"
echo
