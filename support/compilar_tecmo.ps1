$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
[Console]::InputEncoding = $utf8
[Console]::OutputEncoding = $utf8
$OutputEncoding = $utf8
$env:QUARTUS_ROOTDIR = 'D:\Dropbox\dev\Mister\tools\quartus-19.1\quartus'
$env:PATH = "$env:QUARTUS_ROOTDIR\bin64;$env:PATH"
$sourceDirectory = Split-Path -Parent $PSScriptRoot
$artifactDirectory = Split-Path -Parent $sourceDirectory
$buildDirectory = 'D:\Git\Mister\build\Tecmo-hiscore'
try {
    Write-Host 'Preparando fuentes fuera de Dropbox para evitar bloqueos de la base de datos.'
    & robocopy.exe $sourceDirectory $buildDirectory /E /XD .git db incremental_db output_files /XF .git '*.rpt' '*.summary' '*.smsg' '*.jdi' '*.qws' /NFL /NDL /NJH /NJS /NP
    if ($LASTEXITCODE -ge 8) { throw "No se pudieron preparar las fuentes: robocopy $LASTEXITCODE." }
    Set-Location -LiteralPath $buildDirectory
    Write-Host 'Compilando Tecmo con hiscores. Registro: tecmo-compile.log'
    & "$env:QUARTUS_ROOTDIR\bin64\quartus_sh.exe" --flow compile Arcade-Tecmo 2>&1 |
        Tee-Object -FilePath "$artifactDirectory\tecmo-compile.log"
    if ($LASTEXITCODE -ne 0) { throw "Quartus ha terminado con código $LASTEXITCODE." }
    $rbf = Get-ChildItem -Path '.\output_files\*.rbf' | Select-Object -First 1
    if (!$rbf) { throw 'Quartus no ha generado el RBF.' }
    Copy-Item -LiteralPath $rbf.FullName -Destination "$artifactDirectory\Tecmo_Hiscore.rbf" -Force
    Write-Host 'COMPLETADO: Tecmo_Hiscore.rbf generado. Pendiente de prueba física.'
} catch {
    Write-Host "ERROR: $_"
}
Read-Host 'Pulsa Intro para cerrar'
