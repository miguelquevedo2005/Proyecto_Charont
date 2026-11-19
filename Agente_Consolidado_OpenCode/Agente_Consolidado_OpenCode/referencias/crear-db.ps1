<# 
  Uso: ./scripts/crear-db.ps1 eval_<proyecto>
  Seguridad: nunca elimina ni reinicia una base existente.
#>

. "$PSScriptRoot/_common.ps1"

if ($args.Count -lt 1) {
    Write-Error "Uso: crear-db.ps1 eval_<proyecto>"
    exit 1
}

$DB = $args[0]
Test-DbName $DB

$exists = Invoke-MySql -Args @("-N", "-B", "-e", "SELECT SCHEMA_NAME FROM information_schema.SCHEMATA WHERE SCHEMA_NAME = '$DB';")
if ($exists.Trim()) {
    $tables = Invoke-MySql -Args @("-N", "-B", "-e", "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = '$DB';")
    $tableCount = [int]$tables.Trim()
    if ($tableCount -gt 0) {
        Write-Error "BLOQUEADO: la base '$DB' ya contiene $tableCount tabla(s). No se modificó. Usa un nombre nuevo para una prueba limpia."
        exit 8
    }
    Write-Host "La base '$DB' ya existe y está vacía; se conserva sin modificaciones."
    exit 0
}

Invoke-MySql -Args @("-e", "CREATE DATABASE `$DB` CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;")
Write-Host "BD local '$DB' creada vacía. Ninguna base existente fue modificada."
exit 0
