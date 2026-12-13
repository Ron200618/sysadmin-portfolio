# Windows Serveri DNS, GPO ja failiserveri automatiseerimine

## SISSEJUHATUS

Töö eesmärk on ehitada virtuaalkeskkonnas toimiv domeenipõhine lahendus ning tõendada selle toimimist testidega. Eesmärgi saavutamiseks seati järgmised ülesanded: paigaldada Windows Server Core domeenikontrolleriks ja seadistada domeen lubek.techno; liita Windows 11 klient domeeniga ja kontrollida ühendust; luua varukoopiate ketas ja SMB-jagamine; lisada domeenikasutajad user1 ja user2; luua GPO ja skriptid nädalaseks uuendamiseks ning päevaseks varundamiseks; tagada mõlema skripti tegevuse logimine; testida varundust, uuendusi, logimist ning võrgukausta kadumise mõju.

### 1. TEOREETILINE OSA

#### 1.1. Active Directory ja DNS

Active Directory Domain Services (AD DS) on kataloogiteenus, mis salvestab teavet võrgu objektide (kasutajad, arvutid, rühmad) kohta ning pakub autentimist ja volitamist (Microsoft, s.a.-a). Server, mis sisaldab AD DS-i kataloogi koopiat, on domeenikontroller (domain controller). Domeen on haldusüksus, mille objekte hallatakse ühtsete reeglitega.

Active Directory toimimine sõltub DNS-ist (Domain Name System): klient leiab domeenikontrolleri DNS-i teenusekirjete kaudu, mistõttu peab domeeni liikme arvuti kasutama DNS-serverina domeenikontrollerit. Uue domeeni loomiseks kasutatakse PowerShelli käsku Install-ADDSForest, mis loob uue metsa (forest), paigaldab soovi korral DNS-teenuse ja nõuab kataloogiteenuste taastamisrežiimi (Directory Services Restore Mode, DSRM) parooli (Microsoft, s.a.-d).

#### 1.2. Rühmapoliitika ja käivitusskriptid

Rühmapoliitika objekt (GPO) on seadistuste kogum, mis seotakse (link) saidi, domeeni või organisatsiooniüksusega ning rakendub selle all olevatele kasutajatele ja arvutitele (Microsoft, s.a.-b). GPO koosneb kahest osast: kataloogis hoitavast objektist ja SYSVOL-i jagatud kaustas asuvast failide kogumist. SYSVOL on domeenikontrolleri jagatud kaust, kust kliendid loevad poliitikafaile ja skripte aadressilt \\domeen\SYSVOL.

Arvuti seadistuste (Computer Configuration) alla paigutatud käivitusskript (startup script) käivitatakse arvuti käivitumisel enne kasutaja sisselogimist SYSTEM-konto õigustega. Skripti viited hoitakse GPO kaustas failis psscripts.ini. Poliitikad värskendatakse klientides käivitumisel ja seejärel perioodiliselt; käsitsi saab värskendamist esile kutsuda käsuga gpupdate /force ning rakendunud poliitikaid kontrollida käsuga gpresult. Kuna Windows Server Core ei sisalda graafilist rühmapoliitika haldusliidest, kasutati töös PowerShelli moodulit GroupPolicy.

#### 1.3. SMB-failijagamine ja NTFS-õigused

Server Message Block (SMB) on protokoll, mille kaudu Windowsi võrgus jagatakse kaustu. Jagamise loomiseks kasutatakse käsku New-SmbShare (Microsoft, s.a.-e). Juurdepääsu määravad kaks õiguste taset: jagamise õigused ja failisüsteemi (NTFS)

õigused. Kasutaja tegelik juurdepääs on nende kahe tasandi piiravam kombinatsioon. NTFS-õigusi vaadatakse ja muudetakse käsuga icacls (Microsoft, s.a.-c). Õiguste määramisel kasutatakse domeeni turvarühma Domain Users, mis sisaldab kõiki domeeni kasutajaid.

#### 1.4. Windows Task Scheduler

Task Scheduler käivitab ülesandeid ajastatult või sündmuse alusel. Ülesanne koosneb päästikust (trigger), toimingust (action), peamisest kasutajast (principal) ja seadetest. PowerShellis registreeritakse ülesanne käsuga Register-ScheduledTask (Microsoft, s.a.-f). Kui ülesanne töötab SYSTEM-konto all, ei sõltu see kasutaja sisselogimisest ning sobib süsteemitasandi tegevusteks, näiteks uuendamiseks. Kui peamiseks kasutajaks on määratud grupp Users, töötab ülesanne parajasti sisse logitud kasutaja õigustega, mis sobib kasutaja enda failide varundamiseks.

