# Samba Active Directory domeenikontroller

## SISSEJUHATUS

Active Directory (AD) on Windowsi võrkudes laialt kasutatav kataloogiteenus, mille töökindel toimimine sõltub korraga mitmest omavahel seotud teenusest: nimelahendusest (DNS), Kerberose autentimisest, failijagamisest ja kliendiarvutite tsentraalsest haldusest. Domeenikontrolleri rolli ei täida tingimata Windows Server: Samba pakub vabavaralist lahendust, mille abil saab Linuxi serveri seadistada Active Directory domeenikontrolleriks.

Töö eesmärk on seadistada Kali Linuxi server Samba Active Directory Domain Controller'iks (AD DC), liita Windows 11 Pro klient loodud domeeniga ning automatiseerida kliendis rühmapoliitika (Group Policy Object, GPO) abil Windowsi uuenduste kontroll ja kasutajafailide varundamine. Lahenduse toimimine tõendatakse testidega.

Eesmärgi saavutamiseks seati järgmised ülesanded:

– paigaldada ja seadistada Kali Linuxi server domeenikontrolleriks, domeeniks RONLUB2014.techno ja serveri nimeks server.RONLUB2014.techno; – liita Windows 11 Pro klient RONLUB2014-PC domeeniga ja kontrollida ühendust ning nimelahendust;

– lisada domeenikasutajad RONLUB2014-A ja RONLUB2014-B ning kontrollida nende sisselogimist ja ligipääsu võrgukaustale;

– paigaldada kliendile Remote Server Administration Tools (RSAT) ja hallata rühmapoliitikat Windowsi kliendist;

– luua GPO abil kaks automaatset ajastatud ülesannet, mis käivitavad PowerShelli skriptid nädalaseks uuendamiseks ja päevaseks varundamiseks;

– tagada mõlema skripti tegevuse logimine;

– testida lahendust, sealhulgas veaolukordi.

Domeeni nimi, kasutajanimed ja kliendinimi on moodustatud ülesandes esitatud KOOD-i reegli järgi, mille tulemusena on KOOD = RONLUB2014. Töö põhineb Samba ja Microsofti ametlikul dokumentatsioonil ning ülesande juhendil. Kõik tulemused on tõendatud töö käigus tehtud kuvatõmmistega. Töö koosneb kolmest osast: teoreetilisest osast, praktilisest osast ja testimisest. Skriptide lähtekoodid on esitatud lisades.

### 1. TEOREETILINE OSA

#### 1.1. Active Directory ja Samba AD DC

Active Directory on kataloogiteenus, mis hoiab teavet võrgu objektide (kasutajad, arvutid, rühmad) kohta ning võimaldab nende autentimist ja volitamist. Domeenikontroller (domain controller) on server, mis sisaldab kataloogi koopiat ja teenindab domeeni autentimispäringuid. Samba võimaldab Linuxi serveril täita domeenikontrolleri rolli: Samba AD DC pakub LDAP-kataloogi, Kerberose võtmejaotuskeskust, DNS-teenust ja SMB-failiprotokolli (Samba Team, s.a.-b). Teenuseid haldab ühe protsessina samba-ad-dc süsteemiteenus.

Domeen luuakse provisioneerimisega (provisioning), mille käigus samba-tool domain provision küsib domeeni nime (realm), NetBIOS-nime, serveri rolli, DNS-i taustaprogrammi ja administraatori parooli ning koostab teenuse konfiguratsioonifaili smb.conf. Käsu lüliti --use-rfc2307 lisab kataloogi UNIX-atribuudid, mis on vajalikud Linuxi poole kasutaja- ja rühmaidentifikaatorite seostamiseks.

#### 1.2. DNS, Kerberos ja ajasünkroonimine

Active Directory kasutab DNS-i domeenikontrolleri leidmiseks. Klient pärib teenusekirjeid (SRV), näiteks _ldap._tcp.<domeen> ja _kerberos._udp.<domeen>, ning saab vastuseks domeenikontrolleri nime ja pordi. Seetõttu peab domeeniga liituva arvuti DNS-serveriks olema domeenikontroller ning serveri nimi peab lahenduma õigeks IP-aadressiks. Serveris seostatakse täielik nimi aadressiga ka faili /etc/hosts kaudu.

Kerberos on piletipõhine autentimisprotokoll: kasutaja saab võtmejaotuskeskuselt pileti (ticket granting ticket, TGT) ja kasutab seda teenuste pileti taotlemiseks, ilma et parooli igal korral uuesti edastataks (Neuman et al., 2005). Protokoll lubab kellaaegade erinevust ainult piiratud ulatuses, mistõttu peavad server ja klient olema ajaliselt sünkroonis (Samba Team, s.a.-d). Kerberose kliendi realm kirjutatakse suurtähtedega ja on domeeninimega sama.

