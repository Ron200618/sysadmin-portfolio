$ErrorActionPreference = 'Stop'
$LogDir = 'C:\ProgramData\TaskLogs'
$LogFile = Join-Path $LogDir 'update.log'
if (-not (Test-Path $LogDir)) {
New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }
function Write-Log {
param(
[string]$Result,
[string]$Info,
[string]$ErrorText
)
$lines = @(
(Get-Date -Format 'dd.MM.yyyy HH:mm'),
"Computer: $env:COMPUTERNAME",
'Task: Windows Update',
"Result: $Result"
)
if ($Info) { $lines += "Info: $Info" }
if ($ErrorText) { $lines += "Error: $ErrorText" }
$lines += ''
Add-Content -Path $LogFile -Value $lines -Encoding UTF8
}
try {
# Make sure the services needed by Windows Update can run
foreach ($name in 'bits', 'wuauserv') {
$svc = Get-Service -Name $name
if ($svc.StartType -eq 'Disabled') {
Set-Service -Name $name -StartupType Manual
}
if ($svc.Status -ne 'Running') {
Start-Service -Name $name
}
}
$session = New-Object -ComObject Microsoft.Update.Session
$searcher = $session.CreateUpdateSearcher()
# 1. Check for updates
$found = $searcher.Search("IsInstalled=0 and Type='Software' and IsHidden=0")
if ($found.Updates.Count -eq 0) {
Write-Log -Result 'SUCCESS' -Info 'No updates available'
exit 0
}
# 2. Select updates that need no user input
$toInstall = New-Object -ComObject Microsoft.Update.UpdateColl foreach ($u in $found.Updates) {
if ($u.InstallationBehavior.CanRequestUserInput) { continue } if (-not $u.EulaAccepted) { $u.AcceptEula() }
[void]$toInstall.Add($u)
}
if ($toInstall.Count -eq 0) {
Write-Log -Result 'SUCCESS' -Info 'No updates suitable for unattended install'
exit 0
}
# 3. Download
$downloader = $session.CreateUpdateDownloader()
$downloader.Updates = $toInstall
$dl = $downloader.Download()
if ($dl.ResultCode -ne 2) {
throw "Download failed (ResultCode $($dl.ResultCode))"
}
# 4. Install
$installer = $session.CreateUpdateInstaller()
$installer.Updates = $toInstall
$res = $installer.Install()
# ResultCode: 2 = succeeded, 3 = succeeded with errors, 4 = failed, 5 = aborted
if ($res.ResultCode -eq 2) {
$msg = "Installed $($toInstall.Count) update(s)"
if ($res.RebootRequired) { $msg += '; reboot required' }
Write-Log -Result 'SUCCESS' -Info $msg
exit 0
}
else {
throw "Install failed (ResultCode $($res.ResultCode), HResult $($res.HResult))"
}
}
catch {
Write-Log -Result 'FAILED' -ErrorText $_.Exception.Message
exit 1
}