#### 1.5. Robocopy ja Windows Update Agent

```
Robocopy on Windowsi käsurea tööriist failide ja kaustade kopeerimiseks (Microsoft, s.a.-g). Töös kasutatud lülitid on /E (alamkaustad, ka tühjad), /XJ (liitkohtade ehk junction point'ide väljajätmine), /R ja /W (korduskatsete arv ja ooteaeg) ning /NP (edenemisnäidu keelamine). Robocopy väljumiskood on bitimask: koodid 0–7 tähendavad, et ükski fail ei ebaõnnestunud, ning kood 8 või suurem tähendab, et vähemalt üks fail või kaust jäi kopeerimata.
```

Windows Update Agent (WUA) API pakub COM-objekte uuenduste otsimiseks, allalaadimiseks ja paigaldamiseks, näiteks Microsoft.Update.Session ja sellest tuletatud otsija ning paigaldaja (Microsoft, s.a.-h). Paigalduse tulemuskood 2 tähendab edukat paigaldust ning omadus RebootRequired näitab, kas uuenduse lõpetamiseks on vaja arvuti taaskäivitada.

### 2. PRAKTILINE OSA

#### 2.1. Keskkond ja lähteandmed

Lahenduse masinad ja võrgud on esitatud tabelis 1. Server on ühendatud kahe võrguga: sisevõrk (Internal Network) on mõeldud domeeni liiklusele ja NAT-võrk internetiühenduseks. Serveri DNS-edasisuunaja (forwarder) on 10.0.2.3.

Tabel 1. Virtuaalmasinad ja võrgud

| Masin | Operatsioonisüsteem | Sisevõrk | NAT-võrk |
| --- | --- | --- | --- |
| SERVER | Windows Server Core | 192.168.10.1 | 10.0.2.15 |
| RON | Windows 11 Pro | 192.168.10.10 | 10.0.2.15 |

Domeeni nimi on lubek.techno ja NetBIOS-nimi LUBEK. Domeeni administraator on LUBEK\Administrator ning testkasutajad on user1 ja user2 (testparoolidega). Ekraanipiltidel kuvatud prompt näitab masinat: PS C:\Users\Administrator> on server ja PS C:\WINDOWS\system32> klient. Serveri haldamiseks kasutati SSH-ühendust aadressile 127.0.0.1 pordis 2222.

#### 2.2. Domeenikontrolleri paigaldus

Serveri nimi kontrolliti käsuga hostname (Joonis 1). Enne domeeni loomist seati serveri enda DNS-kliendi aadressiks 127.0.0.1 (Joonis 2), sest server hakkab ise DNS-serveri rolli täitma.

![Ekraanipilt](images/img_01.png)

Joonis 1. Serveri nime kontroll käsuga hostname

![Ekraanipilt](images/img_02.png)Joonis 2. Serveri DNS-kliendi seadistus

Domeen loodi käsuga Install-ADDSForest -DomainName "lubek.techno" -DomainNetbiosName "LUBEK" -InstallDns, mille käigus küsiti DSRM parooli

```
(Joonis 3). Parool sisestati turvalise sõnena ning see ei kuvata dokumendis. Pärast paigaldust server taaskäivitus domeenikontrollerina.
```

![Ekraanipilt](images/img_03.png)Joonis 3. Domeeni loomine käsuga Install-ADDSForest

Taaskäivitusjärgselt kontrolliti domeeni ja teenuseid (Joonis 4). Domeeni DNS-juur on lubek.techno, NetBIOS-nimi LUBEK ja domeeni funktsionaalsustase Windows2025Domain. Teenused NTDS (Active Directory), DNS ja Netlogon töötavad.

![Ekraanipilt](images/img_04.png)Joonis 4. Domeeni ja teenuste kontroll serveris

#### 2.3. Kliendi liitmine domeeniga ja ühenduse kontroll

Kliendi (RON) sisevõrgu kaardi aadress on 192.168.10.10 ning mõlema võrgukaardi DNS-serveriks on seatud domeenikontroller 192.168.10.1 (Joonis 5). Ühenduse kontroll serveri IP-aadressiga õnnestus.

![Ekraanipilt](images/img_05.png)Joonis 5. Kliendi IP- ja DNS-seadistus ning ühenduse kontroll IP-aadressiga

