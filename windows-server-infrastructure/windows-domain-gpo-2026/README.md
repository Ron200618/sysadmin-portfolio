# Windows Serveri ja Windows 11 domeenikeskkonna ülesehitamine

Algne vormistatud töö: [Lübek_Final_Windows_Work_2026_TTHK_vormistatud.docx](Lübek_Final_Windows_Work_2026_TTHK_vormistatud.docx)

## SISSEJUHATUS

Käesolev töö kirjeldab praktilise harjutuse käigus üles ehitatud Windowsi domeenikeskkonda, mis koosneb kahest virtuaalmasinast: Windows Server rolliga serverist (WinServ) ja Windows 11 Pro kliendiarvutist (VM11). Töö eesmärk oli rakendada praktikas Active Directory domeeniteenuse, DHCP- ja DNS-serveri, kasutajate ja gruppide halduse, jagatud ressursside ja NTFS-õiguste ning grupipoliitikate (GPO) teemasid, mida käsitleti õppeaines.

Töö käigus loodi domeen Lubek.local, liideti sellega kliendiarvuti, moodustati organisatsiooniüksus koos viie kasutaja ja kolme turvagrupiga ning seadistati jagatud kettaruum koos kettakvoodi ja diferentseeritud NTFS-õigustega. Lisaks rakendati grupipoliitikate abil parooli- ja kontoreegleid, piirati kasutajaliidese ja töölaua sätteid, jaotati grupipoliitika skriptide abil võrgukettaid kasutajarühmade kaupa ning piirati valitud rakenduste ja veebibrauseri kasutamist.

Dokumendi ülesehitus järgib töö tegemise loogilist järjekorda: alustatakse serveri baasteenuste (AD DS, DHCP, DNS) seadistamisest, seejärel kirjeldatakse kliendi liitmist domeeniga, kasutajate ja gruppide haldust, jagatud ressursside ja õiguste seadistamist ning lõpetatakse grupipoliitikate abil rakendatud turva- ja kasutuspiirangutega. Iga peatüki juures on toodud vastavad ekraanipildid koos selgitustega tehtud toimingute ja saavutatud tulemuste kohta. Töö lõpus on esitatud kokkuvõte, milles antakse hinnang püstitatud eesmärkide täitmisele ning tuuakse välja töö käigus ilmnenud probleemid ja nende lahendused.

## 1. TÖÖ EESMÄRK JA TÖÖKESKKONNA KIRJELDUS

Töö eesmärk oli üles ehitada ja seadistada toimiv Windowsi domeenipõhine võrgukeskkond, mis vastab tüüpilisele väikeettevõtte IT-taristule: keskne kasutajahaldus, jagatud kettaruum koos diferentseeritud õigustega ning grupipoliitikate kaudu hallatavad tööjaamade seaded.

Töökeskkond koosnes kahest VirtualBoxi virtuaalmasinast:

•  WinServ — Windows Server, millele paigaldati Active Directory Domain Services, DHCP-serveri ja DNS-serveri rollid ning mis toimib domeeni Lubek.local domeenikontrollerina (server RonServer);

•  VM11 — Windows 11 Pro kliendiarvuti, mis liideti domeeniga Lubek.local ja millel testiti kasutajate, gruppide ning grupipoliitikate rakendumist.

Mõlemad masinad paiknesid samas sisevõrgus alamvõrguga 192.168.56.0/24. Töö dokumenteerimiseks on iga suurema etapi juurde lisatud ekraanipilt tehtud seadistusest koos tulemuse kirjeldusega.

## 2. DOMEENIKONTROLLERI, DHCP JA DNS TEENUSTE SEADISTAMINE SERVERIS

### 2.1 Active Directory domeeniteenuse rolli ja DHCP-serveri seadistamine

Serverile WinServ paigaldati Active Directory Domain Services roll ning server tõsteti domeeni Lubek.local domeenikontrolleriks (arvutinimi WIN-QKI9P6K5LCO). Pärast rolli rakendamist seadistati DHCP-serveris ulatus (scope) vahemikuga 192.168.56.1–192.168.56.3, mis võimaldab võrku liidetud klientarvutitel automaatselt IP-aadressi saada.

