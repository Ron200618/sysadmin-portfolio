$ErrorActionPreference = 'Stop'
$LogDir = 'C:\ProgramData\TaskLogs'
$LogFile = Join-Path $LogDir 'backup.log'
$Computer = $env:COMPUTERNAME
$User = if ($env:USERNAME) { $env:USERNAME } else { [Environment]::UserName } $ShareRoot = '\\server.ronlub2014.techno\backup'
if (-not (Test-Path $LogDir)) {
New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }
function Write-Log {
param([string]$Result, [string]$ErrorText)
$lines = @(
(Get-Date -Format 'dd.MM.yyyy HH:mm'),
"Computer: $Computer",
"User: $User",
'Task: Backup',
"Result: $Result"
)
if ($ErrorText) { $lines += "Error: $ErrorText" }
$lines += ''
Add-Content -Path $LogFile -Value $lines -Encoding UTF8
}
$tempDir = Join-Path $env:TEMP 'BackupTemp'
try {
# 1. Check that the share is reachable
if (-not (Test-Path $ShareRoot)) {
throw 'Network share is unavailable'
}
# 2. Per-user folder
$userDir = Join-Path $ShareRoot $User
if (-not (Test-Path $userDir)) {
New-Item -ItemType Directory -Path $userDir -Force | Out-Null }
# 3. Delete the old backup BEFORE creating the new one
Get-ChildItem -Path $userDir -Force |
Remove-Item -Recurse -Force -ErrorAction Stop
# 4. Collect files into a temp folder
if (Test-Path $tempDir) { Remove-Item $tempDir -Recurse -Force } New-Item -ItemType Directory -Path $tempDir -Force | Out-Null foreach ($f in 'Documents', 'Desktop', 'Pictures') {
$src = Join-Path $env:USERPROFILE $f
if (Test-Path $src) {
$dst = Join-Path $tempDir $f
# /XJ skips junctions, /R:0 /W:0 no retries, /E includes subfolders robocopy $src $dst /E /XJ /R:0 /W:0 /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) {
throw "Copy failed for $f (robocopy exit code $LASTEXITCODE)" }
}
}
# 5. Zip to the share
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = Join-Path $userDir "Backup-$User.zip"
[System.IO.Compression.ZipFile]::CreateFromDirectory($tempDir, $zip) Write-Log -Result 'SUCCESS'
exit 0
}
catch {
Write-Log -Result 'FAILED' -ErrorText $_.Exception.Message
exit 1
}
finally {
if (Test-Path $tempDir) { Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue }
}