#### 1.3. SMB-jagamine ja õigused Sambas

Server Message Block (SMB) on protokoll, mille kaudu Windowsi kliendid kasutavad serveris olevaid kaustu. Sambas määratakse jagamine smb.conf sektsiooniga, milles

seatakse kausta tee (path), kirjutamisõigus (read only), lubatud kasutajad (valid users) ning uute failide ja kaustade õiguste maskid (create mask, directory mask) (Samba Team, s.a.-c). Kasutaja tegelik juurdepääs on jagamisõiguste ja Linuxi failisüsteemi õiguste piiravam kombinatsioon. Rühma Domain Users kuuluvad kõik domeeni kasutajad.

Kausta õigustes võib kasutada lisabitte: setgid-bitt (s) annab uutele objektidele kausta rühma ja sticky-bitt (t) lubab objekti kustutada üksnes selle omanikul. Need on sobivad jagatud varukoopiate kaustale, kus iga kasutaja peab ligi pääsema üksnes enda kataloogile.

#### 1.4. Domeeniga liitumine ja RSAT

Windowsi klient liidetakse Samba domeeniga samal viisil kui Windowsi domeeniga: kliendi DNS-serveriks seatakse domeenikontroller ja liitumisel esitatakse domeeni administraatori andmed (Samba Team, s.a.-a). Liitumisel luuakse domeeni arvutikonto, mille nime lõpus on märk $.

Remote Server Administration Tools (RSAT) on Windowsi kliendile paigaldatav tööriistade kogum serverirollide kaughalduseks. Rühmapoliitika haldamiseks kasutatakse RSAT-i komponenti Group Policy Management Tools, mis sisaldab Group Policy Management Console'it (Microsoft, s.a.-b). Windows 11 kliendis paigaldatakse see nõudmisel lisanduva funktsioonina (Feature on Demand), näiteks PowerShelli käsuga Add-WindowsCapability.

#### 1.5. Rühmapoliitika ja ajastatud ülesanded

Rühmapoliitika objekt (GPO) on seadistuste kogum, mis seotakse domeeni, saidi või organisatsiooniüksusega ning rakendub selle all olevatele arvutitele ja kasutajatele (Microsoft, s.a.-a). Poliitikafailid hoitakse domeenikontrolleri jagamises SYSVOL, kust kliendid neid loevad. Rühmapoliitika eelistuste (Group Policy Preferences) abil saab kliendis luua ajastatud ülesandeid (Scheduled Tasks), mis määravad päästiku (trigger), toimingu (action) ja kasutaja, mille õigustes ülesanne töötab. Poliitikaid uuendatakse klientides arvuti käivitumisel ja seejärel perioodiliselt; uuendamist saab käsitsi esile kutsuda käsuga gpupdate /force ning rakendunud poliitikaid kontrollida käsuga gpresult.

Ülesande lahendamisel seotakse ajastatud ülesanne GPO-ga ja PowerShelli skripte käivitatakse Windowsi kliendis, mitte Kali serveris. Skriptid paigutatakse SYSVOL-i jagamisse, mis on kõigile domeeni arvutitele kättesaadav.

#### 1.6. PowerShell, Robocopy ja Windows Update Agent

PowerShell on Microsofti käsurea- ja skriptikeel, mille abil automatiseeritakse haldustegevusi. Vigade kontrollitud käsitlemiseks kasutatakse konstruktsiooni try/catch, milles viga püütakse kinni ja kirjutatakse logisse. Robocopy on Windowsi käsurea tööriist failide kopeerimiseks; lüliti /E kopeerib alamkaustad, /XJ jätab liitkohad (junction point) vahele ning /R ja /W määravad korduskatsete arvu ja ooteaja. Robocopy väljumiskood on bitimask: koodid 0–7 tähendavad, et ükski fail ei jäänud kopeerimata, ning kood 8 või suurem tähendab viga (Microsoft, s.a.-d).

Windows Update Agent (WUA) API pakub COM-objekte uuenduste otsimiseks, allalaadimiseks ja paigaldamiseks (Microsoft, s.a.-e). Paigalduse tulemuskood 2 tähendab edukat paigaldust ning omadus RebootRequired näitab, kas arvuti tuleb uuenduse lõpetamiseks taaskäivitada.

### 2. PRAKTILINE OSA

#### 2.1. Keskkond ja lähteandmed

Lahendus ehitati virtuaalkeskkonnas, mis koosneb Kali Linuxi serverist ja Windows 11 Pro kliendist. Masinate ja domeeni andmed on esitatud tabelis 1.

Tabel 1. Keskkonna ja domeeni andmed

