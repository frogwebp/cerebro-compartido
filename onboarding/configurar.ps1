# Configura esta maquina para trabajar con el cerebro compartido.
# Uso: ./onboarding/configurar.ps1 [-Nombre "Sofia"] [-Rol "Backend"]
# Solo crea archivos locales (personal/). No toca cerebro/ ni hace commits.

param(
    [string]$Nombre,
    [string]$Rol
)

$ErrorActionPreference = "Stop"
$raiz = Split-Path -Parent $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)

Write-Host ""
Write-Host "Cerebro compartido: configuracion local" -ForegroundColor Cyan
Write-Host ""

# 1. git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Falta git. Instalalo desde https://git-scm.com y vuelve a correr este script." -ForegroundColor Red
    exit 1
}
Write-Host "[ok] git instalado"

# 2. Datos de la persona
if (-not $Nombre) { $Nombre = Read-Host "Tu nombre" }
if (-not $Rol) { $Rol = Read-Host "Tu rol en el equipo" }
if (-not $Nombre) {
    Write-Host "El nombre es obligatorio." -ForegroundColor Red
    exit 1
}

# 3. Memoria personal
$carpetaPersonal = Join-Path $raiz "personal"
$notas = Join-Path $carpetaPersonal "notas.md"
if (Test-Path $notas) {
    Write-Host "[ok] personal/notas.md ya existe, no lo toco"
} else {
    New-Item -ItemType Directory -Force $carpetaPersonal | Out-Null
    $plantilla = [IO.File]::ReadAllText((Join-Path $raiz "personal.ejemplo\notas.md"), $utf8)
    $contenido = $plantilla.Replace("{{NOMBRE}}", $Nombre).Replace("{{ROL}}", $Rol)
    [IO.File]::WriteAllText($notas, $contenido, $utf8)
    Write-Host "[ok] creado personal/notas.md (solo en esta maquina)"
}

# 4. Identidad en git para este repo
Push-Location $raiz
try {
    # Solo mira la configuracion de este repo: la global puede ser de otra persona
    # (por ejemplo, en el portatil de la demo).
    $usuario = git config --local user.name
    if (-not $usuario) {
        git config --local user.name $Nombre
        Write-Host "[ok] git user.name = $Nombre (solo en este repo)"
    } else {
        Write-Host "[ok] git user.name = $usuario"
    }
} finally {
    Pop-Location
}

# 5. Grafo del codigo (opcional)
$mcpLocal = Join-Path $raiz ".agents\mcp_config.json"
if (Test-Path $mcpLocal) {
    Write-Host "[ok] .agents/mcp_config.json configurado"
} else {
    Write-Host "[--] Sin grafo del codigo. Es opcional: ver onboarding/herramientas.md"
}

Write-Host ""
Write-Host "Listo. Abre esta carpeta en Google Antigravity y escribe: soy nuevo" -ForegroundColor Green
Write-Host ""