Domeeni nimi lahenes DNS-i kaudu (Joonis 6). Klient liideti domeeniga graafilise liidese kaudu ning liitumist kinnitas teade „Welcome to the lubek.techno domain“ (Joonis 7).

![Ekraanipilt](images/img_06.png)Joonis 6. Domeeni- ja serverinime lahendamine kliendis

![Ekraanipilt](images/img_07.png)

Joonis 7. Domeeniga liitumise kinnitus

Pärast taaskäivitust kontrolliti kliendi domeeni kuuluvust, ühendust ja nimelahendust ülesandes nõutud käskudega Test-Connection server.lubek.techno ja Resolve-DnsName server.lubek.techno (Joonis 8). Server vastas aadressilt 192.168.10.1

DNS tagastas serveri kohta kaks A-kirjet (192.168.10.1 ja 10.0.2.15) ning ühe AAAA-kirje, sest serveril on kaks võrgukaarti ja mõlemad registreerisid oma aadressi.

![Ekraanipilt](images/img_08.png)Joonis 8. Kliendi domeeni kuuluvuse ja ühenduse kontroll

#### 2.4. Varukoopiate ketas ja jagamine

Serverile lisati varukoopiate hoidmiseks eraldi ketas (Disk 1), mille partitsioonile anti sõidukitäht E ja nimi Backups (Joonis 9). Ülesande nõue oli 100 GB, kuid loodud ketta maht on 13,29 GB (partitsioon 13,27 GB). Kõrvalekalle tehti testkeskkonna piiratud ressursside tõttu ning testitavate andmete maht on väike.

![Ekraanipilt](images/img_09.png)Joonis 9. Serveri võrguaadressid, kettad ja partitsioon E

Kausta E:\Backups jagati SMB-jagamisena nimega Backups ning jagamise õigus Full anti rühmale LUBEK\Domain Users (Joonis 10). NTFS-tasandil anti samale rühmale Modify õigus pärimisega alamkaustadele ja failidele (Joonis 11).

![Ekraanipilt](images/img_10.png)Joonis 10. Kettapartitsioon ja jagamise õigused

![Ekraanipilt](images/img_11.png)Joonis 11. Jagamine Backups ja NTFS-õigused kaustal E:\Backups

#### 2.5. Domeenikasutajad

Domeeni lisati kasutajad user1 ja user2, mõlemad olekus Enabled (Joonis 12). Mõlema kasutajaga logiti kliendis edukalt sisse (Joonis 13 ja Joonis 14). Kasutajaga user1 kontrolliti ka ligipääsu jagatud kaustale: käsk Test-Path \\server.lubek.techno\Backups andis tulemuse True ja kausta õnnestus luua testfail (Joonis 15).

![Ekraanipilt](images/img_12.png)Joonis 12. Domeenikasutajate loetelu

![Ekraanipilt](images/img_13.png)

Joonis 13. Sisselogimine kasutajaga user2

![Ekraanipilt](images/img_14.png)

Joonis 14. Sisselogimine kasutajaga user1

![Ekraanipilt](images/img_15.png)Joonis 15. Kasutaja user1 juurdepääs jagatud kaustale

#### 2.6. Rühmapoliitika ja skriptide paigaldus

#### 2.6.1. GPO loomine ja sidumine

Serveris laaditi moodul GroupPolicy ja loodi GPO nimega AutoMaintenance (Joonis 16). GPO seoti domeeni juurega DC=lubek,DC=techno, mille tulemusel rakendub see kõigile domeeni arvutitele (Joonis 17).

![Ekraanipilt](images/img_16.png)Joonis 16. GPO AutoMaintenance loomine

![Ekraanipilt](images/img_17.png)Joonis 17. GPO sidumine domeeniga

#### 2.6.2. Skriptide paigutus ja käivitusskript

Skriptid paigutati SYSVOL-i kausta C:\Windows\SYSVOL\sysvol\lubek.techno\scripts, mis on klientidele kättesaadav aadressil \\lubek.techno\SYSVOL\lubek.techno\scripts

```
(Joonis 18). Kaustas on kolm faili: WeeklyUpdate.ps1, DailyBackup.ps1 ja RegisterTasks.ps1. Skriptide lähtekood on esitatud lisades 1–3.
```

![Ekraanipilt](images/img_18.png)Joonis 18. Skriptid SYSVOL-i kaustas