| Parameeter | Väärtus |
| --- | --- |
| Server | Kali Linux, nimi<br>server.RONLUB2014.techno |
| Serveri IP-aadress (sisevõrk, eth1) | 192.168.56.10 |
| Serveri IP-aadress (NAT, eth0) | 10.0.2.15 |
| Klient | Windows 11 Pro, nimi RONLUB2014-PC, IP-aadress 192.168.56.20 |
| Domeen (realm) | RONLUB2014.techno (Kerberose realm RONLUB2014.TECHNO) |
| NetBIOS-nimi | RONLUB2014 |

Domeenikasutajad RONLUB2014-A, RONLUB2014-B ja Administrator

Jagatud kaust \\server.RONLUB2014.techno\backup (serveris /srv/samba/backup)

GPO-d Weekly-update, Daily-Backup Skriptid Update-System.ps1, Backup-UserFiles.ps1

#### 2.2. Serveri ettevalmistus

Serveril on kaks võrguadapterit: eth0 (10.0.2.15) on mõeldud internetiühenduseks ja eth1 (192.168.56.10) domeeni liikluseks (Joonis 1). Käsk hostname -f tagastas täieliku nime server.RONLUB2014.techno. Serveri nimi seostati sisevõrgu aadressiga ka failis /etc/hosts (Joonis 2).

![Ekraanipilt](images/img_01.png)Joonis 1. Serveri võrguaadressid ja täielik serveri nimi

![Ekraanipilt](images/img_02.png)Joonis 2. Serveri nime seostamine IP-aadressiga failis /etc/hosts

#### 2.3. Samba AD DC paigaldus

#### 2.3.1. Pakettide paigaldus ja Kerberose seadistus

Serverisse paigaldati vajalikud paketid käsuga sudo apt install samba krb5-user winbind smbclient dnsutils -y. Kuvatõmmise järgi olid paketid juba uusimad (Joonis 6). Kerberose paketi paigaldamisel küsiti vaikimisi realm'i, Kerberose serverit ja administratiivserverit; väärtusteks sisestati RONLUB2014.TECHNO ja server.RONLUB2014.techno (Joonis 3, Joonis 4 ja Joonis 5).

![Ekraanipilt](images/img_03.png)Joonis 3. Kerberose vaikimisi realm'i seadistus

![Ekraanipilt](images/img_04.png)Joonis 4. Kerberose serveri nime seadistus

![Ekraanipilt](images/img_05.png)Joonis 5. Kerberose administratiivserveri nime seadistus

#### 2.3.2. Domeeni provisioneerimine

Domeen loodi interaktiivse provisioneerimisega käsuga sudo samba-tool domain provision --use-rfc2307 --interactive. Käsk küsis esimesena realm'i, mille vaikeväärtus RONLUB2014.TECHNO kinnitati (Joonis 6). Ülejäänud küsimustele vastati vastavalt tabelis 1 esitatud andmetele; administraatori parooli dokumendis ei esitata.

![Ekraanipilt](images/img_06.png)Joonis 6. Pakettide paigaldus ja domeeni provisioneerimise algus

#### 2.3.3. Samba konfiguratsioon

Provisioneerimise tulemusena loodi konfiguratsioon, milles on määratud domeenikontrolleri roll, realm, töörühm RONLUB2014, DNS-i edasisuunaja 8.8.8.8 ning jagamised sysvol ja netlogon (Joonis 7). Aktiivse konfiguratsiooni kontroll käsuga testparm näitab lisaks, et Samba kuulab üksnes liideseid lo ja eth1 (Joonis 8).

![Ekraanipilt](images/img_07.png)Joonis 7. Provisioneerimisel loodud konfiguratsioon

![Ekraanipilt](images/img_08.png)Joonis 8. Samba aktiivse konfiguratsiooni sektsioon global

#### 2.3.4. Teenuse käivitamine

Domeenikontrolleri teenus käivitati ja lubati automaatseks käivituseks käskudega sudo systemctl enable --now samba-ad-dc ja sudo systemctl status samba-ad-dc. Teenuse olek on active (running) ning olekuteates on rida samba: ready to serve connections (Joonis 9).

![Ekraanipilt](images/img_09.png)Joonis 9. Teenuse samba-ad-dc olek

#### 2.4. DNS-i, Kerberose ja domeeni kontroll serveris

DNS-i toimimist kontrolliti domeeni teenusekirjete päringutega: _ldap._tcp ja _kerberos._udp kirjed osutavad serverile server.RONLUB2014.techno ning serveri A-kirje lahendub aadressiks 192.168.56.10 (Joonis 10). Samal kuvatõmmisel on näha, et esimene kinit-katse lõppes veateatega Password incorrect, kuna parool sisestati valesti; klist kuvab seal varem saadud kehtiva pileti. Korduskatsel sai administraator Kerberose pileti krbtgt/RONLUB2014.TECHNO@RONLUB2014.TECHNO (Joonis 11).