![Ekraanipilt](images/img_01.jpg)

Joonis 1. Active Directory domeeniteenuse rolli rakendamine serveril WinServ (domeen Lubek.local) ning DHCP ulatuse 192.168.56.1–192.168.56.3 loomine.

### 2.2 DNS-tsooni seadistamine

Koos domeenikontrolleri rolliga rakendus serveril automaatselt ka DNS-server ning loodi domeenile Lubek.local vastav tsoon koos vajalike kirjetega (SOA, NS, Host A ja PTR-kirje pöördtsoonis 56.168.192.in-addr.arpa). DNS-i seadistamine serveris on vajalik selleks, et kliendiarvutid saaksid hiljem domeeni leida ja sellega liituda.

![Ekraanipilt](images/img_02.jpg)

Joonis 2. DNS-tsooni automaatselt tekkinud kirjed pärast domeenikontrolleri rolli seadistamist.

## 3. KLIENDIARVUTI LIITMINE DOMEENIGA

Pärast serveripoolsete teenuste (AD DS, DHCP, DNS) toimimahakkamist ühendati kliendiarvuti VM11 samasse võrku ning kontrolliti, et masin saab DHCP-serverilt IP-aadressi ja suudab domeenikontrollerini ühendust luua. Selleks kasutati käsku ping lubek.local, mille tulemusena saadi vastus IP-aadressilt 192.168.56.2 ilma pakettikadudeta. Seejärel liideti kliendiarvuti VM11 domeeniga Lubek.local ning kontrolliti liitumise õnnestumist süsteemiinfo kaudu: arvuti täisnimeks kuvati Ron_PC.Lubek.local, mis kinnitab, et arvuti kuulub edaspidi domeeni Lubek.local koosseisu.

![Ekraanipilt](images/img_03.jpg)

Joonis 3. Kliendiarvuti VM11 ühenduse kontrollimine ping-käsuga serveriga Lubek.local ning domeeni liikmesuse kinnitus süsteemiinfos (Ron_PC.Lubek.local).

## 4. KASUTAJATE, GRUPPIDE JA ORGANISATSIOONIÜKSUSTE HALDAMINE

### 4.1 Organisatsiooniüksuse ja kasutajakontode loomine

Active Directory Users and Computers tööriistas loodi domeenis Lubek.local uus organisatsiooniüksus (Org unit Lubek) ning selle alla lisati viis kasutajakontot: User1, User2, User3, User4 ja User5. Enne seda kontrolliti kliendiarvutis VM11 ka DHCP-serverilt saadud IP-aadressi (192.168.56.1), mis kinnitab, et arvuti sai IP-aadressi automaatselt DHCP-teenuselt.

![Ekraanipilt](images/img_04.jpg)

Joonis 4. Kliendiarvutile DHCP kaudu määratud IP-aadress ning organisatsiooniüksusesse Org unit Lubek lisatud viis kasutajakontot (User1–User5).

### 4.2 Turvagruppide loomine ja kasutajate lisamine gruppidesse

Samasse organisatsiooniüksusesse loodi kolm turvagruppi — Grupp1, Grupp2 ja Grupp3. Kasutajad jaotati gruppidesse vastavalt ülesandele: User1 ja User2 lisati gruppi Grupp1, User3 gruppi Grupp2 ning User4 ja User5 gruppi Grupp3 (allolevas näites on kujutatud kasutaja User2 liikmesust grupis Grupp1). Peale gruppide moodustamist kontrolliti võrgus ka juba varem loodud jagatud ressursi 500mb_ketas nähtavust serveris RonServer.

![Ekraanipilt](images/img_05.jpg)

Joonis 5. Loodud turvagrupid Grupp1–Grupp3, kasutaja User2 liikmesus grupis Grupp1 ning võrgus nähtav jagatud ressurss 500mb_ketas.

## 5. JAGATUD KETTA JA KAUSTADE STRUKTUURI LOOMINE NING ÕIGUSTE MÄÄRAMINE

### 5.1 Kettakvoodiga jagatud kausta loomine ja õiguste andmine