Kuna ajastatud ülesanded tuleb klientides registreerida, loodi käivitusskript RegisterTasks.ps1. See kopeeriti GPO kausta Machine\Scripts\Startup ning GPO failis psscripts.ini määrati see käivitusskriptiks (Joonis 19). Fail kirjutati käsitsi, sest Server Core'il puudub graafiline haldusliides. Kui GPO sisu muudeti, suurenesid ka GPO versiooninumbrid (Joonis 20) ja GPO on sidumisloendis domeeni juurel peale vaikimisi domeenipoliitikat (Joonis 21).

![Ekraanipilt](images/img_19.png)Joonis 19. Käivitusskripti lisamine failis psscripts.ini

![Ekraanipilt](images/img_20.png)

Joonis 20. GPO AutoMaintenance andmed pärast skriptide lisamist

![Ekraanipilt](images/img_21.png)Joonis 21. Domeeni juurega seotud GPO-d

#### 2.6.3. Poliitika rakendumine kliendis

Kliendis käivitati poliitika värskendamine käsuga gpupdate /force ning kontrolliti tulemust käsuga gpresult /r /scope computer (Joonis 22 ja Joonis 23). Rakendatud poliitikate loetelus on Default Domain Policy ja AutoMaintenance, seega GPO jõudis kliendini.

![Ekraanipilt](images/img_22.png)Joonis 22. Poliitika värskendamine kliendis

![Ekraanipilt](images/img_23.png)Joonis 23. Käsu gpresult tulemus: rakendatud GPO-d

Käivitusskript lõi kliendis kaks ajastatud ülesannet (Joonis 24; ülevaade tabelis 2). Mõlemad on olekus Ready ning viimane tulemuskood on 0.

![Ekraanipilt](images/img_24.png)Joonis 24. Kliendis registreeritud ajastatud ülesanded

#### 2.7. Skriptide toimimine ja logimine

Mõlemad skriptid salvestavad logi kliendi kausta C:\ProgramData\AdminLogs ning logi viimane rida on kujul TULEMUS: EDUKAS või TULEMUS: EBAÕNNESTUS. Ebaõnnestumise korral lisatakse põhjus. Logiread algavad ajatempliga.

Skript DailyBackup.ps1 varundab sisselogitud kasutaja kausta Documents jagatud kausta. Sihtkaust on kujul \\server.lubek.techno\Backups\<arvuti>\<kasutaja>\<kuupäev>. Skript kontrollib enne kopeerimist, kas võrgukaust on kättesaadav; kui ei ole, katkestatakse töö ning logisse kirjutatakse põhjus. Kopeerimiseks kasutatakse Robocopy lülititega /E /XJ /R:2 /W:5 /NP; kood 8 või suurem loetakse veaks. Pärast edukat kopeerimist kustutatakse vanemad varukoopiad, nii et alles jäetakse kaks uusimat kuupäevakausta (-Skip 2). Kahe koopia säilitamine on turvavõrk olukorras, kus viimane koopia osutub vigaseks.

Skript WeeklyUpdate.ps1 kasutab Windows Update Agent API-t: otsib uuendused, logib leitud ja valitud uuenduste nimed, laadib need alla ja paigaldab ning logib paigalduse tulemuskoodi ja taaskäivituse vajaduse. Ülesanne töötab SYSTEM-konto all.

#### 2.8. Testimine

```
Testid tehti 14.10.2026. Kuna ajastatud ülesanded käivituvad ajakava järgi (DailyBackup 15.10.2026 kell 12:00, WeeklyUpdate 18.10.2026 kell 03:00), käivitati need testimiseks käsitsi: varundus skripti otsekäivitusega kasutaja user1 all ja uuendus ülesande käivitamisega administraatorina. Testide kokkuvõte on tabelis 3.
```

#### 2.8.1. Varundus ja vana koopia kustutamine

Esmalt varundati Administratori kasutaja Documents kaust, seejärel kasutaja user1 oma. Varukoopiad tekkisid serveris kausta E:\Backups\RON kasutaja- ja kuupäevakaustadesse (Joonis 25 ja Joonis 26). Varundus õnnestus ning logis on rida TULEMUS: EDUKAS (Joonis 27).

![Ekraanipilt](images/img_25.png)Joonis 25. Kasutaja user1 varukoopiad serveris

![Ekraanipilt](images/img_26.png)Joonis 26. Varukoopiate kaustapuu serveris (1)

![Ekraanipilt](images/img_27.png)Joonis 27. Varukoopiate kaustapuu serveris (2)