![Ekraanipilt](images/img_10.png)Joonis 10. Teenusekirjete päringud ja esimene kinit-katse

![Ekraanipilt](images/img_11.png)Joonis 11. Kerberose pilet pärast edukat kinit-käsku

Kerberose jaoks kontrolliti ka serveri süsteemiaega: käsu timedatectl järgi on ajavöönd Europe/Tallinn, kell on sünkroonitud ja NTP-teenus aktiivne (Joonis 12). Domeeni andmeid ja DNS-tsoone kontrolliti käskudega samba-tool domain info, samba-tool domain level show ja samba-tool dns zonelist. Tulemuse järgi on mets ja domeen ronlub2014.techno, domeenikontrolleri nimi server.RONLUB2014.techno ning domeeni ja metsa funktsionaalsustase Windows 2008 R2 (Joonis 13).

![Ekraanipilt](images/img_12.png)Joonis 12. Serveri süsteemiaja ja sünkroonimise kontroll

![Ekraanipilt](images/img_13.png)Joonis 13. Domeeni andmed, funktsionaalsustase ja DNS-tsoonid

#### 2.5. Jagatud varukoopiate kaust

Serveris loodi varukoopiate kaust /srv/samba/backup ja lisati see jagamisena backup faili /etc/samba/smb.conf (Joonis 14). Jagamise sätted on järgmised: kirjutamine lubatud (read only = no), ligipääs ainult rühmale RONLUB2014\Domain Users, uute failide mask 0660 ja kaustade mask 0770. Käsk smbclient -L näitab jagamisi sysvol, netlogon ja backup (Joonis 15). Kausta Linuxi õigused on drwxrws--T, st rühma users kirjutusõigus koos setgid- ja sticky-bitiga (Joonis 16).

![Ekraanipilt](images/img_14.png)Joonis 14. Jagamise backup lisamine konfiguratsioonifaili

![Ekraanipilt](images/img_15.png)Joonis 15. Jagamise backup seaded ja jagamiste loend

![Ekraanipilt](images/img_16.png)Joonis 16. Jagatud kausta õigused serveris

#### 2.6. Domeenikasutajate loomine

Domeeni lisati kasutajad RONLUB2014-A ja RONLUB2014-B. Käsk sudo samba-tool user list loetleb lisaks vaikekontodele Administrator, krbtgt ja Guest mõlemad loodud kasutajad ning käsk samba-tool user show kuvab kasutaja RONLUB2014-A kirje kataloogis (Joonis 17).

![Ekraanipilt](images/img_17.png)Joonis 17. Domeenikasutajate loend ja kasutaja RONLUB2014-A andmed

#### 2.7. Windowsi kliendi liitmine domeeniga

Kliendi sisevõrgu adapteri aadress on 192.168.56.20 ja DNS-serveriks on seatud domeenikontroller 192.168.56.10; DNS-sufiks on ronlub2014.techno (Joonis 18). Klient liideti domeeniga PowerShelli käsuga Add-Computer ning arvuti nimeks määrati RONLUB2014-PC (Joonis 19). Serveris kinnitab liitumist käsk samba-tool computer list, mille loendis on arvutikonto RONLUB2014-PC$ (Joonis 20).

![Ekraanipilt](images/img_18.png)Joonis 18. Kliendi IP- ja DNS-seadistus

![Ekraanipilt](images/img_19.png)Joonis 19. Kliendi liitmine domeeniga käsuga Add-Computer

![Ekraanipilt](images/img_20.png)

Joonis 20. Arvutikontode loend serveris

Pärast taaskäivitust kontrolliti kliendis domeeni kuuluvust: käsu Get-CimInstance Win32_ComputerSystem väljundis on domeen ronlub2014.techno ja omaduse PartOfDomain väärtus True (Joonis 21). Arvuti kuulumist rühma Domain Computers kinnitab ka gpresult väljund (Joonis 22). Ülesandes nõutud nimelahenduse kontroll käsuga Resolve-DnsName server.RONLUB2014.techno tagastas A-kirje aadressiga 192.168.56.10 (Joonis 23; Microsoft, s.a.-c).

![Ekraanipilt](images/img_21.png)Joonis 21. Kliendi domeeni kuuluvuse kontroll

![Ekraanipilt](images/img_22.png)Joonis 22. Kliendi turvarühmad käsu gpresult väljundis

![Ekraanipilt](images/img_23.png)Joonis 23. Serveri nime lahendamine käsuga Resolve-DnsName

#### 2.8. Kasutajate sisselogimine ja ligipääs võrgukaustale