Serveris loodi 500 MB suurune jagatud kaust 500mb_ketas (asukohaga C:\Shares\500mb_ketas) ning sellele rakendati sama suurusega pehme kettakvoot (Soft Quota, limiit 500 MB), mis annab teavitusi mahupiirangu lähenemisel, kuid ei blokeeri kirjutamist. Jagatud kausta NTFS- ja jagamisõigused seadistati nii, et gruppidel Grupp1 ja Grupp2 on kaustale ainult lugemis- ja käivitamisõigus (Read & execute), samas kui administraatorite grupil on täielik kontroll.

![Ekraanipilt](images/img_06.jpg)

Joonis 6. Kettakvoodiga (500 MB) jagatud kausta 500mb_ketas omadused ning gruppidele Grupp1 ja Grupp2 antud „Read & execute“ õigused.

### 5.2 Juurdepääsu kontroll ja alamkaustade loomine

Õiguste rakendumist kontrolliti, logides sisse kasutajana User1 ning avades võrgus jagatud ressursi 500mb_ketas — kaust oli nähtav ja ligipääsetav vastavalt antud lugemisõigusele.

![Ekraanipilt](images/img_07.jpg)

Joonis 7. Jagatud ressursi 500mb_ketas nähtavus kasutaja User1 sessioonis (Network > RonServer).

Kausta 500mb_ketas sisse loodi kolm alamkausta: Share-Group1, Share-Group2 ja Share-Group3. Katse luua uut kausta otse juurkataloogi tasandil kasutaja õigustega ebaõnnestus ("Destination Folder Access Denied"), kuna kasutajale oli antud juurkataloogile ainult lugemisõigus — see kinnitab, et NTFS-i pärandõigused rakenduvad korrektselt ning kirjutusõiguse puudumine emakataloogis takistab objektide lisamist.

![Ekraanipilt](images/img_08.jpg)

Joonis 8. Juurdepääsu keeld juurkataloogile 500mb_ketas (õigused puuduvad emakataloogis) ning kausta sees loodud alamkaustad Share-Group1, Share-Group2 ja Share-Group3.

Pärast alamkaustade loomist kontrolliti veel kord kasutaja User1 töölauda, veendumaks, et sessioon ja õigused toimivad korrektselt edasiste sammude jaoks.

![Ekraanipilt](images/img_09.jpg)

Joonis 9. Kasutaja User1 töölaud pärast alamkaustade loomist.

### 5.3 Administraatoriõiguste andmine gruppidele

Vastavalt tööülesandele anti grupile Grupp3 domeeni Administrators grupi liikmesus (domeenitasemel administraatoriõigused) ning grupile Grupp2 kliendiarvuti VM11 kohaliku Administrators grupi liikmesus (õigused ainult sellel konkreetsel arvutil). See eristus on oluline: domeeni administraatorõigus annab õigused kogu domeenis, kohaliku administraatori õigus aga ainult ühel konkreetsel masinal.

![Ekraanipilt](images/img_10.jpg)

Joonis 10. Domeeni administraatorite grupi liikmesus: grupile Grupp3 anti domeeni Administrators õigused ning grupile Grupp2 kliendiarvuti VM11 kohaliku Administrators grupi õigused.

## 6. VÕRGUKETTASTE ÜHENDAMINE JA JUURDEPÄÄSU TESTIMINE KASUTAJATE LÕIKES

Grupipõhiste õiguste toimimist testiti, logides kliendiarvutisse VM11 järjestikku sisse iga grupi ühe kasutajaga ning ühendades vastavad jagatud kaustad võrgukettana:

•  Grupp1 kasutaja ühendas kaustad Share-Group1 ja Share-Group2 ketastena Z: ja Y: ning lõi mõlemale kettale tekstifaili "kasutaja rühmast nr 1";

•  Grupp2 kasutaja ühendas kausta Share-Group2 ketta Y: alt ning lõi tekstifaili "kasutaja rühmast nr 2";

•  Grupp3 kasutaja ühendas kaustad Share-Group3 ja Share-Group1 ning lõi tekstifaili "kasutaja rühmast nr 3".

Testimine kinnitas, et NTFS-õigused rakenduvad kasutajapõhiselt vastavalt grupikuuluvusele ning iga kasutaja pääseb ligi ainult talle ettenähtud kaustadele.