Vana koopia kustutamise testimiseks loodi serveris käsitsi tühjad kaustad 2026-10-10, 2026-10-11 ja 2026-10-12, mis simuleerivad varasemaid varukoopiaid. Seejärel käivitati varundus uuesti (kell 19:31:10). Logisse kirjutati read Kustutatud vana koopia: 2026-10-11 ja Kustutatud vana koopia: 2026-10-10 (Joonis 27) ning serveris jäid alles kaks uusimat kausta, 2026-10-12 ja 2026-10-14 (Joonis 25). Test kinnitas, et vanemate koopiate kustutamine toimib ja kaks uusimat koopiat säilivad.

#### 2.8.2. Automaatsed uuendused

Ülesanne WeeklyUpdate käivitati kell 19:31:47 käsuga Start-ScheduledTask. Skript leidis kolm uuendust (Windows Security platform KB5007651, Windows Malicious Software Removal Tool KB890830 ja .NET Framework Security Update KB5127694) ning paigaldus lõppes kell 19:36:24 tulemusega ResultCode=2 RebootRequired=True ja TULEMUS: EDUKAS (Joonis 28). Ülesande viimane tulemuskood on 0.

![Ekraanipilt](images/img_28.png)Joonis 28. Ülesande WeeklyUpdate tulemus ja uuenduse logi

Uuenduste paigaldumist kontrolliti ka Windowsi enda andmetest. Käsk Get-HotFix näitas uuendust KB5127694 (Joonis 29), mille paigaldusaeg oli enne taaskäivitust tühi ja pärast taaskäivitust täitus kuupäevaga 14.10.2026 ning paigaldajaks SYSTEM (Joonis 30). Windows Update'i ajalugu kinnitas kõigi kolme uuenduse paigaldust (Joonis 31); ajalugu kuvab aja UTC-s, mistõttu erineb see kliendi kohalikust ajast.

![Ekraanipilt](images/img_29.png)Joonis 29. Paigaldatud uuendused käsuga Get-HotFix

![Ekraanipilt](images/img_30.png)Joonis 30. Uuenduse KB5127694 paigaldusandmed pärast taaskäivitust

![Ekraanipilt](images/img_31.png)Joonis 31. Windows Update'i ajalugu

#### 2.8.3. Logifailid

Logikaustas on eraldi failid varunduse (Backup_2026-10-14.log) ja uuenduse (Update_2026-10-14_19-31.log) jaoks (Joonis 32). Varunduse logi sisaldab kõiki testitud käivitusi koos ajatempli, kopeerimise tulemuse ja lõpptulemusega (Joonis 33; täistekst lisas 4). Logifailid salvestati korrektselt kõikidel käivitustel.

![Ekraanipilt](images/img_32.png)Joonis 32. Logikaust ja selle õigused

![Ekraanipilt](images/img_33.png)Joonis 33. Varunduse logi täielikult

#### 2.8.4. Võrgukausta kadumine

Võrgukausta kadumise simuleerimiseks eemaldati serveris jagamine käsuga Remove-SmbShare -Name Backups -Force. Seejärel käivitati varundus kasutaja user1 all (kell 19:48:10) ja logisse kirjutati TULEMUS: EBAÕNNESTUS - Võrgukaust \\server.lubek.techno\Backups pole kättesaadav (Joonis 33). Skript kontrollib kausta enne kopeerimist, mistõttu ei jää ta ootama ega tekita poolikut koopiat. Skript ise loetakse SYSVOL-ist, mis on eraldi jagamine ja jääb kättesaadavaks.

Jagamine taastati käsuga New-SmbShare -Name "Backups" -Path "E:\Backups" -FullAccess "LUBEK\Domain Users" (Joonis 34). Kell 19:49:22 käivitatud varundus õnnestus (Joonis 35), seega taastub lahendus iseseisvalt, kui võrgukaust on taas kättesaadav. Jagamise kadumise ajal tehtud varundus ei salvesta andmeid, mistõttu jäävad selle päeva muudatused varundamata kuni järgmise eduka käivituseni.

![Ekraanipilt](images/img_34.png)Joonis 34. Jagamise taastamine ja õiguste kontroll

![Ekraanipilt](images/img_35.png)Joonis 35. Varunduse taastumine pärast jagamise taastamist

## KOKKUVÕTE