Kliendisse logiti sisse mõlema domeenikontoga. Käsk whoami kinnitab sessiooni kasutajad ronlub2014\ronlub2014-a ja ronlub2014\ronlub2014-b ning käsk Test-Connection server.RONLUB2014.techno õnnestus neljal päringul aadressile 192.168.56.10 (Joonis 24 ja Joonis 25).

![Ekraanipilt](images/img_24.png)Joonis 24. Sisselogimine kasutajaga RONLUB2014-A ja ühenduse kontroll

![Ekraanipilt](images/img_25.png)

Joonis 25. Sisselogimine kasutajaga RONLUB2014-B

Võrgukausta kättesaadavust kontrolliti ajutise võrguketta Y: ühendamisega käsuga net use Y: \\server.RONLUB2014.techno\backup. Käsu dir Y:\ väljundis on kasutajakataloogid, sealhulgas RONLUB2014-A ja RONLUB2014-B (Joonis 26). Serveri kataloogiloend kinnitab, et kasutajakataloogide omanikeks on vastavad domeenikasutajad (Joonis 27). Võrgukaust avaneb ka Windowsi Failihalduris (Joonis 28).

![Ekraanipilt](images/img_26.png)Joonis 26. Võrgukausta ühendamine kliendis

![Ekraanipilt](images/img_27.png)Joonis 27. Kasutajakataloogid jagatud kaustas serveris

![Ekraanipilt](images/img_28.png)Joonis 28. Võrgukaust Failihalduris

#### 2.9. RSAT-i paigaldus

Windows 11 kliendile paigaldati rühmapoliitika haldustööriistad käsuga Add-WindowsCapability -Online -Name "Rsat.GroupPolicy.Management.Tools~~~~0.0.1.0". Käsu Get-WindowsCapability väljundis on komponendi olek Installed (Joonis 29). Seejärel oli kliendis kasutatav Group Policy Management Console, mille abil loodi ja hallati poliitikaid.

![Ekraanipilt](images/img_29.png)Joonis 29. RSAT-i komponendi Group Policy Management Tools paigaldus

#### 2.10. Rühmapoliitika ja ajastatud ülesanded

#### 2.10.1. GPO-de loomine

Windowsi kliendis loodi Group Policy Management Console'is domeeni ronlub2014.techno alla kaks GPO-d: Weekly-update uuendamiseks ja Daily-Backup

varundamiseks (Joonis 30 ja Joonis 31). Esimese GPO nimi sisestati algul valesti kujul Weeky-update ning see parandati PowerShelli käsuga Rename-GPO (Joonis 32).

![Ekraanipilt](images/img_30.png)Joonis 30. Uue GPO loomine Group Policy Management Console'is

![Ekraanipilt](images/img_31.png)

Joonis 31. Domeeni GPO-d enne nime parandamist

![Ekraanipilt](images/img_32.png)Joonis 32. GPO nime parandamine käsuga Rename-GPO

#### 2.10.2. Skriptide paigutus

Skriptid Update-System.ps1 ja Backup-UserFiles.ps1 paigutati domeeni SYSVOL-i skriptikausta, mis on klientidele kättesaadav aadressil \\RONLUB2014.techno\SYSVOL\RONLUB2014.techno\scripts. Klient pääseb failidele ligi ja saab neid lugeda (Joonis 33). Skriptide lähtekood on esitatud lisades 1 ja 2.

![Ekraanipilt](images/img_33.png)Joonis 33. Skriptid domeeni SYSVOL-i kaustas

#### 2.10.3. Nädalane uuendamine

GPO Weekly-update ajastatud ülesande päästikuks valiti nädalane käivitus pühapäeviti kell 3:00 (Joonis 34). Toiminguks määrati programmi powershell.exe käivitamine argumentidega, mis viitavad SYSVOL-is asuvale skriptile Update-System.ps1 (Joonis 35).

![Ekraanipilt](images/img_34.png)Joonis 34. Ajastatud ülesande Weekly-update päästik

![Ekraanipilt](images/img_35.png)Joonis 35. Ajastatud ülesande Weekly-update toiming

#### 2.10.4. Päevane varundamine

GPO Daily-Backup ajastatud ülesande päästikuks valiti igapäevane käivitus (Joonis 36). Toiminguks määrati samuti powershell.exe koos argumentidega -ExecutionPolicy Bypass -NoProfile -File, mis viitavad skriptile Backup-UserFiles.ps1 (Joonis 37). Ülesannete ülevaade on esitatud tabelis 2.

![Ekraanipilt](images/img_36.png)Joonis 36. Ajastatud ülesande Daily-Backup päästik

![Ekraanipilt](images/img_37.png)

Joonis 37. Ajastatud ülesande Daily-Backup toiming

Tabel 2. GPO-ga loodud ajastatud ülesanded

