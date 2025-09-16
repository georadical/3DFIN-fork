# Bootstrap de entorno de desarrollo para 3DFin (Windows)
# Uso: Ejecutar en PowerShell (mejor como Admin si usas winget)
#   Set-ExecutionPolicy -Scope Process Bypass -Force
#   .\setup-3dfin.ps1

param(
    [string]$Python = "py",
    [string]$PythonVersion = "3.12",
    [string]$VenvPath = ".venv",
    [switch]$InstallTools = $false
)

function Write-Info($msg) { Write-Host "[INFO] $msg" -ForegroundColor Cyan }
function Write-Warn($msg) { Write-Host "[WARN] $msg" -ForegroundColor Yellow }
function Write-Ok($msg)   { Write-Host "[ OK ] $msg" -ForegroundColor Green }
function Exec-OrThrow([string]$cmd) {
    Write-Info $cmd
    $LASTEXITCODE = 0
    cmd.exe /c $cmd
    if ($LASTEXITCODE -ne 0) { throw "Fallo ejecutando: $cmd" }
}

Write-Info "Directorio actual: $(Get-Location)"

# 1) (Opcional) Instalar herramientas del sistema
if ($InstallTools) {
    Write-Info "Instalando herramientas del sistema con winget (Git, Python, VS Build Tools, CMake, Ninja)"
    winget install --id Git.Git -e --silent
    winget install --id Python.Python.$PythonVersion -e --silent
    winget install --id Microsoft.VisualStudio.2022.BuildTools -e --override "--add Microsoft.VisualStudio.Workload.VCTools --includeRecommended --passive --norestart"
    winget install --id Kitware.CMake -e --silent
    winget install --id Ninja-build.Ninja -e --silent
}

# 2) Crear y activar venv
if (-not (Test-Path $VenvPath)) {
    Write-Info "Creando entorno virtual en $VenvPath"
    Exec-OrThrow "$Python -$PythonVersion -m venv $VenvPath"
} else {
    Write-Warn "Venv ya existe en $VenvPath"
}
& "$VenvPath\Scripts\Activate.ps1"
Write-Ok "Venv activado: $VenvPath"

# 3) Actualizar pip y preparar build C++
Exec-OrThrow "python -m pip install --upgrade pip setuptools wheel"

# Acelerar CMake con Ninja (recomendado)
if (-not (Get-Command ninja -ErrorAction SilentlyContinue)) {
    Write-Warn "Ninja no encontrado en PATH. Se recomienda instalarlo (winget install Ninja-build.Ninja)."
}
$env:CMAKE_GENERATOR = "Ninja"
Write-Info "CMAKE_GENERATOR=$env:CMAKE_GENERATOR"

# 4) Instalar dependencias C++ locales primero (editable)
if (Test-Path ".\point_geometric_features-main\point_geometric_features-main\pyproject.toml") {
    Write-Info "Instalando pgeof (point_geometric_features) en editable"
    Set-Location ".\point_geometric_features-main\point_geometric_features-main"
    Exec-OrThrow "python -m pip install -e ."
    Set-Location "..\.."
    Write-Ok "pgeof instalado"
} else { Write-Warn "No se encontró point_geometric_features-main/point_geometric_features-main" }

if (Test-Path ".\CSF-3DFin-master\pyproject.toml") {
    Write-Info "Instalando CSF_3DFin en editable"
    Set-Location ".\CSF-3DFin-master"
    Exec-OrThrow "python -m pip install -e ."
    Set-Location ".."
    Write-Ok "CSF_3DFin instalado"
} else { Write-Warn "No se encontró CSF-3DFin-master" }

# 5) Instalar núcleo y app (editable)
if (Test-Path ".\dendromatics-main\pyproject.toml") {
    Write-Info "Instalando dendromatics en editable"
    Set-Location ".\dendromatics-main"
    Exec-OrThrow "python -m pip install -e ."
    Set-Location ".."
    Write-Ok "dendromatics instalado"
} else { Write-Warn "No se encontró dendromatics-main" }

if (Test-Path ".\3DFin-main\pyproject.toml") {
    Write-Info "Instalando 3DFin en editable"
    Set-Location ".\3DFin-main"
    Exec-OrThrow "python -m pip install -e ."
    Set-Location ".."
    Write-Ok "3DFin instalado"
} else { Write-Warn "No se encontró 3DFin-main" }

# 6) Verificación rápida
Write-Info "Verificando imports y CLI"
$mods = @('pgeof','CSF','dendromatics','three_d_fin')
foreach ($m in $mods) {
    Write-Info "Probar import de $m"
    & python -c "import importlib,sys; importlib.import_module('$m'); print('[ OK ] import $m')" 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Warn "[FAIL] import $m"
    }
}

Write-Info "Prueba de ayuda CLI (3DFin y python -m three_d_fin)"
& 3DFin --help 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Warn "'3DFin --help' falló; intentando 'python -m three_d_fin --help'"
    & python -m three_d_fin --help 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Warn "No se pudo ejecutar ayuda de la CLI. Verifica instalación."
    }
}

Write-Ok "Bootstrap finalizado"