![Ekraanipilt](images/img_11.jpg)

Joonis 11. Gruppide Grupp1, Grupp2 ja Grupp3 kasutajate ühendatud võrgukettad (Y:, Z:) ning igasse gruppi kuuluva kasutaja poolt loodud kontrolltekstifailid vastavates jagatud kaustades.

## 7. GRUPIPOLIITIKATE ABIL PAROOLI- JA KONTOREEGLITE RAKENDAMINE

### 7.1 Testkasutajate organisatsiooniüksuse loomine ja parooli miinimumpikkuse seadistamine

Grupipoliitikate testimiseks loodi domeenis eraldi organisatsiooniüksus, millele lisati viis uut kasutajat (GPO1–GPO5). Kõikidele selle üksuse kasutajatele rakendusid edaspidi ainult sellele üksusele lingitud grupipoliitika sätted. Esimese sättena määrati parooli miinimumpikkuse auditipoliitika, mille kohaselt logitakse auditisündmus, kui uue parooli pikkus on lühem kui 6 sümbolit.

![Ekraanipilt](images/img_12.jpg)

Joonis 12. GPO testimiseks loodud eraldi organisatsiooniüksus kasutajatega GPO1–GPO5 ning grupipoliitikaga määratud parooli miinimumpikkuse auditisäte (6 sümbolit).

### 7.2 Parooli ajaloo ja keerukusnõuete seadistamine

Lisaks seadistati parooli ajaloo reegel, mille kohaselt peetakse meeles viimased 4 kasutatud parooli (Enforce password history), et vältida sama parooli korduvat kasutamist. Parooli keerukusnõuete (Password must meet complexity requirements) säte jäeti tööülesande kohaselt väljalülitatuks, mis lubab kasutajatel seada lihtsamaid paroole minimaalse 6-sümboli nõude piires.

![Ekraanipilt](images/img_13.jpg)

Joonis 13. Grupipoliitika sätted parooli ajaloo jaoks (viimased 4 parooli mäletatakse) ning parooli keerukusnõuete jaoks (välja lülitatud).

## 8. TÖÖLAUA JA KASUTAJALIIDESE PIIRANGUTE RAKENDAMINE GRUPIPOLIITIKATEGA

### 8.1 Töölaua taustapildi määramine

Grupipoliitika sättega Desktop Wallpaper määrati GPO testkasutajate organisatsiooniüksusele kohustuslik töölaua taustapilt, mille tee viitab serveris asuvale pildifailile.

![Ekraanipilt](images/img_14.jpg)

Joonis 14. Grupipoliitikaga (Desktop Wallpaper) määratud töölaua taustapildi säte.

### 8.2 Prügikasti ikooni ja väljalogimisvõimaluse eemaldamine

Kliendiarvutis kontrolliti taustapildi sätte rakendumist — töölaual kuvati määratud taustapilt ning kõrvale rakendati grupipoliitika säte Remove Recycle Bin icon from desktop, mille tulemusena prügikasti ikooni töölaual enam ei kuvata.

![Ekraanipilt](images/img_15.jpg)

Joonis 15. Kliendiarvutis rakendunud töölaua taustapilt ning grupipoliitika säte prügikasti ikooni eemaldamiseks töölaualt.

Järgnevalt rakendati säte Remove Logoff, mis eemaldab väljalogimise valiku Ctrl+Alt+Del kiirmenüüst ja Start-menüüst.

![Ekraanipilt](images/img_16.jpg)

Joonis 16. Taastekettaga (Recovery Drive) seotud otsingutulemus ning grupipoliitika säte väljalogimisvõimaluse eemaldamiseks kiirmenüüst.

Kliendiarvutis kontrolliti sätte rakendumist: Ctrl+Alt+Del kiirmenüüs ei ole väljalogimise valikut enam näha (kuvatakse ainult Lock, Switch user, Change a password ja Task Manager). Samal ajal lisati serveris arvutile veel üks ketas (New Volume E:), mis vormindati ning millele loodi kaustad Share1 ja Share2 järgneva etapi tarbeks.

![Ekraanipilt](images/img_17.jpg)

