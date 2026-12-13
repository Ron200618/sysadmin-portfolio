# PowerShell: failid ja kaustad

## SISSEJUHATUS

Töö eesmärk on tutvuda PowerShelli käskudega, millega hallatakse kaustu ja faile, ning koostada lihtsad skriptid süsteemi kuupäeva, kellaaja ja failide sisu käsitlemiseks. Ülesanded täideti 07.10.2026 Windowsi PowerShellis administraatori õigustega.

Töö koosneb kahest peatükist. Esimeses käsitletakse kaustade ja failide haldamist (ülesanded 1–23), teises kuupäeva ja kellaaja ning failide sisu käsitlemise skripte. Tulemused on esitatud ekraani piltidena.

### 1. KAUSTADE JA FAILIDE HALDAMINE

Ülesanded täideti kaustades C:\PS-test ja C:\PS-repeat. Töös kasutatud käsud on kokku võetud tabelis 1.

Tabel 1. Töös kasutatud PowerShelli käsud

| Käsk | Otstarve |
| --- | --- |
| New-Item | Loob kausta (-ItemType Directory) või faili (-ItemType File) |
| Set-Content | Kirjutab faili sisu (olemasoleva sisu kirjutatakse üle) |
| Add-Content | Lisab sisu faili lõppu |
| Get-Content | Kuvab faili sisu |
| Clear-Content | Tühjendab faili sisu |
| Copy-Item | Kopeerib faile või kaustu (-Recurse koos alamkaustadega) |
| Move-Item | Teisaldab faile või kaustu |
| Rename-Item | Nimetab faili või kausta ümber |
| Remove-Item | Kustutab faile või kaustu |
| Get-ChildItem<br>Test-Path | Kuvab kausta sisu (-Recurse koos alamkaustadega) Kontrollib, kas fail või kaust on olemas |

Tee-Object Kuvab tulemuse ekraanil ja salvestab selle faili Get-Date, Set-Date Kuvab või seab süsteemi kuupäeva ja kellaaja

#### 1.1. Kaustade ja failide loomine

Kaust PS-test loodi käsuga New-Item, selle sisse loodi kaustad one ja two ning kausta one failid A.txt, D.txt ja G.txt (joonis 1).

![Ekraanipilt](images/img_01.png)![Ekraanipilt](images/img_02.png)

![Ekraanipilt](images/img_03.png)4

![Ekraanipilt](images/img_04.png)

Joonis 1. Kaustade ja failide loomine (ülesanded 1–4)

#### 1.2. Kopeerimine, teisaldamine ja ümbernimetamine

Kaust one kopeeriti kausta two ning failid kopeeriti kaustadesse two ja PS-test. Seejärel teisaldati kaust two\one kausta C:\PS-test\one. Kuna sihtkaust oli juba olemas, tekkis kaust one\one, mis nimetati ümber three-ks, ning selle failid said uued nimed B, E ja H (joonis 2).

![Ekraanipilt](images/img_05.png)![Ekraanipilt](images/img_06.png)![Ekraanipilt](images/img_07.png)![Ekraanipilt](images/img_08.png)

![Ekraanipilt](images/img_09.png)

Joonis 2. Kopeerimine, teisaldamine ja ümbernimetamine (ülesanded 5–9) 1.3. Loetelu ja olemasolu kontroll

Kõik .txt failid kuvati ja salvestati faili list.txt käsuga Tee-Object. Käsuga Test-Path kontrolliti, kas kaust four ja fail four\X.txt on olemas, ning puudumise korral loodi need (joonis 3).

![Ekraanipilt](images/img_10.png)![Ekraanipilt](images/img_11.png)

![Ekraanipilt](images/img_12.png)

Joonis 3. Failide loetelu ning kausta ja faili olemasolu kontroll (ülesanded 10–12) 1.4. Kordusharjutus

Kausta PS-test sisu kustutati käsuga Remove-Item. Seejärel loodi kaust PS-repeat ning selle sisse kaustad alpha ja beta ning failid X.txt, Y.txt ja Z.txt (joonis 4).

![Ekraanipilt](images/img_13.png)

![Ekraanipilt](images/img_14.png)

![Ekraanipilt](images/img_15.png)![Ekraanipilt](images/img_16.png)

Joonis 4. Kausta sisu kustutamine ning kaustade ja failide loomine (ülesanded 13–15)

Kopeerimine, teisaldamine ja ümbernimetamine tehti sama põhimõtte järgi: kaust alpha muutus kaustaks alpha\gamma ning failid nimetati ümber M, N ja O (joonis 5).

![Ekraanipilt](images/img_17.png)![Ekraanipilt](images/img_18.png)![Ekraanipilt](images/img_19.png)![Ekraanipilt](images/img_20.png)

![Ekraanipilt](images/img_21.png)

Joonis 5. Kopeerimine, teisaldamine ja ümbernimetamine (ülesanded 16–20) 6

Failide loetelu salvestati faili list2.txt ning kontrolliti kausta delta ja faili delta\Q.txt olemasolu (joonis 6).