Töö eesmärk oli ehitada Windows Serveri ja Windows 11 kliendiga domeenikeskkond, kus nädalane uuendamine ja päevane varundamine on automatiseeritud PowerShelli skriptide ja GPO abil. Eesmärk saavutati: loodi domeen lubek.techno, klient liideti domeeniga, serverisse lisati jagatud varukoopiate ketas ning domeeni lisati kasutajad user1 ja user2. GPO AutoMaintenance levitas klientidele käivitusskripti, mis registreeris ajastatud ülesanded WeeklyUpdate ja DailyBackup.

```
Testid kinnitasid, et varundus loob kasutajapõhised kuupäevakaustad ja kustutab vanemad koopiad, jättes alles kaks uusimat. Uuendusskript leidis ja paigaldas kolm uuendust ning logis taaskäivituse vajaduse. Mõlemad skriptid salvestasid logifaili, mille viimane rida näitab tulemust. Võrgukausta kadumisel ebaõnnestus varundus kontrollitult ja logisse kirjutati põhjus ning pärast jagamise taastamist töö jätkus. Töö käigus lahendati kolm olulist viga: logikausta õigused, liitkohtade tekitatud Robocopy viga ja liigne veateade skriptis.
```

## KASUTATUD ALLIKAD

robinharwood. (s.a.). Register-ScheduledTask (ScheduledTasks). Vaadatud 15. oktoober2026

https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/register-sche duledtask?view=windowsserver2025-ps

robinharwood. (s.a.). New-SmbShare (SmbShare). Vaadatud 15. oktoober 2026 https://learn.microsoft.com/en-us/powershell/module/smbshare/new-smbshare?vi ew=windowsserver2025-ps

robinharwood. (s.a.). Robocopy. Vaadatud 15. oktoober 2026 https://learn.microsoft.com/en-us/windows-server/administration/windows-comm ands/robocopy

robinharwood. (s.a.). Install-ADDSForest (ADDSDeployment). Vaadatud 15. oktoober 2026

https://learn.microsoft.com/en-us/powershell/module/addsdeployment/install-add sforest?view=windowsserver2025-ps

robinharwood. (s.a.). Icacls. Vaadatud 15. oktoober 2026 https://learn.microsoft.com/en-us/windows-server/administration/windows-comm ands/icacls

robinharwood. (s.a.). New-GPO (GroupPolicy). Vaadatud 15. oktoober 2026 https://learn.microsoft.com/en-us/powershell/module/grouppolicy/new-gpo?view =windowsserver2025-ps

## LISAD

## Lisa 1. WeeklyUpdate.ps1

## Lisa 2. DailyBackup.ps1

## Lisa 3. RegisterTasks.ps1

## Lisa 1. WeeklyUpdate.ps1

```
$LogDir = "C:\ProgramData\AdminLogs"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
icacls $LogDir /grant "Users:(OI)(CI)M" | Out-Null
$Log = Join-Path $LogDir ("Update_{0}.log" -f (Get-Date -Format
```

"yyyy-MM-dd_HH-mm"))

```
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
```

## Lisa 2. DailyBackup.ps1

```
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
```

## Lisa 3. RegisterTasks.ps1

```
$dir = "\\lubek.techno\SYSVOL\lubek.techno\scripts"
```

�� = ������ − ����ℎ�������������������������������� − ��������������"������������ℎ������. ������" − ����������������" − ������������������ − dir\WeeklyUpdate.ps1`""

```
$t = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At 3:00AM
Register-ScheduledTask -TaskName "WeeklyUpdate" -Action $a -Trigger $t -User "SYSTEM" -RunLevel Highest -Force
```

�� = ������ − ����ℎ�������������������������������� − ��������������"������������ℎ������. ������" − ����������������" − ������������������ − dir\DailyBackup.ps1`""

```
$t = New-ScheduledTaskTrigger -Daily -At 12:00PM
$p = New-ScheduledTaskPrincipal -GroupId "BUILTIN\Users" -RunLevel Limited Register-ScheduledTask -TaskName "DailyBackup" -Action $a -Trigger $t -Principal $p -Force
```

## Eraldi skriptifailid

- [WeeklyUpdate.ps1](WeeklyUpdate.ps1)
- [DailyBackup.ps1](DailyBackup.ps1)
- [RegisterTasks.ps1](RegisterTasks.ps1)

> Märkus: lähtedokumendis on mõnes skriptiplokis juba kadunud või asendatud märke või liidetud ridu. Skriptifailid säilitavad lähte teksti; kontrolli need enne käivitamist üle.
