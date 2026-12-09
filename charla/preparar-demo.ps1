# Prepara el escenario de la demo en vivo: un remoto local y dos integrantes (Ana y Luis).
# Uso: ./charla/preparar-demo.ps1 [-Destino "C:\demo-cerebro"]
# Crea:
#   <Destino>\remoto.git     repo "servidor" (bare) que comparten todos
#   <Destino>\ana            clon de Ana, con su memoria personal
#   <Destino>\luis           clon de Luis, con su memoria personal
#   <Destino>\sin-cerebro    solo el codigo de la app, para mostrar un agente sin memoria
# Sofia (la integrante nueva) se clona en vivo durante la charla.

param(
    [string]$Destino = "C:\demo-cerebro"
)

$ErrorActionPreference = "Stop"
$raiz = Split-Path -Parent $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Invoke-Git {
    git @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') fallo" }
}

if (Test-Path $Destino) {
    Write-Host "$Destino ya existe. Borralo o usa otro -Destino." -ForegroundColor Red
    exit 1
}
New-Item -ItemType Directory $Destino | Out-Null

# 1. Remoto compartido
$remoto = Join-Path $Destino "remoto.git"
Invoke-Git init --bare --initial-branch=main --quiet $remoto

# 2. Estado inicial: copia limpia del repo (sin .git, sin personal/, sin la carpeta charla/)
$inicial = Join-Path $Destino "_inicial"
New-Item -ItemType Directory $inicial | Out-Null
Get-ChildItem -Force $raiz | Where-Object { $_.Name -notin @(".git", "personal", "charla") } |
    ForEach-Object { Copy-Item -Recurse -Force $_.FullName $inicial }

Push-Location $inicial
try {
    Invoke-Git init --initial-branch=main --quiet
    Invoke-Git config user.name "Luis"
    Invoke-Git config user.email "luis@demo.local"
    Invoke-Git add -A
    Invoke-Git commit --quiet -m "estado inicial del equipo"
    Invoke-Git tag acto-0
    Invoke-Git remote add origin $remoto
    Invoke-Git push --quiet -u origin main --tags
} finally {
    Pop-Location
}
Remove-Item -Recurse -Force $inicial

# 3. Integrantes
$integrantes = @(
    @{ Carpeta = "ana";  Nombre = "Ana";  Rol = "Frontend";      Correo = "ana@demo.local" },
    @{ Carpeta = "luis"; Nombre = "Luis"; Rol = "Lider tecnico"; Correo = "luis@demo.local" }
)
$plantilla = [IO.File]::ReadAllText((Join-Path $raiz "personal.ejemplo\notas.md"), $utf8)

foreach ($p in $integrantes) {
    $ruta = Join-Path $Destino $p.Carpeta
    Invoke-Git clone --quiet $remoto $ruta
    Push-Location $ruta
    try {
        Invoke-Git config user.name $p.Nombre
        Invoke-Git config user.email $p.Correo
    } finally {
        Pop-Location
    }
    New-Item -ItemType Directory (Join-Path $ruta "personal") | Out-Null
    $notas = $plantilla.Replace("{{NOMBRE}}", $p.Nombre).Replace("{{ROL}}", $p.Rol)
    [IO.File]::WriteAllText((Join-Path $ruta "personal\notas.md"), $notas, $utf8)
    Write-Host "[ok] $($p.Nombre) en $ruta"
}

# 4. Carpeta sin cerebro (solo la app)
$sinCerebro = Join-Path $Destino "sin-cerebro"
New-Item -ItemType Directory $sinCerebro | Out-Null
Copy-Item -Recurse (Join-Path $raiz "app") $sinCerebro
Write-Host "[ok] sin-cerebro en $sinCerebro"

Write-Host ""
Write-Host "Escenario listo en $Destino" -ForegroundColor Green
Write-Host "Para clonar a Sofia en vivo:  git clone $remoto $(Join-Path $Destino 'sofia')"
Write-Host ""