![Ekraanipilt](images/img_22.png)![Ekraanipilt](images/img_23.png)

![Ekraanipilt](images/img_24.png)

Joonis 6. Loetelu salvestamine ning kausta ja faili kontroll (ülesanded 21–23) 7

### 2. SKRIPTID

#### 2.1. Ettevalmistus

Skriptid salvestati kausta C:\PS-skriptid. Skriptide käivitamiseks lubati käsuga Set-ExecutionPolicy režiim Bypass ainult selle PowerShelli akna jaoks (joonis 7).

![Ekraanipilt](images/img_25.png)

![Ekraanipilt](images/img_26.png)

![Ekraanipilt](images/img_27.png)Joonis 7. Skriptide kausta loomine ja käivitamise lubamine

#### 2.2. Süsteemi kuupäev ja kellaaeg

Skriptid show_date.ps1, show_time.ps1 ja show_datetime.ps1 kuvavad käsuga Get-Date süsteemi kuupäeva kujul dd.MM.yyyy, kellaaja kujul HH:mm:ss ning mõlemad korraga (joonis 8).

![Ekraanipilt](images/img_28.png)![Ekraanipilt](images/img_29.png)![Ekraanipilt](images/img_30.png)Joonis 8. Kuupäeva ja kellaaja kuvamine

#### 2.3. Failide loomine ja lugemine

Skript create_txt.ps1 loob faili info.txt ja lisab sinna rea „See on testfail“, read_txt.ps1 kuvab faili sisu. Skriptid create_xml.ps1 ja create_csv_html.ps1 loovad failid data.xml, data.csv ja data.html (joonis 9). Kuna ketas D: ei võimaldanud kirjutamist (Access denied), kasutati ülesandes märgitud kausta D:\temp\test asemel kausta C:\temp\test.

![Ekraanipilt](images/img_31.png)

![Ekraanipilt](images/img_32.png)

![Ekraanipilt](images/img_33.png)![Ekraanipilt](images/img_34.png)![Ekraanipilt](images/img_35.png)

![Ekraanipilt](images/img_36.png)Joonis 9. Failide loomine ja lugemine

#### 2.4. Faili sisu tühjendamine ja lisamine

Skript clear_txt.ps1 tühjendab faili sisu käsuga Clear-Content ja append_txt.ps1 lisab faili lõppu rea „Lisaandmed“ käsuga Add-Content (joonis 10).

![Ekraanipilt](images/img_37.png)![Ekraanipilt](images/img_38.png)Joonis 10. Faili sisu tühjendamine ja lisamine

#### 2.5. Süsteemi aja seadmine

Skriptid set_date.ps1 ja set_time.ps1 seavad süsteemi kuupäevaks 01.01.2030 ja kellaajaks 10:00. Käsk Set-Date nõuab administraatori õigusi. Enne käivitamist kontrolliti toimingut parameetriga -WhatIf, mis kuvab kavandatava muudatuse ilma seda tegemata (joonis 11).

![Ekraanipilt](images/img_39.png)9

![Ekraanipilt](images/img_40.png)![Ekraanipilt](images/img_41.png)

Joonis 11. Skriptide set_date.ps1 ja set_time.ps1 loomine, kontroll ja käivitamine 10

## KOKKUVÕTE

Töö eesmärk oli tutvuda PowerShelli käskudega kaustade ja failide haldamiseks ning koostada skriptid süsteemi kuupäeva, kellaaja ja failide sisu käsitlemiseks. Eesmärk täideti: ülesanded 1–23 tehti kaustades C:\PS-test ja C:\PS-repeat ning koostati 11 skripti.

Töö käigus loodi, kopeeriti, teisaldati, nimetati ümber ja kustutati kaustu ning faile, salvestati failide loetelu tekstifaili ning kontrolliti kaustade ja failide olemasolu käsuga Test-Path. Skriptidega kuvati süsteemi kuupäev ja kellaaeg, loodi tekst-, XML-, CSV- ja HTML-faile ning tühjendati ja täiendati faili sisu.

Töö käigus ilmnes kolm olulist asja. Käsk Move-Item teisaldab kausta olemasoleva sihtkausta sisse (one\one). Kettale kirjutamiseks on vaja vastavaid õigusi: ketas D: ei võimaldanud kirjutamist, mistõttu kasutati kausta C:\temp\test. Käsk Set-Date nõuab administraatori õigusi ning süsteemi aja muutmisel tuleb pärast testimist õige aeg taastada. Omandatud oskused on vajalikud IT-süsteemide haldamisel ja korduvate tegevuste automatiseerimisel.

## KASUTATUD ALLIKAD

Tallinna_Tehnoloogiakolledzi_kirjalike_tööde_juhend

Kirje tüüp Manus

Lisamise aeg 7.10.2026, 13:36:18

Muudetud 7.10.2026, 13:36:18

PowerShell - Failid ja kaustad

Kirje tüüp Manus

Lisamise aeg 7.10.2026, 13:37:54

Muudetud 7.10.2026, 13:37:54