| GPO | Skript | Ajastus | Eesmärk |
| --- | --- | --- | --- |
| Weekly-update | Update-System.ps1 | Kord nädalas,<br>pühapäeviti kell<br>3:00 | Windowsi<br>uuenduste otsimine ja paigaldamine |

| GPO | Skript | Ajastus | Eesmärk |
| --- | --- | --- | --- |
| Daily-Backup | Backup-UserFiles.p s1 | Kord päevas | Kasutaja failide<br>varundamine<br>serveri jagatud<br>kausta |

#### 2.10.5. Poliitika rakendumine kliendis

Poliitika uuendati kliendis käsuga gpupdate /force. Arvuti poliitika uuendus lõppes edukalt, kuid lisaks kuvati hoiatus, et Windows ei suutnud rakendada Group Policy Scheduled Tasks seadeid, ning soovitus vaadata sündmuste logi. Pärast uuendust ilmus ajastatud ülesannete loendisse ülesanne Daily-Backup olekus Ready (Joonis 38). Tulemuse kontrollimiseks vaadati rühmapoliitika tulemuskomplekti: kliendi poliitika rakendus serverist server.RONLUB2014.techno ning domeeni tüüp on Windows 2008 or later (Joonis 39). Sündmuste logis on kirje 7016, mille järgi Group Policy Scheduled Tasks Extension töötles seaded 78 millisekundiga (Joonis 40).

![Ekraanipilt](images/img_38.png)Joonis 38. Poliitika uuendamine ja ajastatud ülesannete loend

![Ekraanipilt](images/img_39.png)Joonis 39. Rühmapoliitika tulemuskomplekt kliendis

![Ekraanipilt](images/img_40.png)Joonis 40. Rühmapoliitika sündmuste logi

#### 2.11. PowerShelli skriptide toimimine ja logimine

Skript Update-System.ps1 kontrollib vajaduse korral Windows Update'i teenuste (bits, wuauserv) olekut ning käivitab need. Seejärel otsib skript WUA API kaudu paigaldamata tarkvarauuendused, valib neist uuendused, mis ei küsi kasutajalt sisendit, laadib need alla ja paigaldab. Kui uuendusi pole, kirjutatakse logisse tulemus SUCCESS koos märkega, et uuendusi ei ole. Allalaadimise või paigalduse vea korral visatakse erand, mis püütakse kinni ja logitakse tulemusega FAILED ning veateatega. Skripti väljumiskood on edu korral 0 ja vea korral 1.

Skript Backup-UserFiles.ps1 varundab sisselogitud kasutaja kaustad Documents, Desktop ja Pictures. Skripti tööjärjekord on järgmine:

– kontrollitakse, kas võrgukaust \\server.RONLUB2014.techno\backup on kättesaadav; kui ei ole, visatakse viga Network share is unavailable;

– luuakse kasutaja jaoks eraldi kataloog jagatud kaustas, kui seda veel ei ole; 27

– kustutatakse kasutaja kataloogist varasem varukoopia enne uue loomist; – kopeeritakse kasutaja kaustad Robocopy abil ajutisse kataloogi, kusjuures liitkohad jäetakse lüliti /XJ abil vahele ja Robocopy väljumiskood 8 või suurem loetakse veaks;

– ajutine kataloog pakitakse ZIP-arhiiviks nimega Backup-<kasutaja>.zip jagatud kausta kasutaja kataloogi;

– ajutine kataloog kustutatakse lõpus (finally) igal juhul.

Mõlemad skriptid kirjutavad logifaili kaustas C:\ProgramData\TaskLogs. Logikirje vorming on esitatud tabelis 3. Töö varases etapis testiti varundusskripti logiga kaustas %LOCALAPPDATA%\BackupLogs; lõplikus versioonis on logi kaustas C:\ProgramData\TaskLogs.

### 3. TESTIMINE JA TULEMUSED

#### 3.1. Testide ülevaade

Lahendust testiti 19.10.2026. Ajastatud ülesanded käivitati testimiseks käsitsi käsuga Start-ScheduledTask, et ei tuleks oodata järgmist ajastatud käivitust. Testide kokkuvõte on esitatud tabelis 4, ülesande punktide 8.a–8.l järjekorras.

Tabel 4. Testide kokkuvõte