Joonis 17. Ctrl+Alt+Del kiirmenüü ilma väljalogimisvõimaluseta ning arvutile lisatud uus ketas (New Volume E:) koos kaustadega Share1 ja Share2.

## 9. TEISE KETTA JA UUTE JAGATUD RESSURSSIDE SEADISTAMINE NING SKRIPTIPÕHINE VÕRGUKETTASTE JAOTAMINE

### 9.1 Kaustade Share1 ja Share2 loomine ning õiguste määramine

Serverile lisatud teisel kettal loodi kaks jagatud kausta — Share1 ja Share2. Kaustale Share1 anti juurdepääsuõigus kõigile domeeni kasutajatele (Everyone / Users), samas kui kaustale Share2 anti juurdepääsuõigus ainult kahele valitud GPO-testkasutajale (GPO1 ja GPO2), lisaks administraatorite grupile ja süsteemikontodele.

![Ekraanipilt](images/img_18.jpg)

Joonis 18. Kausta Share1 õigused (ligipääs kõigile domeeni kasutajatele) ning kausta Share2 õigused, mis on antud ainult kasutajatele GPO1 ja GPO2.

### 9.2 Grupipoliitika skriptidega võrgukettaste automaatne jaotamine

Kettaste automaatseks ühendamiseks kasutati grupipoliitika eelistuste (Group Policy Preferences) funktsiooni Drive Maps. Kausta Share1 jaoks loodi reegel toiminguga Create, mis ühendab kausta kettatähena E: kõikidele organisatsiooniüksuse kasutajatele. Reegli rakendumist kontrolliti, logides sisse kasutajana GPO1, kelle arvutisse ühendus võrguketas E: automaatselt.

![Ekraanipilt](images/img_19.jpg)

Joonis 19. Grupipoliitika kettamäärangu (Drive Maps) reegel kausta Share1 ühendamiseks kõigi kasutajate arvutisse kettana E: ning selle rakendumine kasutaja GPO1 sisselogimisel.

Kausta Share2 jaoks loodi teine Drive Maps reegel kettatähega G:, kuid see rakendati ainult neile kahele kasutajale (GPO1 ja GPO2), kellel on kaustale ka NTFS-juurdepääsuõigus. Item-level targeting ja peitmisvaliku abil jälgiti, et ketast G: ei kuvataks kasutajatele, kellel selleks õigust pole.

![Ekraanipilt](images/img_20.jpg)

Joonis 20. Kettamäärangu (Drive Maps) reegel kausta Share2 ühendamiseks kettana G: ainult õigustatud kasutajatele, koos peitmisvalikuga teiste kasutajate jaoks.

Toimingu Update ja valikuga "Hide this drive" kinnitati, et ligipääsuõiguseta kasutaja arvutis ketast G: enam ei kuvata — arvutis näidatakse jätkuvalt ainult ketast Share1 (Z:), samal ajal kui ketas Share2 jääb sellele kasutajale nähtamatuks ja kasutamatuks.

![Ekraanipilt](images/img_21.jpg)

Joonis 21. Kinnitus, et kettale Share2 ligipääsuõiguseta kasutajal ei ole enam võrguketast G: näha ega kasutatav.

## 10. RAKENDUSTE JA VEEBIBRAUSERI SEADETE PIIRAMINE GRUPIPOLIITIKAGA

Kliendiarvutisse VM11 paigaldati brauserid Firefox ja Google Chrome. Seejärel rakendati tarkvara piirangute grupipoliitika (Software Restriction Policies) abil keelatud rakenduste loend, kuhu lisati failid firefox.exe, mspaint.exe ja chrome.exe. Pärast poliitika rakendumist ei olnud nende rakenduste käivitamine kliendiarvutis enam võimalik.

![Ekraanipilt](images/img_22.jpg)

Joonis 22. Grupipoliitikaga (Software Restriction Policies) määratud keelatud rakenduste loend (firefox.exe, mspaint.exe, chrome.exe) ning tulemus, kus rakenduse käivitamine on blokeeritud.

Lisaks piirati grupipoliitikaga Google Chrome'i käivitumisel avatavat veebilehte (Action on startup → Open a list of URLs), mille tulemusena avab Chrome käivitumisel eelnevalt määratud veebiaadressi.

