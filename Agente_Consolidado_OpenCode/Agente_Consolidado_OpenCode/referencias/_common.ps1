<# 
  Utilidades comunes para PowerShell. 
  Aplica la regla 27: solo motor LOCAL y bases eval_*.
  Lee credenciales desde .env sin imprimir la contraseña.
#>

# Determina la raíz del proyecto
$script:ROOT = Split-Path (Split-Path $MyInvocation.MyCommand.Definition -Parent) -Parent

# Carga .env si existe (sin mostrar la contraseña)
if (Test-Path "$script:ROOT/.env") {
    $envContent = Get-Content "$script:ROOT/.env" -Raw
    $envContent -split "`r?`n" | ForEach-Object {
        $line = $_.Trim()
        if ($line -and !$line.StartsWith("#")) {
            $parts = $line.Split("=", 2)
            if ($parts.Count -eq 2) {
                $key = $parts[0].Trim()
                $value = $parts[1].Trim()
                if ($value.StartsWith('"') -and $value.EndsWith('"')) { $value = $value.Substring(1, $value.Length - 2) }
                if ($value.StartsWith("'") -and $value.EndsWith("'")) { $value = $value.Substring(1, $value.Length - 2) }
                [Environment]::SetEnvironmentVariable($key, $value, "Process")
            }
        }
    }
}

# Configuración por defecto (sobrescribibles por .env)
$script:DB_HOST = if ($env:DB_HOST) { $env:DB_HOST } else { "127.0.0.1" }
$script:DB_PORT = if ($env:DB_PORT) { $env:DB_PORT } else { "3306" }
$script:DB_USER = if ($env:DB_USER) { $env:DB_USER } else { "eval_user" }
$script:DB_PASS = if ($env:DB_PASS) { $env:DB_PASS } else { "" }

# Validación de host local (regla 27)
$allowedHosts = @("127.0.0.1", "localhost", "::1")
if ($allowedHosts -notcontains $script:DB_HOST) {
    Write-Error "BLOQUEADO (regla 27): solo se permite motor local. DB_HOST=$script:DB_HOST"
    exit 3
}

# Resuelve mysql.exe / mariadb.exe
$script:MYSQL_BIN = $env:MYSQL_BIN
if (-not $script:MYSQL_BIN) {
    $candidates = @("mysql.exe", "mariadb.exe")
    foreach ($c in $candidates) {
        $path = (Get-Command $c -ErrorAction SilentlyContinue).Source
        if ($path) { $script:MYSQL_BIN = $path; break }
    }
}
if (-not $script:MYSQL_BIN) {
    Write-Error "No se encontro el cliente mysql/mariadb. En XAMPP defnelo en .env (MYSQL_BIN=RUTA_A_MYSQL)."
    exit 4
}

# Función para invocar mysql sin exponer la contraseña
function Invoke-MySql {
    param([string[]]$Args)
    $env:MYSQL_PWD = $script:DB_PASS
    try { & $script:MYSQL_BIN -h $script:DB_HOST -P $script:DB_PORT -u $script:DB_USER @Args }
    finally { [Environment]::SetEnvironmentVariable("MYSQL_PWD", "", "Process") }
}

# Valida nombre de BD: ^eval_[a-z0-9_]+$
function Test-DbName {
    param([string]$Name)
    if ($Name -notmatch '^eval_[a-z0-9_]+$') {
        Write-Error "BLOQUEADO: el nombre de BD debe cumplir ^eval_[a-z0-9_]+$ (recibido: '$Name')"
        exit 5
    }
    return $true
}

# Genera sufijo único para tablas diagnósticas
function New-Suffix {
    $timestamp = Get-Date -Format "yyyyMMddHHmmss"
    $pid = $PID
    return "${timestamp}_${pid}"
}

# SHA256 de un archivo (para evidencias)
function Get-FileHash256 {
    param([string]$Path)
    return (Get-FileHash -Path $Path -Algorithm SHA256).Hash.ToLower()
}