| Kontroll | Tulemus | Tõend |
| --- | --- | --- |
| a. Klient leiab<br>domeenikontrolleri DNS-i kaudu | Õnnestus, nimi lahendub aadressiks 192.168.56.10 | Joonis 23, Joonis 10 |
| b. Klient kuulub õigesse<br>domeeni | Õnnestus, PartOfDomain = True | Joonis 21, Joonis 20 |
| c. Mõlemad kasutajad saavad sisse logida | Õnnestus | Joonis 24, Joonis 25 |
| d. Kasutajad pääsevad jagatud kaustale | Õnnestus | Joonis 26, Joonis 28 |
| e. Automaatne varundus | Õnnestus, logi SUCCESS | Joonis 41, Joonis 42 |
| f. Vana varukoopia<br>eemaldatakse enne uue<br>loomist<br>g. Automaatne Windowsi uuendamine<br>h. Scheduled Task käivitub GPO abil<br>i. Logifailid luuakse ja<br>täidetakse<br>j. Kali server on välja<br>lülitatud | Õnnestus<br>Käivitus edukalt, uuendusi ei olnud saadaval<br>Ülesanded tekkisid GPO kaudu ja käivituvad<br>Õnnestus<br>Skript lõpetab kontrollitult, logi FAILED (analüüs) | Joonis 43<br>Joonis 44<br>Joonis 38, Joonis 44<br>Joonis 44, Joonis 41<br>Joonis 45 |
| k. Samba teenus ei tööta | Skript lõpetab kontrollitult, logi FAILED | Joonis 46, Joonis 47 |
| l. Kliendil puudub ligipääs võrgukaustale | Skript lõpetab kontrollitult, logi FAILED | Joonis 45, Joonis 48 |

#### 3.2. Automaatne varundamine

Ajastatud ülesanne Daily-Backup käivitati kliendis käsuga Start-ScheduledTask -TaskName "Daily-Backup" kasutaja RONLUB2014-A all. Logisse kirjutati kirje arvuti nime, kasutaja, tegevuse ja tulemusega SUCCESS (Joonis 41). Logi viimane kirje on kuupäevaga 19.10.2026 15:58 ning sisaldab tulemust FAILED ja veateadet Network share

is unavailable; selle põhjust käsitletakse peatükis 3.5. Lõplikus skriptiversioonis tekkis jagatud kausta kasutajakataloogi ZIP-arhiiv Backup-Administrator.zip (Joonis 42).

![Ekraanipilt](images/img_41.png)Joonis 41. Ajastatud varunduse käivitamine ja logi

![Ekraanipilt](images/img_42.png)Joonis 42. Varundusarhiiv serveri jagatud kaustas

#### 3.3. Vana varukoopia kustutamine

Vana varukoopia kustutamise testimiseks lisati serveris kasutaja RONLUB2014-A varukoopia kataloogi fail VANA_KOOP.txt. Pärast varunduse käivitamist faili enam ei olnud, samas olid kataloogis värsked kaustad Desktop, Documents ja Pictures (Joonis 43). Test tehti skripti varasema versiooniga, mis kopeeris kaustad otse jagatud kausta. Lõplik skript kustutab kasutaja kataloogi sisu enne uue ZIP-arhiivi loomist samal põhimõttel (Lisa 2, samm 3).

![Ekraanipilt](images/img_43.png)Joonis 43. Vana varukoopia kustutamine enne uue loomist

#### 3.4. Automaatne Windowsi uuendamine

Ülesanne Weekly-update käivitati käsuga Start-ScheduledTask -TaskName "Weekly-update". Logisse kirjutati tulemus SUCCESS ja märge No updates available, ülesande viimane tulemuskood LastTaskResult on 0 ning järgmine käivitus on määratud 25.10.2026 kell 3:00, st pühapäevale (Joonis 44). Testi ajal ei olnud kliendile uusi uuendusi saadaval, mistõttu uuenduste allalaadimise ja paigaldamise haru kuvatõmmisega ei tõendata; seda haru toetab skripti lähtekood (Lisa 1).

![Ekraanipilt](images/img_44.png)Joonis 44. Ajastatud ülesande Weekly-update käivitamine ja logi

#### 3.5. Veaolukorrad

Veaolukordade testimiseks tehti varundusskripti ajal jagatud kaust kliendile kättesaamatuks. Kui kaust ei ole kättesaadav, katkestab skript töö kontrollitult: käsk Test-Path tagastab väärtuse False, skript viskab erandi ning kirjutab logisse tulemuse FAILED ja veateate Network share is unavailable (Joonis 45).

![Ekraanipilt](images/img_45.png)Joonis 45. Varunduse logi, kui võrgukaust ei ole kättesaadav

Samba teenuse tõrke olukorda kirjeldab teenuse olek failed koos väljumiskoodiga 127 (Joonis 46). Samal ajal ei olnud kliendis jagatud kaust kättesaadav: Test-Path \\server.RONLUB2014.techno\backup tagastas False ning skript logis tulemuse FAILED (Joonis 47). Teenuse tõrge on seega kliendi vaates samaväärne võrgukausta kadumisega ning varundus lõpeb kontrollitult koos veateatega.

