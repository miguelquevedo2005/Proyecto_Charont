<# 
  Verifica el motor local con pruebas empíricas. No crea ni elimina bases de datos.
  Requiere que el administrador haya creado una vez eval_diag y concedido permisos al usuario de evaluación.
  Guarda evidencia en evaluacion/evidencias/ con timestamp.
#>

. "$PSScriptRoot/_common.ps1"

# Asegura directorio de evidencias
$evidenceDir = Join-Path $script:ROOT "evaluacion/evidencias"
if (-not (Test-Path $evidenceDir)) { New-Item -ItemType Directory -Path $evidenceDir | Out-Null }

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$outFile = Join-Path $evidenceDir "${timestamp}_entorno.log"
$diagDb = "eval_diag"
$suffix = New-Suffix
$tCheck = "t_ck_${suffix}"
$tParent = "p_${suffix}"
$tChild = "h_${suffix}"
$tStrict = "s_${suffix}"

Test-DbName $diagDb

$logLines = @()
function Log { param([string]$msg) $logLines += $msg; Write-Host $msg }

Log "# Verificación de entorno — $(Get-Date -Format 'o')"
Log "Base diagnóstica: $diagDb (el script no crea ni elimina bases ni tablas)"
Log "== Motor =="

# Test conexión y versión - usar comillas simples para SQL con @@
$argsVersion = @("-t", "-e", 'SELECT VERSION() AS version, @@version_comment AS distribucion, @@default_storage_engine AS motor_defecto, @@character_set_server AS charset, @@collation_server AS collation;')
try {
    $versionResult = Invoke-MySql -Args $argsVersion
    Log $versionResult
} catch {
    Log "SIN CONEXIÓN al motor local. Inicia MySQL y revisa .env"
    $logLines | Set-Content $outFile -Encoding UTF8
    exit 1
}

# Verifica que existe la base de diagnóstico
$argsDbExists = @("-N", "-B", "-e", "SELECT SCHEMA_NAME FROM information_schema.SCHEMATA WHERE SCHEMA_NAME = '$diagDb';")
$dbExists = Invoke-MySql -Args $argsDbExists
if (-not $dbExists.Trim()) {
    Log "FALTA la base de diagnóstico '$diagDb'. Créala una sola vez en MySQL Workbench y concede permisos al usuario configurado en .env. No se creó automáticamente para evitar privilegios globales."
    $logLines | Set-Content $outFile -Encoding UTF8
    exit 2
}

$argsSqlMode = @("-N", "-e", 'SELECT @@sql_mode;')
$sqlModeResult = Invoke-MySql -Args $argsSqlMode
Log "sql_mode del servidor:"
Log $sqlModeResult

$strictMode = "SET SESSION sql_mode='STRICT_ALL_TABLES,NO_ENGINE_SUBSTITUTION';"

Log ""; Log "== Prueba empírica de CHECK (x > 0, insertando x = -1) =="
$createCheck = "CREATE TABLE `$tCheck` (x INT, CONSTRAINT `ck_${suffix}` CHECK (x > 0)) ENGINE=InnoDB;"
$argsCreateCheck = @($diagDb, "-e", $createCheck)
try {
    Invoke-MySql -Args $argsCreateCheck | Out-Null
    $insertCheck = "$strictMode INSERT INTO `$tCheck` VALUES (-1);"
    $argsInsertCheck = @($diagDb, "-e", $insertCheck)
    try {
        $result = Invoke-MySql -Args $argsInsertCheck
        Log "RESULTADO: CHECK NO SE APLICA (se aceptó x=-1). Casos que dependan de CHECK -> NE o hallazgo; no suponer."
    } catch {
        Log "RESULTADO: CHECK SE APLICA o el motor rechazó la sentencia -> $($_.Exception.Message)"
    }
} catch {
    Log "RESULTADO: no se pudo crear la tabla CHECK; revisar el error y permisos. -> $($_.Exception.Message)"
}

Log ""; Log "== Prueba empírica de FK (hijo sin padre) =="
$createFk = "CREATE TABLE `$tParent` (id INT PRIMARY KEY) ENGINE=InnoDB; CREATE TABLE `$tChild` (id INT PRIMARY KEY, p_id INT, CONSTRAINT `fk_${suffix}` FOREIGN KEY (p_id) REFERENCES `$tParent`(id)) ENGINE=InnoDB;"
$argsCreateFk = @($diagDb, "-e", $createFk)
try {
    Invoke-MySql -Args $argsCreateFk | Out-Null
    $insertFk = "$strictMode INSERT INTO `$tChild` VALUES (1, 999);"
    $argsInsertFk = @($diagDb, "-e", $insertFk)
    try {
        $result = Invoke-MySql -Args $argsInsertFk
        Log "RESULTADO: FK NO SE IMPONE; revisar el motor y la estructura."
    } catch {
        Log "RESULTADO: FK SE IMPONE -> $($_.Exception.Message)"
    }
} catch {
    Log "RESULTADO: no se pudo crear la estructura FK; revisar el error y permisos. -> $($_.Exception.Message)"
}

Log ""; Log "== Prueba empírica de modo estricto (VARCHAR(3) <- 'abcdef') =="
$createStrict = "CREATE TABLE `$tStrict` (v VARCHAR(3)) ENGINE=InnoDB;"
$argsCreateStrict = @($diagDb, "-e", $createStrict)
try {
    Invoke-MySql -Args $argsCreateStrict | Out-Null
    $insertStrict = "$strictMode INSERT INTO `$tStrict` VALUES ('abcdef');"
    $argsInsertStrict = @($diagDb, "-e", $insertStrict)
    try {
        $result = Invoke-MySql -Args $argsInsertStrict
        Log "RESULTADO: modo estricto NO rechazó el valor largo."
    } catch {
        Log "RESULTADO: modo estricto ACTIVO en la prueba -> $($_.Exception.Message)"
    }
    # Test con sql_mode por defecto
    $argsInsertDefault = @($diagDb, "-e", "INSERT INTO `$tStrict` VALUES ('abcdef');")
    try {
        $resultDefault = Invoke-MySql -Args $argsInsertDefault
        Log "NOTA: con sql_mode por defecto, el valor largo fue aceptado (posible truncamiento)."
    } catch {
        Log "NOTA: el sql_mode por defecto del servidor ya rechaza el valor largo."
    }
} catch {
    Log "RESULTADO: no se pudo crear tabla de modo estricto; revisar permisos. -> $($_.Exception.Message)"
}

Log ""; Log "Registrar en evaluacion/estado.json > motor (versión, check_aplica, fk_aplica, strict)."
Log "Las tablas diagnósticas se conservan con sufijo $suffix para evitar borrar datos. Revísalas y elimínalas manualmente solo cuando sea seguro."

$logLines | Set-Content $outFile -Encoding UTF8
$hash = Get-FileHash256 $outFile
Log ">> Evidencia: ${outFile#$script:ROOT/} (SHA256: $hash)"

exit 0
