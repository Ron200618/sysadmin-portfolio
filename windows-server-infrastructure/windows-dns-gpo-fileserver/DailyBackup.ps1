$LogDir = "C:\ProgramData\AdminLogs"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
icacls $LogDir /grant "Users:(OI)(CI)M" | Out-Null
$Log = Join-Path $LogDir ("Backup_{0}.log" -f (Get-Date -Format "yyyy-MM-dd"))
function Write-Log($m) { "{0} {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $m | Add-Content $Log }
$Share = "\\server.lubek.techno\Backups"
$Dest = Join-Path ��ℎ������"env:COMPUTERNAME\$env:USERNAME" $Source = [Environment]::GetFolderPath("MyDocuments")
$Stamp = Get-Date -Format "yyyy-MM-dd"
$Target = Join-Path $Dest $Stamp
Write-Log "Varundus algas: $Source -> $Target"
try {
if (-not (Test-Path $Share)) { throw "Võrgukaust $Share pole kättesaadav" }  New-Item -Path $Target -ItemType Directory -Force | Out-Null
robocopy $Source $Target /E /R:2 /W:5 /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw "Robocopy viga, kood $LASTEXITCODE" }  Write-Log "Robocopy kood $LASTEXITCODE (0-7 = OK)"
Get-ChildItem $Dest -Directory | Sort-Object Name -Descending | Select-Object -Skip 2 | ForEach-Object {
Remove-Item $_.FullName -Recurse -Force
Write-Log "Kustutatud vana koopia: (_.Name)"
}
Write-Log "TULEMUS: EDUKAS"
} catch {
Write-Log "TULEMUS: EBAÕNNESTUS - (_.Exception.Message)"; exit 1 }