![Ekraanipilt](images/img_23.jpg)

Joonis 23. Grupipoliitikaga määratud Google Chrome brauseri käivitumisel avatav veebileht.

## 11. KONTO- JA JUHTPANEELI TURVAPIIRANGUD

Kohaliku turvapoliitika (Local Security Policy) sättega Accounts: Guest account status keelati külaliskonto kasutamine, mis on üldtunnustatud turvapraktika — kasutamata ja piiramata õigustega kontod kujutavad endast täiendavat turvariski.

![Ekraanipilt](images/img_24.jpg)

Joonis 24. Külaliskonto (Guest account) oleku seadmine keelatuks kohaliku turvapoliitika kaudu.

Ühele valitud kasutajale rakendati grupipoliitika säte Prohibit access to Control Panel and PC settings, mille tulemusena ei saa see kasutaja juhtpaneeli ega arvuti sätteid üldse avada.

![Ekraanipilt](images/img_25.jpg)

Joonis 25. Valitud kasutajale juhtpaneelile (Control Panel) ja arvuti sätetele juurdepääsu täielik keelamine grupipoliitikaga.

Teisele valitud kasutajale rakendati piiravam, kuid mitte täielikult blokeeriv säte Show only specified Control Panel items, kuhu lubatud elementide loendisse lisati ainult Microsoft.Mouse, Microsoft.Keyboard, Microsoft.Language ja Microsoft.Display. Selle tulemusena näeb kasutaja juhtpaneelis ainult hiire, klaviatuuri, keele ja kuva seadeid, kõik muud juhtpaneeli elemendid on peidetud.

![Ekraanipilt](images/img_26.jpg)

Joonis 26. Valitud kasutaja jaoks juhtpaneeli kuvatavate elementide piiramine ainult hiire, klaviatuuri, keele ja kuva sätetega.

## KOKKUVÕTE

Praktilise töö käigus ehitati üles toimiv Windows Serveril põhinev domeenikeskkond ning liideti sellega Windows 11 kliendiarvuti. Rakendati Active Directory domeeniteenuse, DHCP- ja DNS-serveri rollid, loodi organisatsiooniüksus koos kasutajate ja turvagruppidega ning seadistati kettakvoodiga jagatud kettaruum diferentseeritud NTFS-õigustega. Testimine kinnitas, et loodud kasutajad ja grupid saavad ligipääsu ainult neile ettenähtud ressurssidele ning et nii jagamis- kui ka NTFS-tasandi õigused rakenduvad koosmõjus korrektselt.

Töö teises pooles rakendati grupipoliitikaid parooli- ja kontoreeglite jõustamiseks (miinimumpikkus, ajalugu, keerukusnõuded), töölaua ja kasutajaliidese piiramiseks (taustapilt, prügikasti ikooni ja väljalogimisvõimaluse eemaldamine), teise ketta jagatud ressursside automaatseks jaotamiseks kasutajarühmade kaupa grupipoliitika skriptide (Drive Maps) abil, valitud rakenduste ja veebibrauseri kasutuse piiramiseks ning külaliskonto ja juhtpaneeli juurdepääsu turvaliseks konfigureerimiseks.

Töö käigus tuli lahendada ka mõningaid praktilisi probleeme — näiteks selgus, et NTFS-i pärandõiguste tõttu ebaõnnestus kasutajal ilma kirjutusõiguseta objektide loomine kausta juurtasandil ("Destination Folder Access Denied"), mis kinnitas õiguste korrektset rakendumist. Samuti tuli item-level targeting'u abil eraldi kontrollida, et grupipoliitikaga jaotatud võrgukettad kuvataks ainult neile kasutajatele, kellel on vastavale ressursile ka tegelik juurdepääsuõigus.

Kokkuvõttes said töö eesmärgid täidetud: valmis ehitati toimiv, mitmetasandiliste õiguste ja grupipoliitikatega hallatav domeenikeskkond, mis demonstreerib põhilisi Windows Serveri administreerimise oskusi — kasutajate ja gruppide haldust, jagatud ressursside ja NTFS-õiguste seadistamist ning grupipoliitikate kaudu tööjaamade tsentraliseeritud haldamist.