![Ekraanipilt](images/img_46.png)Joonis 46. Teenuse samba-ad-dc tõrkeolek

![Ekraanipilt](images/img_47.png)Joonis 47. Varundus tõrkeolukorras: Test-Path False ja logi FAILED

Kali serveri väljalülitamisel on tulemus sama, kuna server ei vasta ja Test-Path ei leia jagatud kausta; selle olukorra kohta eraldi kuvatõmmist ei tehtud ning järeldus tugineb skripti kontrolljärjele. Lisaks ei saa sel ajal klient domeeni autentida ega GPO-sid uuendada.

Pärast võrguadapteri taasaktiveerimist käsuga Enable-NetAdapter -Name "Ethernet 2" oli jagatud kaust taas kättesaadav (Test-Path tagastas True) ja varundus lõppes tulemusega SUCCESS (Joonis 48). Konsooli trükiti sealjuures teade, et juurdepääs kaustale Documents\My Music on keelatud; see on Windowsi vana profiilikausta liitkoht ning ei takistanud varundust. Seega taastub lahendus iseseisvalt, kui võrgukaust on taas kättesaadav.

![Ekraanipilt](images/img_48.png)Joonis 48. Varunduse taastumine pärast võrguühenduse taastamist

## KOKKUVÕTE

Töö eesmärk oli seadistada Kali Linuxi server Samba Active Directory domeenikontrolleriks, liita Windows 11 klient domeeniga ning automatiseerida GPO abil Windowsi uuendamine ja kasutaja failide varundamine. Eesmärk saavutati: loodi domeen RONLUB2014.techno, kontrolliti DNS-i ja Kerberose teenusekirjeid, lisati domeenikasutajad RONLUB2014-A ja RONLUB2014-B ning klient RONLUB2014-PC liideti domeeniga. Mõlema kasutajaga õnnestus kliendisse sisse logida ja pääseda ligi serveri jagatud kaustale.

Kliendisse paigaldati RSAT ning rühmapoliitikat hallati Windowsi kliendist. Loodi GPO-d Weekly-update ja Daily-Backup, mis käivitavad domeeni SYSVOL-ist PowerShelli skriptid Update-System.ps1 ja Backup-UserFiles.ps1. Mõlemad skriptid kirjutavad logifaili arvuti nime, tegevuse, tulemuse ja vea korral veateate. Testid kinnitasid, et varundus loob kasutajapõhise kataloogi, vana varukoopia kustutatakse enne uue loomist ning võrgukausta või Samba teenuse tõrke korral lõpetab skript töö kontrollitult ja logib vea.

Tööl on piirangud. Testi ajal ei olnud kliendile uusi Windowsi uuendusi saadaval, mistõttu uuenduste paigaldamist kuvatõmmisega ei tõendatud, ning Kali serveri väljalülitamise olukorda eraldi ei testitud. Edasiarendusena võib skriptidele lisada logifailide rotatsiooni ja varukoopiate mitme versiooni säilitamise, et vigase viimase koopia korral oleks võimalik taastada varasem.

## KASUTATUD ALLIKAD

robinharwood. (s.a.). Install and Manage Remote Server Administration Tools in Windows. Vaadatud 20. oktoober 2026

https://learn.microsoft.com/en-us/windows-server/administration/install-remote-s erver-administration-tools

robinharwood. (s.a.). Register-ScheduledTask (ScheduledTasks). Vaadatud 20. oktoober 2026

https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/register-sche duledtask?view=windowsserver2025-ps

robinharwood. (s.a.). Robocopy. Vaadatud 20. oktoober 2026

https://learn.microsoft.com/en-us/windows-server/administration/windows-comm ands/robocopy

robinharwood. (s.a.). New-SmbShare (SmbShare). Vaadatud 20. oktoober 2026 https://learn.microsoft.com/en-us/powershell/module/smbshare/new-smbshare?vi ew=windowsserver2025-ps

```
Setting up Samba as an Active Directory Domain Controller—SambaWiki. (s.a.). Vaadatud 20. oktoober 2026
```

https://wiki.samba.org/index.php/Setting_up_Samba_as_an_Active_Directory_D omain_Controller

## LISAD

## Lisa 1. Update-System.ps1

## Lisa 2. Backup-UserFiles.ps1

## Lisa 1. Update-System.ps1

```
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
```

"Computer: $env:COMPUTERNAME",

'Task: Windows Update',

"Result: $Result"

```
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
```

## Lisa 2. Backup-UserFiles.ps1

```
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
```

"Computer: $Computer",

"User: $User",

'Task: Backup',

"Result: $Result"

```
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
```

## Eraldi skriptifailid

- [Update-System.ps1](Update-System.ps1)
- [Backup-UserFiles.ps1](Backup-UserFiles.ps1)
