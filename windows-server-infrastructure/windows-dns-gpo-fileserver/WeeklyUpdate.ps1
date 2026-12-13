$LogDir = "C:\ProgramData\AdminLogs"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
icacls $LogDir /grant "Users:(OI)(CI)M" | Out-Null
$Log = Join-Path $LogDir ("Update_{0}.log" -f (Get-Date -Format
"yyyy-MM-dd_HH-mm"))
function Write-Log($m) { "{0} {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $m | Add-Content $Log }
Write-Log "Uuenduste kontroll algas ($env:COMPUTERNAME)"
try {
$session = New-Object -ComObject Microsoft.Update.Session
$searcher = $session.CreateUpdateSearcher()
$result = $searcher.Search("IsInstalled=0 and Type='Software'")
Write-Log "Leitud uuendusi: (result.Updates.Count)"
if ($result.Updates.Count -eq 0) { Write-Log "TULEMUS: EDUKAS (uuendusi pole)"; exit 0 }
$toInstall = New-Object -ComObject Microsoft.Update.UpdateColl
foreach ($u in $result.Updates) { ��. ��������������������(); [��������]toInstall.Add($u); Write-Log "Valitud: (u.Title)" }
$dl = $session.CreateUpdateDownloader(); $dl.Updates = ������������������; [��������] dl.Download()
$in = $session.CreateUpdateInstaller(); $in.Updates = $toInstall
$r = $in.Install()
Write-Log "Paigaldus ResultCode=(r.ResultCode) RebootRequired=( r.RebootRequired)"
if ($r.ResultCode -eq 2) { Write-Log "TULEMUS: EDUKAS" } else { Write-Log "TULEMUS: EBAÕNNESTUS (kood (r.ResultCode))"; exit 1 }
} catch {
Write-Log "TULEMUS: EBAÕNNESTUS - (_.Exception.Message)"; exit 1 }
