# Hortensia OÜ IT-taristu

## SISSEJUHATUS

Hortensia OÜ korraldab ettevõtetele ja eraisikutele koolitusi ning praktilisi töötubasid. Ettevõttes töötab 18 inimest: üks võrguadministraator, üks direktor, neli koolituskoordinaatorit ja 12 koolitajat. Ettevõtte kontoris kasutatakse administraatorite, koolituskoordinaatorite ja koolitajate tööarvuteid ning igapäevane töö, koolituste korraldus ja suhtlus klientidega eeldavad töökindlat IT-taristut.

IT-taristu peab lahendama mitu ettevõtte vajadust. Uute arvutite lisamisel peavad vajalikud võrguseadistused rakenduma automaatselt. Koolituste algusajad, registreerimised ja süsteemides salvestatavad ajatemplid peavad olema täpsed, mistõttu peavad kõigi tööarvutite ja serveri kellad olema automaatselt kooskõlas. Ettevõtte koduleht peab olema kättesaadav aadressil http://www.hortensia.techno ning seal kuvatakse ettevõtte tutvustus, koolituste kirjeldused, koolitajate tutvustused ja kontaktandmed. Külastajad saavad saata koolituspäringuid veebivormi kaudu aadressile info@hortensia.techno. Lisaks peab veebilehel olema kliendikontoga sisselogimise võimalus, mille järel kuvatakse kliendile talle mõeldud koolitusmaterjalide või koolitusinfo näidis. Sisselogimata kasutajale see leht kättesaadav ei ole.

Töö eesmärk on kavandada ja luua virtuaalkeskkonnas Hortensia OÜ vajadustele vastav IT-taristu lahendus.

Praktiline osa teostatakse kooli arvutiklassis virtuaalkeskkonnas, kasutades vähemalt kahte serveri virtuaalmasinat, ühte Windowsi klienti ja ühte Linuxi klienti. Virtualiseerimiseks kasutati virtualiseerimistarkvara VirtualBox.

### 1. TEOREETILINE OSA

#### 1.1. Ettevõtte kirjeldus ja vajaduste analüüs

#### 1.1.1. Ettevõtte tegevus

Hortensia OÜ tegevusvaldkond on koolituste ja töötubade korraldamine. Ettevõte korraldab ettevõtetele ja eraisikutele erinevaid koolitusi ning praktilisi töötubasid. Ettevõtte kontoris kasutatakse administraatori, koolituskoordinaatorite ja koolitajate tööarvuteid.

Kliendid on ettevõtted ja eraisikud, kes registreeruvad koolitustele ja töötubadele ning saadavad koolituspäringuid ettevõtte kodulehe kaudu. Koolituste täpsemad valdkonnad ega kontori asukoht ei mõjuta IT-taristu lahendust, mistõttu neid töös ei täpsustata.

#### 1.1.2. Töötajad ja nende tööülesanded

Hortensia OÜ-s töötab kokku 18 inimest. Töötajate arv, tööülesanded ja IT-vajadused on esitatud tabelis 1.

Tabel 1. Hortensia OÜ töötajad ja nende tööülesanded

| Roll | Arv | Tööülesanded | IT-vajadused |
| --- | --- | --- | --- |
| Võrguadministraator |  | Serverite, võrgu ja teenuste paigaldamine, seadistamine ja haldus; kasutajakontode<br>haldus, turve ja varundus. | Administraatoriõigustega ligipääs serveritele ja<br>haldustööriistadele; ligipääs teenuste logidele. |
| Direktor |  | Ettevõtte juhtimine, aruandlus ja suhtlus klientidega. | Tööarvuti, e-post, ettevõtte koduleht ja täpne kellaaeg. |
| Koolituskoordinaator |  | Koolituste ajakavade<br>koostamine, registreerimiste haldus ja koolituspäringutele vastamine. | Tööarvuti, juurdepääs<br>postkastile<br>info@hortensia.techno,<br>koduleht ja täpne kellaaeg. |

Koolitaja 12 Koolituste ja töötubade läbiviimine ning

koolitusmaterjalide

ettevalmistamine.

Kokku 18

#### 1.1.3. Töötajate igapäevased IT-ressursid

Tööarvuti, koduleht, e-post ja täpne kellaaeg koolituste algusaegade jaoks.

Töötajad vajavad igapäevaselt tööarvutit, mis saab võrguseadistuse automaatselt, nimelahendust ettevõtte teenuste kasutamiseks, täpset kellaaega, ligipääsu ettevõtte kodulehele ja e-postile. Kliendid kasutavad kodulehte koolituspäringu saatmiseks ja

kliendikontoga sisselogimiseks. Ühist failikausta ja tsentraalset kasutajahaldust selles lahenduses ei kasutata.

#### 1.1.4. IT-taristuga lahendatavad probleemid

IT-taristu abil tuleb lahendada järgmised probleemid:

– uute arvutite võrguseadistus peab rakenduma automaatselt (DHCP);

– koolituste algusajad, registreerimised ja süsteemides salvestatavad ajatemplid peavad olema täpsed, mistõttu peavad kõigi tööarvutite ja serveri kellad olema automaatselt kooskõlas (NTP);

– ettevõtte koduleht peab olema kättesaadav aadressil www.hortensia.techno (DNS ja veebiteenus);

– veebivormi kaudu saadetud koolituspäringud peavad jõudma aadressile info@hortensia.techno (postiteenus);

– kliendid peavad saama sisse logida ja nägema neile mõeldud materjale, sisselogimata kasutajad aga mitte (autentimine ja autoriseerimine).

Lisaks tuleb serverit kaitsta lubamatu võrgujuurdepääsu eest, mistõttu lubatakse ainult teenuste toimimiseks vajalikud pordid. Failide jagamine ja tsentraalne kasutajahaldus ei kuulu töö ulatusse.

#### 1.1.5. Vajalikud teenused

Hortensia OÜ jaoks vajalikud teenused ja nende põhjendused on esitatud tabelis 2. Tabel 2. Hortensia OÜ jaoks vajalikud teenused

| Teenus | Põhjendus |
| --- | --- |
| DHCP | Uute arvutite võrguseadistus (IP-aadress, alamvõrgumask, võrguvärav ja DNS-server) rakendub automaatselt. |
| DNS | Aadress www.hortensia.techno ja serverite nimed lahenevad IP aadressideks. |
| Veebiteenus | Ettevõtte koduleht, koolituspäringu veebivorm ja kliendikontoga sisselogimine. |
| NTP | Kõigi tööarvutite ja serveri kellaaeg on täpne ja ühtne. |
| Postiteenus | Veebivormi päringud jõuavad ettevõtte postkasti<br>info@hortensia.techno. |

| Teenus | Põhjendus |
| --- | --- |
| Autentimine ja<br>kasutajahaldus | Kliendikontode autentimine veebilehel: kasutajanimi ja parooli räsi hoitakse andmebaasis ning sisselogimist kontrollib veebirakendus. Tsentraalset kasutajahaldust (Active Directory, LDAP) ühe veebirakenduse ja 18 töötaja jaoks ei kasutata. |

#### 1.1.6. Kaitset vajavad andmed ja ressursid

Kaitset vajavad järgmised andmed ja ressursid:

– kliendikontode andmed (kasutajanimed ja paroolide räsid andmebaasis): juurdepääs on ainult administraatoril ja veebirakendusel;

– klientide päringud (postkast info@hortensia.techno): juurdepääs on administraatoril ja koolituskoordinaatoritel;

– koolitusmaterjalid (kliendileht): juurdepääs on sisselogitud kliendil, külastajal juurdepääsu ei ole;

– administraatorikontod ja serverite seadistusfailid: juurdepääs on ainult administraatoril. 1.2. Esialgne tehniline lahendus

Vajaduste analüüsi põhjal koostatakse Hortensia OÜ jaoks esialgne tehniline lahendus, mis hõlmab serverid, klientarvutid ja neil töötavad teenused.

Lahendus koosneb kahest serverist ja kahest klientarvutist, mis asuvad ühes sisevõrgus 192.168.10.0/24 (joonis 1, tabel 14). Linuxi server srv-linux (192.168.10.10) pakub nimeteenust (DNS), veebiteenust ja postiteenust. Windows Server (192.168.10.11) pakub DHCP- ja NTP-teenust. Windowsi ja Linuxi klient saavad võrguseadistuse DHCP kaudu, kasutavad Linuxi serveri nimeteenust ning sünkroniseerivad kellaaja Windows Serveri NTP-teenusest. Autentimine on lahendatud veebirakenduses andmebaasi abil.

#### 1.3. Operatsioonisüsteemide ja virtuaalmasinate valik

Serverite operatsioonisüsteemid valitakse ettevõtte vajadustest ja kavandatavatest teenustest lähtuvalt, mitte isiklikust eelistusest. Valik põhjendatakse iga serveri kohta eraldi.

Valitud on kombinatsioon Windows Server + Linux. Windows Server sobib DHCP- ja NTP-teenuse jaoks, sest mõlemad on Windowsi sisseehitatud osad ja neid hallatakse

graafiliste vahendite abil. Linuxi server sobib veebi-, posti- ja nimeteenuse jaoks, sest vajalik tarkvara on vabavaraline ja paigaldatav paketihalduriga.

#### 1.3.1. Server 1

Serveri 1 operatsioonisüsteemi valik on esitatud tabelis 3.

Tabel 3. Serveri 1 operatsioonisüsteemi valik

| Küsimus | Vastus |
| --- | --- |
| Serveri nimi | srv-linux |
| Operatsioonisüsteem ja versioon | Ubuntu Linux (väljaanne resolute, 26.04) |
| Pakutavad teenused | DNS (BIND 9), veebiteenus (Apache, PHP, MariaDB), postiteenus (Postfix, Dovecot) ja tulemüür (UFW). |
| Miks sobib ettevõtte vajadustega | Üks server teenindab nimelahendust, kodulehte ja postkasti; teenuste koormus on väike (18 töötajat ja üksikud kliendipäringud). |
| Operatsioonisüsteemi eelised | Vabavara; teenused paigaldatakse paketihalduriga apt; levinud ja hästi dokumenteeritud Apache, PHP ja MariaDB kombinatsioon; väike ressursivajadus. |
| Kaalutud alternatiivid ja miks neid ei valitud | Windows Server (IIS, Windowsi DNS) oleks nõudnud rohkem ressursse ja litsentsi; teine Linuxi distributsioon (nt Debian) oleks sobinud samuti, kuid Ubuntu on laialt kasutatav ja hästi dokumenteeritud. |

Ressursid (protsessor, mälu, salvestusruum)

#### 1.3.2. Server 2

Virtuaalmasin on loodud VirtualBoxis; väikese koormuse tõttu piisab teenustele väiksest protsessori-, mälu- ja ketaseraldusest.

Serveri 2 operatsioonisüsteemi valik on esitatud tabelis 4.

Tabel 4. Serveri 2 operatsioonisüsteemi valik

| Küsimus | Vastus |
| --- | --- |
| Serveri nimi | WIN-Q9OAN8T2Q5R (virtuaalmasin Ron-Henri-Windows Server) |
| Operatsioonisüsteem ja versioon | Windows Server 2025 |
| Pakutavad teenused | DHCP (DHCP Server roll) ja NTP (Windows Time teenus). |
| Miks sobib ettevõtte vajadustega | DHCP jagab klientidele võrguseadistuse automaatselt ja NTP hoiab kõigi arvutite kellaaja ühtsena. |
| Operatsioonisüsteemi eelised | DHCP-roll on Windows Serveri osa ja seda hallatakse graafilises DHCP-konsoolis; Windows Time teenus on operatsioonisüsteemi sisseehitatud NTP-server ja -klient. |

| Küsimus | Vastus |
| --- | --- |
| Kaalutud alternatiivid ja miks neid ei valitud | DHCP ja NTP oleks saanud paigaldada ka Linuxi serverisse (nt dnsmasq ja chrony), kuid need nõuavad seadistamist tekstifailides; Windows Server võimaldab graafilist haldust ja katab töö nõutud Windowsi serveri osa. |
| Ressursid (protsessor, mälu, salvestusruum) | Virtuaalmasin on loodud VirtualBoxis; DHCP- ja NTP teenus vajavad vähe ressursse. |

#### 1.3.3. Klientarvutid

Teenuste testimiseks kasutatakse üht Windowsi ja üht Linuxi klientarvutit (tabel 5). Tabel 5. Klientarvutid

| Klient | Operatsioonisüsteem | Ülesanne |
| --- | --- | --- |
| Windowsi klient | Windows 11 | Teenuste testimine kasutaja vaatenurgast Windowsist |
| Linuxi klient | Ubuntu Linux (Ubuntu Desktop) | Teenuste testimine kasutaja vaatenurgast Linuxist |

#### 1.4. Taristuteenuste valik

Iga valitud teenuse kohta vastatakse samadele küsimustele: teenuse eesmärk, vajadus, lahendatavad probleemid, seos OSI mudeliga, kasutajad ja kasutajagrupid, õigused, server, tarkvara ning seos teiste teenustega. OSI mudeli puhul määratakse teenuse jaoks kõige olulisem kiht ja valik põhjendatakse lühidalt.

#### 1.4.1. DHCP

DHCP-teenuse analüüs on esitatud tabelis 6.

Tabel 6. DHCP-teenuse analüüs

| Küsimus | Vastus |
| --- | --- |
| Teenuse eesmärk | Jagada võrku ühendatud klientarvutitele automaatselt IP aadress, alamvõrgumask, võrguvärav ja DNS-server. |
| Miks ettevõte seda teenust vajab | Uute arvutite lisamisel peavad vajalikud võrguseadistused rakenduma automaatselt. |
| Lahendatavad probleemid | Kaotab vajaduse seadistada igal tööarvutil võrk käsitsi ning väldib aadresside kordumist ja seadistusvigu. |
| OSI mudeli kiht ja põhjendus | Rakenduskiht (7). DHCP on rakenduskihi protokoll, mis kasutab UDP-d (pordid 67 ja 68) (Droms, 1997). |
| Kasutajad ja süsteemid | Windowsi ja Linuxi klientarvutid; teenust haldab võrguadministraator. |

| Küsimus | Vastus |
| --- | --- |
| Vajalikud kasutajagrupid | Administraatorid (teenuse haldus); klientarvutid ei vaja kasutajagruppe. |
| Õigused ja piirangud | Teenust seadistab ainult administraator. Aadressid jagatakse vahemikust 192.168.10.100–192.168.10.200, serverid asuvad vahemikust väljaspool. |
| Server, kus teenus töötab | Windows Server (WIN-Q9OAN8T2Q5R, 192.168.10.11). |
| Tarkvara ja valiku põhjendus | Windows Serveri DHCP Server roll. Valik: roll kuulub operatsioonisüsteemi juurde ja seda hallatakse graafilise konsooliga. |
| Seos teiste teenustega | DNS: kliendid saavad DHCP kaudu DNS-serveri aadressi 192.168.10.10. NTP töötab samas serveris. |

#### 1.4.2. DNS

DNS-teenuse analüüs on esitatud tabelis 7.

Tabel 7. DNS-teenuse analüüs

| Küsimus | Vastus |
| --- | --- |
| Teenuse eesmärk | Lahendada nimed (www.hortensia.techno, serverite nimed) IP-aadressideks. |
| Miks ettevõte seda teenust vajab | Ettevõtte koduleht peab olema kättesaadav aadressil http:// www.hortensia.techno ning veebilehe avamine URL-i kaudu on kohustuslik. |
| Lahendatavad probleemid | Kasutajad pääsevad kodulehele ja postiserverile nime, mitte IP-aadressi järgi; nimede muutmine toimub ühes kohas. |
| OSI mudeli kiht ja põhjendus | Rakenduskiht (7). DNS on rakenduskihi protokoll (UDP ja TCP port 53) (Mockapetris, 1987). |
| Kasutajad ja süsteemid | Kõik klientarvutid ja serverid; teenust haldab<br>võrguadministraator. |
| Vajalikud kasutajagrupid | Administraatorid (tsooni haldus); kliendid kasutavad teenust ilma kontota. |

Õigused ja piirangud Nimepäringud on lubatud võrgu arvutitele; nimeteenuse seadistust muudab ainult administraator.

Server, kus teenus töötab Linuxi server srv-linux (192.168.10.10).

Tarkvara ja valiku põhjendus BIND 9 (teenus named) (Internet Systems Consortium, s.a.). Valik: levinud vabavaraline nimeserver, mida saab

paigaldada Linuxi pakettidest.

Seos teiste teenustega DHCP jagab klientidele selle serveri aadressi; veebi- ja postiteenus kasutavad samu nimesid (www, post).

#### 1.4.3. Veebiteenus

Veebiteenuse analüüs on esitatud tabelis 8.

Tabel 8. Veebiteenuse analüüs

| Küsimus | Vastus |
| --- | --- |
| Teenuse eesmärk | Kuvada ettevõtte koduleht ning pakkuda koolituspäringu vormi ja kliendikontoga sisselogimist. |
| Miks ettevõte seda teenust vajab | Veebilehel kuvatakse ettevõtte tutvustus, koolituste kirjeldused, koolitajate tutvustused ja kontaktandmed, lisaks on koolituspäringu veebivorm ja kliendikontoga sisselogimine. |
| Lahendatavad probleemid | Ettevõte on klientidele nähtav ning päringud ja<br>kliendimaterjalid jõuavad kasutajateni veebi kaudu. |
| OSI mudeli kiht ja põhjendus | Rakenduskiht (7). Veebiteenus kasutab HTTP-protokolli (TCP port 80) (Fielding & Reschke, 2014). |
| Kasutajad ja süsteemid | Külastajad (avalikud lehed), kliendid (kliendileht) ja administraator (haldus). |
| Vajalikud kasutajagrupid | Kliendid (veebilehe kontod) ja administraatorid. |

Õigused ja piirangud Sisselogimata kasutaja ei pääse kliendilehele: päring suunatakse sisselogimislehele. Veebikataloogi omanik on

kasutaja www-data.

Server, kus teenus töötab Linuxi server srv-linux (192.168.10.10).

Tarkvara ja valiku põhjendus Apache HTTP Server, PHP ja MariaDB (Apache Software Foundation, s.a.). Valik: levinud vabavaraline

kombinatsioon, mille paigaldus on lihtne ning PHP toetab

sessioone ja paroolide räsimist.

Seos teiste teenustega DNS (nimi www.hortensia.techno), postiteenus (veebivorm saadab kirja), autentimine (kliendikontod andmebaasis).

#### 1.4.4. NTP

NTP-teenuse analüüs on esitatud tabelis 9.

Tabel 9. NTP-teenuse analüüs

| Küsimus | Vastus |
| --- | --- |
| Teenuse eesmärk | Hoida kõigi serverite ja klientarvutite kellaaeg ühtne ja täpne. |
| Miks ettevõte seda teenust vajab | Koolituste algusajad, registreerimised ja süsteemides salvestatavad ajatemplid peavad olema täpsed ning kõigi tööarvutite ja serveri kellad automaatselt kooskõlas. |
| Lahendatavad probleemid | Koolituste algusajad, registreerimised ja logide ajatemplid on kõigis süsteemides kooskõlas. |
| OSI mudeli kiht ja põhjendus | Rakenduskiht (7). NTP töötab UDP kaudu (port 123) (Mills et al., 2010). |

Kasutajad ja süsteemid Windowsi ja Linuxi klientarvutid sünkroniseerivad kellaaega Windows Serverist; Linuxi serveri ajasünkroniseerimine on

samuti aktiivne. Teenust haldab võrguadministraator.

| Küsimus | Vastus |
| --- | --- |
| Vajalikud kasutajagrupid | Administraatorid; klientarvutid ei vaja kasutajagruppe. |
| Õigused ja piirangud | Ajateenuse seadistust muudab ainult administraator; kliendid saadavad ainult ajapäringuid (UDP 123). |
| Server, kus teenus töötab | Windows Server (192.168.10.11) on klientide kellaajaallikas. |
| Tarkvara ja valiku põhjendus | Windows Time teenus (W32Time) serveris ja Windowsi kliendis (Microsoft, s.a.), chrony Linuxi kliendis. Valik: W32Time on Windowsi sisseehitatud ja chrony on Linuxi levinud NTP-klient. |
| Seos teiste teenustega | DHCP töötab samas serveris; kliendid leiavad ajaserveri IP aadressi järgi. |

#### 1.4.5. Postiteenus

Postiteenuse analüüs on esitatud tabelis 10.

Tabel 10. Postiteenuse analüüs

| Küsimus | Vastus |
| --- | --- |
| Teenuse eesmärk | Võtta vastu ja säilitada veebivormi kaudu saadetud koolituspäringud postkastis info@hortensia.techno. |
| Miks ettevõte seda teenust vajab | Veebivormi kaudu saadetud koolituspäringud peavad tegelikult jõudma postiserveri kaudu postkasti<br>info@hortensia.techno; lihtne mailto-link ei ole kehtiv lahendus. |
| Lahendatavad probleemid | Päringud ei lähe kaduma: kiri jõuab serveri postkasti ja on loetav IMAP-kliendiga. |
| OSI mudeli kiht ja põhjendus | Rakenduskiht (7). Kirjad edastab SMTP (TCP port 25) ja postkasti loeb IMAP (TCP port 143) (Crispin, 2003; Klensin, 2008). |
| Kasutajad ja süsteemid | Veebiserver (kirja saatja), postkasti kasutaja info, koolituskoordinaatorid ja administraator (lugejad). |
| Vajalikud kasutajagrupid | Administraatorid ja koolituskoordinaatorid. |
| Õigused ja piirangud<br>Server, kus teenus töötab | Laborikeskkonnas piisab kohalikust postiedastusest, kirju ei saadeta internetti. Postfix võtab vastu kirju domeenile hortensia.techno ning edastab kirju võrgust 192.168.10.0/24. Postkasti kirjad on loetavad ainult kasutajale info.<br>Linuxi server srv-linux (192.168.10.10), postiserveri nimi post.hortensia.techno. |
| Tarkvara ja valiku põhjendus Seos teiste teenustega | Postfix (SMTP) ja Dovecot (IMAP) (Postfix, s.a.; Dovecot, s.a.), postkasti vorming Maildir. Valik: laialt kasutatud ja hästi dokumenteeritud, kerge seadistada.<br>Veebiteenus saadab kirja PHP funktsiooniga mail(); DNS lahendab nime post.hortensia.techno; tulemüür lubab pordid 25 ja 143. |

#### 1.4.6. Autentimisteenus

Autentimisteenuse analüüs on esitatud tabelis 11.

Tabel 11. Autentimisteenuse analüüs

| Küsimus | Vastus |
| --- | --- |
| Teenuse eesmärk | Kontrollida veebilehe klientide identiteeti sisselogimisel ja lubada juurdepääs ainult kehtivatele kasutajatele. |
| Miks ettevõte seda teenust vajab | Kliendid peavad nägema neile mõeldud koolitusmaterjale, sisselogimata külastajad aga mitte. |
| Lahendatavad probleemid | Kliendi materjalid ei satu volitamata isikuteni ja paroolid ei ole andmebaasis avatekstina. |
| OSI mudeli kiht ja põhjendus | Rakenduskiht (7). Autentimine toimub veebirakenduses HTTP-sessioonide abil (Fielding & Reschke, 2014). |
| Kasutajad ja süsteemid | Kliendid (testkonto klient1) ja administraator. |
| Vajalikud kasutajagrupid | Kliendid (veebilehe kontod). |
| Õigused ja piirangud | Rakenduse andmebaasikasutajal on ainult õigused SELECT, INSERT ja UPDATE; sisselogimata kasutaja suunatakse lehele login.php. |

Server, kus teenus töötab Linuxi server srv-linux (192.168.10.10).

Tarkvara ja valiku põhjendus PHP (sessioonid, password_verify) ja MariaDB; paroolid hoitakse räsina (PHP Group, s.a.). Valik: lahendus ei vaja

eraldi kataloogiteenust ja sobib väikese klientide arvu jaoks.

Seos teiste teenustega Veebiteenus (sisselogimisleht), andmebaas MariaDB ja DNS (nimi www.hortensia.techno).

#### 1.5. Kasutajate ja kasutajagruppide plaan

Kasutajate ja gruppide õiguste määramisel lähtutakse vähimate õiguste põhimõttest: kasutajal on ainult need õigused, mis on tema tööülesannete täitmiseks vajalikud.

#### 1.5.1. Kasutajakontod ja kasutajagrupid

Planeeritud kasutajagrupid, nende liikmed ja ressursid on esitatud tabelis 12. Tabel 12. Hortensia OÜ kasutajagrupid

| Grupp | Kasutajad | Ressursid | Lubatud<br>tegevused | Keelatud<br>tegevused |
| --- | --- | --- | --- | --- |
| Administraatorid | võrguadministraat or | Serverid, teenuste seadistusfailid,<br>andmebaas ja<br>logid | Teenuste<br>paigaldamine ja<br>seadistamine,<br>kasutajakontode<br>haldus, logide<br>vaatamine,<br>varundamine | Administraatorikon to kasutamine<br>igapäevaseks e<br>posti ja veebi<br>sirvimiseks;<br>paroolide jagamine |

| Grupp | Kasutajad | Ressursid | Lubatud<br>tegevused | Keelatud<br>tegevused |
| --- | --- | --- | --- | --- |
| Juhtkond | 1 direktor | Avalik koduleht ja ettevõtte postkast info@hortensia.te chno | Kodulehe<br>vaatamine ja<br>postkasti lugemine | Serverite<br>seadistuste ja<br>andmebaasi<br>muutmine |
| Koolituskoordinaat orid | koolituskoordinaat orit | Avalik koduleht ja postkast<br>info@hortensia.te chno | Kodulehe<br>vaatamine,<br>koolituspäringute lugemine ja neile vastamine | Serverite<br>seadistuste,<br>kliendikontode ja andmebaasi<br>muutmine |
| Koolitajad | 12 koolitajat | Avalik koduleht | Kodulehe<br>vaatamine | Postkasti, serverite seadistuste ja<br>andmebaasi<br>kasutamine |
| Kliendid (veebilehe kontod) | Testkonto klient1 | Kliendi<br>koolitusmaterjalid e leht | Sisselogimine ja<br>oma materjalide<br>vaatamine | Teiste klientide<br>andmete ja<br>serverite<br>haldusliideste<br>kasutamine |

Teenuste jaoks planeeritakse järgmised kontod: Linuxi serveri administraator (ron), Windows Serveri administraator (Administrator), postkasti kasutaja info (info@hortensia.techno), veebirakenduse andmebaasikasutaja (kasutaja) ning kliendikontod veebilehel. Kliendikontode nimekonventsioon on väikeste tähtedega nimi koos järjekorranumbriga (nt klient1).

#### 1.5.2. Gruppide õiguste tabel

Gruppide juurdepääsuõigused ressurssidele on esitatud tabelis 13.

Tabel 13. Kasutajagruppide õigused

| Ressurss | Administraato rid | Juhtkond | Koordinaato rid | Koolitajad | Kliendid | Külastajad |
| --- | --- | --- | --- | --- | --- | --- |
| Serverite seadistusfailid ja andmebaas | Täielik | Keelatud | Keelatud | Keelatud | Keelatud | Keelatud |
| Avalik koduleht | Lugemine ja<br>haldus | Lugemine | Lugemine | Lugemine | Lugemine | Lugemine |
| Kliendi materjalide leht | Lugemine ja<br>haldus | Keelatud | Keelatud | Keelatud | Lugemine | Keelatud |
| Postkast<br>info@hortensia.techno | Lugemine ja<br>haldus | Lugemine | Lugemine ja vastamine | Keelatud | Ainult<br>saatmine<br>veebivormi kaudu | Ainult<br>saatmine<br>veebivormi<br>kaudu |

#### 1.6. Võrgutaristu planeerimine

#### 1.6.1. Võrguskeem

![Ekraanipilt](images/img_01.png)Joonis 1. Hortensia OÜ võrguskeem

#### 1.6.2. IP-aadresside plaan

Virtuaalmasinate nimed, ülesanded, operatsioonisüsteemid ja võrguseadistused on esitatud tabelis 14.

Tabel 14. IP-aadresside plaan

| VM nimi | Ülesanne | Operatsioonisüst eem | IP-aadress ja<br>alamvõrgumask | Võrguvärav ja DNS | Aadressi liik |
| --- | --- | --- | --- | --- | --- |
| srv-linux | Server 1: DNS,<br>veeb ja post | Ubuntu Linux | 192.168.10.10/24<br>(255.255.255.0) | 192.168.10.1;<br>192.168.10.10 | Staatiline |
| WIN<br>Q9OAN8T2Q5 R | Server 2: DHCP ja NTP | Windows Server | 192.168.10.11/24<br>(255.255.255.0) | 192.168.10.1;<br>192.168.10.10 | Staatiline |
| Windowsi<br>klient | Windowsi klient | Windows | 192.168.10.100/24 (255.255.255.0) | 192.168.10.1;<br>192.168.10.10 | Dünaamiline<br>(DHCP) |
| ubuntu | Linuxi klient | Ubuntu Linux | 192.168.10.101/24 (255.255.255.0) | 192.168.10.1;<br>192.168.10.10 | Dünaamiline<br>(DHCP) |

DHCP jagab klientidele aadresse vahemikust 192.168.10.100–192.168.10.200. Staatiliselt on määratud serverite aadressid 192.168.10.10 (Linuxi server) ja 192.168.10.11 (Windows Server), mis asuvad DHCP-vahemikust väljaspool. Võrguvärava aadress on 192.168.10.1.

#### 1.6.3. Ühendused ja teenuste jaotus

Windowsi ja Linuxi klient saavad võrguseadistuse DHCP-st (Windows Server, 192.168.10.11) ning kasutavad nimelahenduseks Linuxi serveri DNS-teenust (192.168.10.10). Koduleheni ja postiteenuseni jõutakse nimede www.hortensia.techno ja

post.hortensia.techno kaudu Linuxi serverisse (HTTP port 80, SMTP port 25, IMAP port 143). Kellaaja sünkroniseerivad kliendid Windows Serveri NTP-teenusest (UDP port 123). Teenused jagunevad kahe serveri vahel: Windows Server pakub DHCP- ja NTP-teenust, Linuxi server DNS-, veebi- ja postiteenust.

#### 1.6.4. Võrgulahenduse põhjendus

Valiti üks sisevõrk 192.168.10.0/24, sest ettevõttes on 18 töötajat ja DHCP-vahemikus on 101 aadressi, mis katab tööarvutite vajaduse. Serveritele määrati staatilised aadressid, et nende nimed ja teenused oleksid alati samal aadressil, ning klientidele jagatakse aadressid DHCP-ga, et uute arvutite lisamine ei vajaks käsitsi seadistamist. Lahendus on lihtne hallata ja sobib virtuaalkeskkonda.

### 2. PRAKTILINE OSA

Praktiline osa on tehtud kooli arvutiklassis virtuaalkeskkonnas. Kõik kuvatõmmised nummerdatakse joonistena, seotakse konkreetse tööetapiga ning varustatakse selgitusega, mis näitab, mida kuvatõmmisel kujutatakse, millist seadistust muudeti ja miks see oli vajalik.

#### 2.1. Virtuaalmasinate loomine

Virtualiseerimiseks kasutati tarkvara VirtualBox. Loodi neli virtuaalmasinat: Linuxi server srv-linux (Ubuntu Linux), Windows Server (virtuaalmasin Ron-Henri-Windows-Server, arvutinimi WIN-Q9OAN8T2Q5R), Windowsi klient ja Linuxi klient (Ubuntu Desktop). Kõik virtuaalmasinad ühendati samasse virtuaalvõrku, kus kasutatakse alamvõrku 192.168.10.0/24. Ressursid (protsessor, mälu ja ketas) määrati väikesed, sest ettevõttes on 18 töötajat ja teenuste koormus on väike.

#### 2.2. Serverite ja klientarvutite esmane seadistus

#### 2.2.1. Arvutinimed

Linuxi serverile seati nimi srv-linux käsuga hostnamectl ning faili /etc/hosts lisati aadressi 192.168.10.10 juurde nimed www.hortensia.techno, post.hortensia.techno ja hortensia.techno (joonis 2). Windows Serveri arvutinimi on WIN-Q9OAN8T2Q5R (joonis 7) ja Linuxi kliendi nimi on ubuntu.

![Ekraanipilt](images/img_02.png)Joonis 2. Linuxi serveri nime seadmine, pakettide uuendamine ja nimede lisamine faili / etc/hosts

#### 2.2.2. Võrguliidesed ja IP-aadressid

Serverite aadressid on 192.168.10.10 (Linuxi server) ja 192.168.10.11 (Windows Server). Klientarvutid saavad aadressi DHCP-st: Windowsi klient 192.168.10.100 ja Linuxi klient 192.168.10.101 (joonis 3). Klientide võrguvärav on 192.168.10.1 ja DNS-server 192.168.10.10.

![Ekraanipilt](images/img_03.png)

Joonis 3. Windowsi ja Linuxi kliendi DHCP kaudu saadud võrguseadistus

#### 2.2.3. Administraatorikontod

Linuxi serveris töötatakse administraatoriõigustega kasutajana ron, kes kasutab käsku sudo, ning Windows Serveris kasutatakse kontot Administrator. Linuxi kliendis kasutatakse kasutajat ubuntu.

#### 2.2.4. Süsteemiuuendused

Linuxi serveris uuendati paketiloend ja paigaldatud paketid käsuga sudo apt update && sudo apt upgrade -y (joonis 2).

#### 2.2.5. Tulemüürireeglid

Linuxi serveris paigaldati tulemüür UFW ning lubati teenuste jaoks vajalikud pordid 22 (SSH), 80 (HTTP), 25 (SMTP) ja 143 (IMAP) käskudega sudo ufw allow 22/tcp, 80/tcp, 25/tcp ja 143/tcp. Tulemüür lülitati sisse käsuga sudo ufw enable. Sissetulev liiklus on vaikimisi keelatud ja väljaminev lubatud (joonis 4).

![Ekraanipilt](images/img_04.png)Joonis 4. Tulemüüri UFW paigaldamine, reeglite lisamine ja olek

#### 2.2.6. Ühenduvuse kontroll

Ühenduvust kontrolliti käsuga ping. Linuxi server lahendab nime www.hortensia.techno aadressiks 192.168.10.10 ja serveri kellaaeg on sünkroniseeritud (joonis 5). Windowsi ja Linuxi klient saavad nimele www.hortensia.techno vastuse aadressilt 192.168.10.10 (joonis 6).

![Ekraanipilt](images/img_05.png)Joonis 5. Linuxi serveri ühenduvus ja ajasünkroniseerimise olek

![Ekraanipilt](images/img_06.png)

Joonis 6. Windowsi ja Linuxi kliendi ühenduvuse kontroll (ping www.hortensia.techno) 2.3. Taristuteenuste paigaldamine ja seadistamine

Iga teenuse paigaldamine ja seadistamine dokumenteeritakse eraldi tabelis (tabelid 15–20). Olulised tööetapid lisatakse kuvatõmmistena koos selgitusega ning terminalikäskude juures kirjeldatakse nende eesmärki ja olulisi parameetreid.

#### 2.3.1. DHCP

Tabel 15. DHCP-teenuse paigaldamine ja seadistamine

| Element | Kirjeldus |
| --- | --- |
| Teenuse nimetus ja eesmärk | DHCP (Windows Serveri DHCP Server roll): klientide võrguseadistuse automaatne jagamine. |
| Operatsioonisüsteem ja tarkvara | Windows Server (WIN-Q9OAN8T2Q5R), DHCP Server roll. |
| Paigaldussammud ja käsud | 1. DHCP Server roll paigaldati Server Manageri kaudu. 2. DHCP-konsoolis loodi IPv4 ulatus (scope)<br>aadressivahemikuga 192.168.10.100–192.168.10.200 (joonis 7).<br>3. Ulatuse sätetega määrati klientidele võrguvärav 192.168.10.1, DNS-server 192.168.10.10 ja DNS-sufiks hortensia.techno (kliendi tulemus joonisel 3). |
| Konfiguratsioonifailid ja<br>muudatused<br>IP-aadressid, pordid ja<br>tulemüürireeglid<br>Automaatne käivitumine | Seadistust hallatakse DHCP-konsoolis; konfiguratsioonifaile käsitsi ei muudetud.<br>Server 192.168.10.11/24 (staatiline); DHCP kasutab UDP porte 67 (server) ja 68 (klient).<br>Teenus DHCPServer on seadistatud käivituma automaatselt (StartType Automatic, Status Running; joonis 28). |

| Element | Kirjeldus |
| --- | --- |
| Toimimise kontroll | Kliendid said aadressid vahemikust: Windowsi klient 192.168.10.100 ja Linuxi klient 192.168.10.101 (joonis 3). Rendiaeg on kaheksa päeva. |
| Probleemid ja lahendused | Olulisi probleeme ei dokumenteeritud. |

![Ekraanipilt](images/img_07.png)Joonis 7. DHCP-konsool ja aadressivahemik 192.168.10.100–192.168.10.200

#### 2.3.2. DNS

Tabel 16. DNS-teenuse paigaldamine ja seadistamine

| Element | Kirjeldus |
| --- | --- |
| Teenuse nimetus ja eesmärk | DNS (BIND 9, teenus named): nimede<br>www.hortensia.techno ja serverite nimede lahendamine. |
| Operatsioonisüsteem ja tarkvara | Ubuntu Linux (srv-linux), BIND 9. |
| Paigaldussammud ja käsud | BIND 9 paigaldati Linuxi serverisse paketihalduriga apt ning seadistati domeeni hortensia.techno nimede lahendamiseks. Teenuse olekut kontrolliti käsuga $systemctl is-active named (joonis 27) ja nimede lahendamist käsuga nslookup www.hortensia.techno 192.168.10.10 (joonis 8). |
| Konfiguratsioonifailid ja<br>muudatused | Nimeteenuse seadistus asub BIND-i konfiguratsioonifailides kataloogis /etc/bind. Serveri enda nimed lisati lisaks faili / etc/hosts (joonis 2). |
| IP-aadressid, pordid ja<br>tulemüürireeglid | Server 192.168.10.10/24; DNS kasutab porti 53 (UDP ja TCP). Tulemüüri reeglid on kirjeldatud alapeatükis 2.2.5. |

| Element | Kirjeldus |
| --- | --- |
| Automaatne käivitumine | Teenus named on lubatud ja aktiivne (enabled, active; joonis 27). |
| Toimimise kontroll | Windowsi klient: nslookup www.hortensia.techno 192.168.10.10 andis vastuse 192.168.10.10 (joonis 8) ja ping nimele õnnestus (joonis 6). Linuxi klient: ping<br>www.hortensia.techno vastas aadressilt 192.168.10.10 (joonis 6). |
| Probleemid ja lahendused | Olulisi probleeme ei dokumenteeritud. |

![Ekraanipilt](images/img_08.png)

Joonis 8. Nime www.hortensia.techno lahendamine Windowsi kliendis (nslookup)

#### 2.3.3. NTP

Tabel 17. NTP-teenuse paigaldamine ja seadistamine

| Element | Kirjeldus |
| --- | --- |
| Teenuse nimetus ja eesmärk | NTP: kellaaja sünkroniseerimine Windows Serveri kaudu. |
| Operatsioonisüsteem ja tarkvara | Windows Server (W32Time, NTP-server), Windowsi klient (W32Time), Linuxi klient (chrony) ja Linuxi server (süsteemi ajasünkroniseerimine). |
| Paigaldussammud ja käsud | Windows Server: registris lubati NtpServer pakkuja (NtpServer\Enabled = 1) ja AnnounceFlags määrati väärtusele 5 (joonis 9). Teenus taaskäivitati käskudega $net stop w32time, $net start w32time ja $w32tm /config / reliable:yes (joonis 10).<br>Windowsi klient: $w32tm /config /syncfromflags:manual / manualpeerlist:"192.168.10.11" /update ja $w32tm /resync / force (joonis 11).<br>Linuxi klient: faili /etc/chrony/chrony.conf lisati rida server 192.168.10.11 iburst (joonis 32); teenus taaskäivitati käskudega $sudo systemctl restart chrony ja $sudo chronyc makestep (joonis 12). |
| Konfiguratsioonifailid ja<br>muudatused | Windows Server: registrivõtmed<br>HKLM\SYSTEM\CurrentControlSet\Services\W32Time\Co nfig (AnnounceFlags) ja<br>W32Time\TimeProviders\NtpServer (Enabled). Linuxi klient: /etc/chrony/chrony.conf (server 192.168.10.11 iburst, maxdistance 16.0). |
| IP-aadressid, pordid ja<br>tulemüürireeglid | NTP-server 192.168.10.11, UDP port 123 (Microsoft, s.a.). |

| Element | Kirjeldus |
| --- | --- |
| Automaatne käivitumine | W32Time: StartType Automatic, Status Running serveris ja Windowsi kliendis; chrony: enabled, active Linuxi kliendis (joonis 28). |
| Toimimise kontroll | Windowsi klient: w32tm /query /source andis allikaks 192.168.10.11 (joonis 11). Linuxi klient: chronyc sources näitab allikat 192.168.10.11 (joonis 12). Linuxi serveri ajasünkroniseerimine on aktiivne (joonis 5). |
| Probleemid ja lahendused | Windowsi kliendi ajateenuse probleem on kirjeldatud tabelis 22. |

![Ekraanipilt](images/img_09.png)Joonis 9. Windows Serveri ajateenuse registrisätted (AnnounceFlags ja NtpServer Enabled)

![Ekraanipilt](images/img_10.png)Joonis 10. Windowsi ajateenuse (w32time) taaskäivitamine ja seadistamine serveris

![Ekraanipilt](images/img_11.png)Joonis 11. Windowsi kliendi ajasünkroniseerimise seadistamine ja kontroll

![Ekraanipilt](images/img_12.png)

Joonis 12. Linuxi kliendi chrony taaskäivitamine ja ajaallika kontroll 24

#### 2.3.4. Veebiteenus

Tabel 18. Veebiteenuse paigaldamine ja seadistamine

| Element | Kirjeldus |
| --- | --- |
| Teenuse nimetus ja eesmärk | Veebiteenus: Hortensia OÜ koduleht, koolituspäringu vorm ja kliendikontoga sisselogimine. |
| Operatsioonisüsteem ja tarkvara | Ubuntu Linux (srv-linux), Apache HTTP Server 2.4, PHP ja MariaDB. |
| Paigaldussammud ja käsud<br>Konfiguratsioonifailid ja<br>muudatused<br>IP-aadressid, pordid ja<br>tulemüürireeglid<br>Automaatne käivitumine | $sudo apt install apache2 php libapache2-mod-php php mysql mariadb-server -y (joonis 13)<br>$sudo systemctl enable --now apache2 mariadb ja $sudo mysql_secure_installation (joonis 13)<br>$sudo mkdir -p /var/www/hortensia ja $sudo nano /etc/ apache2/sites-available/hortensia.conf (joonis 14) $sudo a2dissite 000-default.conf, $sudo a2ensite hortensia.conf, $sudo apache2ctl configtest ja $sudo systemctl reload apache2 (joonis 14)<br>$sudo chown -R www-data:www-data /var/www/hortensia (joonis 15)<br>Andmebaas ja kliendikonto on kirjeldatud alapeatükis 2.5 (joonis 26) ning lehtede lähtekood lisas 3.<br>Faili /etc/apache2/sites-available/hortensia.conf virtuaalhost *:80: ServerName www.hortensia.techno, ServerAlias hortensia.techno, DocumentRoot /var/www/hortensia ning vea- ja päringulogid hortensia_error.log ja<br>hortensia_access.log (joonis 30). Veebilehed asuvad kataloogis /var/www/hortensia (lisa 3).<br>Server 192.168.10.10; HTTP kasutab TCP porti 80; tulemüüris on lubatud reegel 80/tcp (joonis 4).<br>apache2 ja mariadb on lubatud ja aktiivsed (enabled, active; joonis 27). |
| Toimimise kontroll | Käsk apache2ctl configtest andis tulemuse Syntax OK. Päring curl -I -H "Host: www.hortensia.techno" http:// 127.0.0.1/ andis vastuse HTTP/1.1 200 OK (joonis 15). Koduleht avaneb Windowsi ja Linuxi kliendis (joonis 20). |
| Probleemid ja lahendused | Olulisi probleeme ei esinenud. Käsk apache2ctl configtest andis hoiatuse AH00558 (ServerName puudub globaalselt), mis ei takista teenuse toimimist (joonis 14). |

![Ekraanipilt](images/img_13.png)Joonis 13. Apache, PHP ja MariaDB paigaldamine ning teenuste käivitamine

![Ekraanipilt](images/img_14.png)Joonis 14. Veebikataloogi ja Apache virtuaalhosti loomine

![Ekraanipilt](images/img_15.png)Joonis 15. Veebikataloogi sisu ja veebiserveri vastuse kontroll

#### 2.3.5. Postiteenus

Tabel 19. Postiteenuse paigaldamine ja seadistamine

| Element | Kirjeldus |
| --- | --- |
| Teenuse nimetus ja eesmärk | Postiteenus: veebivormi päringute vastuvõtmine postkasti info@hortensia.techno. |
| Operatsioonisüsteem ja tarkvara | Ubuntu Linux (srv-linux), Postfix (SMTP), Dovecot (IMAP) ja mailutils. |

| Element | Kirjeldus |
| --- | --- |
| Paigaldussammud ja käsud | $echo "postfix postfix/mailname string hortensia.techno" \| sudo debconf-set-selections ja $echo "postfix postfix/ main_mailer_type select Internet Site" \| sudo debconf-set selections (joonis 16)<br>$sudo apt install postfix mailutils -y (joonis 16) $sudo postconf -e (parameetrid myhostname =<br>post.hortensia.techno, mydomain = hortensia.techno, myorigin = $mydomain, inet_interfaces = all, mydestination = $myhostname, hortensia.techno, localhost, mynetworks = 127.0.0.0/8, 192.168.10.0/24 ja home_mailbox = Maildir/) (joonis 17)<br>$sudo adduser info (postkasti kasutaja; joonis 17) $sudo systemctl enable --now postfix ja $sudo systemctl restart postfix (joonis 18)<br>$sudo apt install dovecot-imapd -y, $sudo systemctl enable -- now dovecot ja $sudo systemctl restart dovecot (joonis 18) Dovecoti seadistust muudeti käsuga sed: mail_location = maildir:~/Maildir ja disable_plaintext_auth = no (joonis 31). |
| Konfiguratsioonifailid ja<br>muudatused | Postfix: parameetrid seati käsuga postconf -e (fail /etc/ postfix/main.cf). Dovecot: failid /etc/dovecot/conf.d/10- mail.conf ja 10-auth.conf (joonis 31). |
| IP-aadressid, pordid ja<br>tulemüürireeglid<br>Automaatne käivitumine<br>Toimimise kontroll | Server 192.168.10.10; SMTP kasutab TCP porti 25 ja IMAP TCP porti 143; tulemüüris on lubatud reeglid 25/tcp ja 143/ tcp (joonis 4).<br>postfix ja dovecot on lubatud ja aktiivsed (enabled, active; joonis 27).<br>Käsuga mail saadetud testkiri aadressile<br>info@hortensia.techno ilmus kataloogi /home/info/Maildir/ new (joonis 19). Veebivormi kaudu saadetud kiri jõudis samasse postkasti (joonis 22). |
| Probleemid ja lahendused | Kasutaja info loomisel ei olnud esimesel katsel parooli kinnitus sama, mistõttu sisestati parool uuesti (joonis 17). Olulisi teisi probleeme ei dokumenteeritud. |

![Ekraanipilt](images/img_16.png)Joonis 16. Postfixi eelseadistus ja paigaldamine

![Ekraanipilt](images/img_17.png)Joonis 17. Postfixi parameetrite seadmine ja kasutaja info loomine

![Ekraanipilt](images/img_18.png)Joonis 18. Postfixi ja Dovecoti teenuste käivitamine

![Ekraanipilt](images/img_19.png)

Joonis 19. Testkirja saabumine postkasti info@hortensia.techno

#### 2.3.6. Autentimisteenus

Tabel 20. Autentimisteenuse paigaldamine ja seadistamine

| Element | Kirjeldus |
| --- | --- |
| Teenuse nimetus ja eesmärk | Autentimine: kliendikontode kontroll veebilehel (kasutajanimi ja parool). |
| Operatsioonisüsteem ja tarkvara | Ubuntu Linux (srv-linux), PHP (PDO, sessioonid, password_verify) ja MariaDB. |
| Paigaldussammud ja käsud | Andmebaas hortensia ja tabel kliendid (id, kasutajanimi, parool_hash) loodi käsuga $sudo mysql; rakenduse kasutajale kasutaja anti õigused SELECT, INSERT ja UPDATE (joonis 26).<br>Testkliendi parool räsiti PHP funktsiooniga password_hash ja klient1 lisati tabelisse (joonis 26).<br>Sisselogimisloogika on failides login.php, kliendileht.php ja logout.php (lisa 3). |
| Konfiguratsioonifailid ja<br>muudatused | Rakenduse seadistus on PHP-failides: andmebaasiühendus failis login.php ja sessioonikontroll failis kliendileht.php (lisa 3). |
| IP-aadressid, pordid ja<br>tulemüürireeglid<br>Automaatne käivitumine<br>Toimimise kontroll<br>Probleemid ja lahendused | Server 192.168.10.10; veebiteenus kasutab TCP porti 80 (tulemüüris lubatud); andmebaasi kasutaja on seotud hostiga localhost.<br>apache2 ja mariadb on lubatud ja aktiivsed (enabled, active; joonis 27).<br>Vale parool andis teate „Vale kasutajanimi või parool” ja õige parooliga avanes leht kliendileht.php tervitusega „Tere, klient1!” (joonis 24). Sisselogimata päring lehele kliendileht.php andis vastuse HTTP 302 Found ja suunamise lehele login.php (joonis 25).<br>Olulisi probleeme ei dokumenteeritud. Enne kliendikonto lisamist andis sisselogimine veateate „Vale kasutajanimi või parool”, sest kontot ei olnud veel loodud. |

#### 2.4. Kodulehe loomine

#### 2.4.1. Lehekülgede sisu

Avaleht (index.php) sisaldab ettevõtte tutvustust, jaotisi Koolitused ja Koolitajad ning kontaktandmeid (info@hortensia.techno) koos viidetega koolituspäringu vormile ja kliendi sisselogimisele. Koolituste kirjeldused ja koolitajate tutvustused on lehel esitatud näidistekstina. Koduleht avaneb aadressil http://www.hortensia.techno nii Windowsi kui ka Linuxi kliendis (joonis 20); lähtekood on lisas 3 (joonis 33).

![Ekraanipilt](images/img_20.png)

Joonis 20. Koduleht Windowsi ja Linuxi kliendis

#### 2.4.2. Koolituspäringu veebivorm

Koolituspäringu vorm (kontakt.php) sisaldab välju nimi, e-post ja sõnum. Enne saatmist eemaldatakse nimest reavahetused ja e-posti aadress kontrollitakse funktsiooniga filter_var. Korrektsel täitmisel saadetakse kiri PHP funktsiooniga mail() aadressile info@hortensia.techno ning vorm kuvab teate „Päring saadetud!” (joonis 21). Kiri jõuab postiserveri kaudu postkasti info@hortensia.techno (joonis 22); lähtekood on lisas 3 (joonis 37).

![Ekraanipilt](images/img_21.png)Joonis 21. Koolituspäringu vorm ja teade saatmise järel

![Ekraanipilt](images/img_22.png)Joonis 22. Veebivormi kiri postkasti kataloogis

#### 2.4.3. Kliendikontoga sisselogimine ja autoriseerimine

Sisselogimisleht (login.php) kontrollib kasutajanime ja parooli serveri poolel: kasutaja räsi loetakse andmebaasist ettevalmistatud päringuga ning võrreldakse funktsiooniga password_verify. Õnnestunud sisselogimisel luuakse uus sessioon ja kasutaja suunatakse lehele kliendileht.php. Leht kliendileht.php kontrollib sessiooni ning suunab sisselogimata kasutaja lehele login.php, leht logout.php lõpetab sessiooni (joonised 23, 24 ja 25). Lähtekood on lisas 3 (joonised 34, 35 ja 36).

![Ekraanipilt](images/img_23.png)Joonis 23. Sisselogimisleht Linuxi ja Windowsi kliendis

![Ekraanipilt](images/img_24.png)Joonis 24. Sisselogimine vale ja õige parooliga

![Ekraanipilt](images/img_25.png)Joonis 25. Sisselogimata päringu suunamine ja tulemüüri olek

#### 2.5. Kasutajate, gruppide ja õiguste seadistamine

Kliendikontode jaoks loodi andmebaasi tabel kliendid ja testkonto klient1 (joonis 26). Rakenduse andmebaasikasutajale kasutaja anti vähimate õiguste põhimõtte järgi ainult õigused SELECT, INSERT ja UPDATE andmebaasile hortensia. Postkasti jaoks loodi

Linuxi kasutaja info (joonis 17). Administraatorid kasutavad kontosid ron (Linuxi server) ja Administrator (Windows Server). Töötajate gruppe (tabel 12) selles lahenduses eraldi kasutajakontodena ei seadistatud, sest töös ei kasutata tsentraalset kasutajahaldust; gruppide õigused on planeeritud tabelites 12 ja 13. Kontrolli tulemus: sisselogimine õnnestub õige parooliga ja ebaõnnestub vale parooliga (joonis 24).

![Ekraanipilt](images/img_26.png)Joonis 26. Andmebaasi, kasutaja ja kliendikonto loomine

#### 2.6. Teenuste testimine

```
Testimine tehakse Windowsi ja Linuxi klient-VM-ist kasutaja vaatenurgast. Iga teenust testitakse mõlemast operatsioonisüsteemist, kui see on tehniliselt võimalik; kui teenust ei saa ühes operatsioonisüsteemis testida, põhjendatakse seda ja kirjeldatakse alternatiivset kontrollimisviisi. Iga testi juures märgitakse klientarvuti, tegevuse käik ja saadud tulemus ning lisatakse kuvatõmmis või käsu väljund. Testimistulemused on esitatud tabelis 21.
```

Tabel 21. Testimistulemused

| Test | Klient | Oodatav tulemus | Tegelik tulemus | Staatus |
| --- | --- | --- | --- | --- |
| DHCP: klient saab<br>võrguseadistuse<br>automaatselt | Windowsi klient;<br>Linuxi<br>klient | Klient saab IP-aadressi, alamvõrgumaski,<br>võrguvärava ja DNS<br>serveri DHCP-serverilt. | Windowsi klient sai aadressi<br>192.168.10.100/24 , võrguvärava<br>192.168.10.1,<br>DNS-serveri<br>192.168.10.10 ja DHCP-serveri<br>192.168.10.11;<br>Linuxi klient sai aadressi<br>192.168.10.101/24 (joonis 3). | Läbitud |

| Test | Klient | Oodatav tulemus | Tegelik tulemus | Staatus |
| --- | --- | --- | --- | --- |
| DNS:<br>www.hortensia.techno lahendub | Windowsi klient;<br>Linuxi<br>klient | Nimi lahendub<br>veebiserveri IP<br>aadressiks. | Windows:<br>nslookup ja ping nimele<br>www.hortensia.tec hno andsid<br>aadressi<br>192.168.10.10<br>(joonised 8, 6).<br>Linux: ping<br>www.hortensia.tec hno vastas<br>aadressilt<br>192.168.10.10<br>(joonis 6). | Läbitud |
| NTP: kellaaeg<br>sünkroniseerub<br>Veeb: http://<br>www.hortensia.techno avaneb | Windowsi klient;<br>Linuxi<br>klient<br>Windowsi klient;<br>Linuxi<br>klient | Kliendi kellaaeg ühtib serveri kellaajaga.<br>Koduleht avaneb URL-i kaudu. | Windows:<br>w32tm /query /<br>source andis<br>allikaks<br>192.168.10.11<br>(joonis 11). Linux: chronyc sources näitab allikat<br>192.168.10.11<br>(^*), nihe −242<br>µs; timedatectl<br>näitas samal<br>hetkel System<br>clock<br>synchronized: no (joonis 12).<br>Koduleht avaneb aadressil http://<br>www.hortensia.tec hno mõlemas<br>kliendis (joonis<br>20). | Läbitud<br>märkusega<br>Läbitud |
| Veebivorm: päring jõuab postkasti | Linuxi<br>klient | Kiri jõuab postiserveri kaudu postkasti<br>info@hortensia.techno. | Vorm kuvas teate „Päring<br>saadetud!” (joonis 21) ja kiri ilmus kataloogi /home/ info/Maildir/new (joonis 22). | Läbitud |
| Autoriseerimine:<br>sisselogitud klient näeb materjalide lehte | Linuxi<br>klient | Õigete tunnustega<br>sisselogimisel avaneb kliendi materjalide leht. | Sisselogimisel<br>avanes leht<br>kliendileht.php<br>tervitusega „Tere, klient1!” (joonis 24). | Läbitud |

| Test | Klient | Oodatav tulemus | Tegelik tulemus | Staatus |
| --- | --- | --- | --- | --- |
| Autoriseerimine:<br>sisselogimata külastaja ei pääse materjalide lehele | Linuxi<br>server<br>(curl) | Juurdepääs materjalide lehele keelatakse. | Päring curl -I<br>http://localhost/<br>kliendileht.php<br>andis vastuse<br>HTTP 302 Found ja suunamise<br>lehele login.php (joonis 25). | Läbitud |
| Autentimine: vale<br>parooliga sisselogimine | Linuxi<br>klient | Sisselogimine<br>ebaõnnestub. | Vale parooliga<br>sisselogimine<br>andis teate „Vale kasutajanimi või parool” (joonis<br>24). | Läbitud |
| Teenuste käivitumine pärast serveri<br>taaskäivitamist | Linuxi<br>server;<br>Windows<br>Server;<br>Windowsi ja Linuxi<br>klient | Kõik teenused käivituvad automaatselt. | Teenused on<br>seadistatud<br>käivituma<br>automaatselt<br>(enabled või<br>StartType<br>Automatic) ja on aktiivsed<br>(joonised 27, 28). | Läbitud<br>käivituse<br>seadistuse osas |
| Tulemüür: lubatud on ainult vajalikud pordid | Linuxi<br>server | Sissetulev liiklus on<br>vaikimisi keelatud ning lubatud on ainult teenuste pordid. | Käsk ufw status verbose näitab<br>vaikimisi<br>sissetuleva liikluse keelamist ning<br>lubatud porte 22, 80, 25 ja 143<br>(joonis 4). | Läbitud |

#### 2.7. Infoturve

#### 2.7.1. Administraatorikontode kaitse

Linuxi serveris töötatakse tavakasutajana ron, kes kasutab administraatoriõiguste jaoks käsku sudo; Windows Serveris kasutatakse kontot Administrator. Andmebaasi esmase turvamise jaoks käivitati käsk mysql_secure_installation (joonis 13). Kasutajate paroole ei hoita avatekstina, vaid räsina.

#### 2.7.2. Kasutajate õiguste piiramine

Rakenduse andmebaasikasutajal on ainult õigused SELECT, INSERT ja UPDATE. Veebikataloogi omanikuks määrati www-data ning postkasti kirjad on loetavad ainult kasutajale info (joonis 19). Sisselogimata kasutaja ei pääse kliendilehele.

#### 2.7.3. Kasutatavad tulemüürireeglid

Linuxi serveris on tulemüür UFW sees: sissetulev liiklus on vaikimisi keelatud ja lubatud on pordid 22/tcp, 80/tcp, 25/tcp ja 143/tcp (joonis 4).

#### 2.7.4. Süsteemiuuenduste korraldus

Linuxi serveris uuendati paketid käsuga sudo apt update && sudo apt upgrade -y (joonis 2). Edaspidi tuleb uuendusi paigaldada regulaarselt käsuga apt upgrade ning Windows Serveris Windows Update kaudu.

#### 2.7.5. Teenuste oleku ja süsteemilogide kontrollimine

Teenuste olekut kontrolliti käskudega systemctl is-enabled ja systemctl is-active Linuxi serveris ja kliendis ning käsuga Get-Service Windows Serveris ja Windowsi kliendis (joonised 27 ja 28). Veebiserveri vea- ja päringulogid kirjutatakse faili hortensia_error.log ja hortensia_access.log (joonis 30) ning kirjade vastuvõtmist saab kontrollida postkasti kataloogist (joonis 22).

![Ekraanipilt](images/img_27.png)Joonis 27. Linuxi serveri teenuste olek

![Ekraanipilt](images/img_28.png)Joonis 28. Windows Serveri, Linuxi kliendi ja Windowsi kliendi teenuste olek

#### 2.7.6. Varundus

Varundada tuleks veebilehe failid (/var/www/hortensia), andmebaas hortensia (nt käsuga mysqldump), postkastid (/home/info/Maildir), seadistusfailid (/etc/apache2/sites-available/ hortensia.conf, Postfixi, Dovecoti ja BIND-i seadistused, /etc/chrony/chrony.conf) ning Windows Serveri DHCP-ulatuse seadistus.

#### 2.8. Tekkinud probleemid ja nende lahendused

Iga töö käigus tekkinud tehniline probleem dokumenteeritakse eraldi tabelina (tabel 22). Vajadusel kopeeritakse tabel iga uue probleemi jaoks.

Tabel 22. Probleem 1: Windowsi kliendi ajateenus ei käivitunud ja kellaaega ei sünkroniseeritud

| Küsimus | Vastus |
| --- | --- |
| Milles probleem seisnes | Windowsi kliendil ei õnnestunud seadistada kellaaja sünkroniseerimist Windows Serveriga: ajateenus (W32Time) ei olnud käivitatud ja kell ei sünkroniseerunud. |
| Kuidas probleem avastati | Käsk w32tm /config /syncfromflags:manual /<br>manualpeerlist:"192.168.10.11" /update andis veateate 0x80070426 (teenus ei ole käivitatud), hiljem käsk w32tm / resync teate „The computer did not resync because no time data was available” (joonis 11). |
| Kasutatud diagnostikavahendid ja käsud | $w32tm /config /syncfromflags:manual /<br>manualpeerlist:"192.168.10.11" /update<br>$w32tm /resync ja $w32tm /resync /force<br>$w32tm /query /source |

| Küsimus | Vastus |
| --- | --- |
| Probleemi põhjus | Ajateenus w32time ei olnud käivitatud, mistõttu seadistuskäsk ebaõnnestus. Pärast käivitamist ei olnud kliendil esialgu ajaandmeid, mille põhjal sünkroniseerida. |
| Kuidas probleem lahendati | Teenuse käivitustüübiks määrati Automatic ja teenus käivitati käskudega $Set-Service w32time -StartupType Automatic ja $Start-Service w32time. Seadistuskäsk korrati ning sünkroniseerimine käivitati käsuga $w32tm /resync / force. |
| Kuidas kontrolliti, et probleem on kõrvaldatud | Käsk w32tm /query /source andis ajaallikaks 192.168.10.11 (joonis 11) ning teenus w32time on Automatic ja Running (joonis 28). |

### 3. ARUTELU

Loodud IT-taristu hinnang on esitatud tabelis 23.

Tabel 23. Lahenduse hinnang

| Küsimus | Hinnang |
| --- | --- |
| Kas loodud IT-taristu vastab ettevõtte vajadustele? | Jah. Loodud IT-taristu katab ettevõtte vajadused: klientide võrguseadistus (DHCP), täpne aeg (NTP), nimelahendus (DNS), koduleht koos päringuvormi ja sisselogimisega ning postkast päringute jaoks. Testid on esitatud tabelis 21. |
| Kas kõik planeeritud teenused õnnestus tööle saada? | Jah. Kõik planeeritud teenused (DHCP, DNS, veeb, NTP, post ja autentimine) õnnestus tööle saada. Failiteenust ei planeeritud. |
| Kas valitud<br>operatsioonisüsteemid osutusid sobivaks? | Jah. Windows Server sobis DHCP- ja NTP-teenuse jaoks graafilise halduse tõttu ning Linuxi server veebi-, posti- ja nimeteenuse jaoks, sest vajalik tarkvara paigaldati paketihalduriga. |
| Millised tehnilised lahendused töötasid kõige paremini? | Kõige paremini töötasid Linuxi veebipinu (Apache, PHP ja MariaDB) koos sisselogimisega ning Postfixi ja Dovecoti postiteenus, samuti DHCP-teenus Windows Serveris. |
| Millised probleemid tekkisid ja kuidas need lahendati?<br>Milliseid muudatusi oleks vaja teha, kui ettevõte kasvaks? | Tekkis Windowsi kliendi ajateenuse probleem, mis lahendati teenuse käivitamise ja sünkroniseerimise käivitamisega (tabel 22).<br>Kasvamisel tuleks veebi- ja postiteenus eraldada omaette serveritesse, lisada tsentraalne kasutajahaldus (nt Active Directory või LDAP) ja failiteenus ning suurendada DHCP aadressivahemikku või lisada DHCP-teenuse varuserver. |
| Kuidas saaks lahendust<br>turvalisemaks või töökindlamaks muuta? | Turvalisemaks saaks lahendust teha HTTPS-i ja krüpteeritud posti (SMTP STARTTLS, IMAPS) kasutamisega, tugevama paroolipoliitika ning tulemüürireeglite piiramisega sisevõrgu aadressidega. Töökindlust parandaks regulaarne varundus ja teenuste jälgimine. |
| Mida tehtaks järgmine kord teisiti? | Dokumenteeritaks iga seadistussamm kuvatõmmisega kohe töö käigus ning kontrollitaks enne seadistamist teenuste olekut (nt ajateenus), et vältida tagasilööke. |

## KOKKUVÕTE

Töö eesmärk, luua virtuaalkeskkonnas Hortensia OÜ vajadustele vastav IT-taristu lahendus, saavutati. Loodi kaks serverit ja kaks klientarvutit, mis asuvad ühes sisevõrgus 192.168.10.0/24. Windows Serveris seadistati DHCP- ja NTP-teenus ning Linuxi serveris DNS-, veebi- ja postiteenus koos tulemüüriga.

Koduleht avaneb aadressil http://www.hortensia.techno nii Windowsi kui ka Linuxi kliendis, koolituspäringu vorm saadab kirja postkasti info@hortensia.techno ja kliendileht on kättesaadav ainult sisselogitud kasutajale. Klientide võrguseadistus ja kellaaeg tulevad automaatselt Windows Serverist ning nimed lahenduvad Linuxi serveri DNS-teenusega. Testid näitasid, et teenused töötavad mõlemas kliendis, ning teenused on seadistatud käivituma automaatselt.

Töö käigus tekkinud Windowsi kliendi ajateenuse probleem lahendati teenuse käivitamisega. Lahenduse nõrgemad kohad on avatekstiga IMAP-autentimine ja HTTP ilma krüpteerimiseta, mida tuleks tootmiskeskkonnas parandada.

ENESEANALÜÜS

Iga rühmaliige koostab eraldi lühikese eneseanalüüsi.

Henri-Kimmo Pais

Tabel 24. Henri-Kimmo Paisi eneseanalüüs

| Küsimus | Vastus |
| --- | --- |
| Milliste ülesannete eest<br>vastutasin? | Vastutasin Hortensia OÜ võrgutaristu planeerimise, IP aadresside plaani koostamise ning tuumikteenuste (DHCP, DNS ja NTP) paigaldamise ja seadistamise eest. |
| Milliseid praktilisi töid tegin ise?<br>Milliseid uusi teadmisi ja oskusi omandasin?<br>Millised tööetapid osutusid kõige keerulisemaks?<br>Kuidas toimis koostöö<br>rühmakaaslasega? | Lõin virtuaalmasinad (serverid ning Windowsi ja Linuxi klientarvutid), seadistasin võrguliidesed, staatilised IP-aadressid ja tulemüürireeglid. Paigaldasin ja konfigureerisin DHCP-serveri uute arvutite automaatseks seadistamiseks, DNS-serveri domeeni hortensia.techno nimelahenduseks ning NTP-teenuse, et kõigi arvutite ja serverite kellad oleksid sünkroonis. Lõin kasutajagrupid ja testisin teenuste toimimist mõlemast klientarvutist.<br>Õppisin praktiliselt siduma DNS-, DHCP- ja NTP teenuseid ühtseks toimivaks võrgutaristuks ning seadistama tulemüürireegleid nii, et teenused oleksid klientmasinatest kättesaadavad.<br>Kõige rohkem tähelepanu nõudis võrguliideste ja tulemüürireeglite täpne häälestamine, et nii Windowsi kui ka Linuxi klient-VM saaksid automaatselt õiged IP ja DNS-seaded ning sünkroniseeriksid kellaaja tõrgeteta.<br>Koostöö Roniga toimis sujuvalt ja plaanipäraselt. Jagasime töö kohe alguses pooleks, hoidsime üksteist jooksvalt kursis tehtud seadistustega ning täiendasime paralleelselt ühist Google Docsi dokumentatsiooni. |
| Kas tööjaotus oli õiglane ja mõlemad panustasid piisavalt? | Jah, tööjaotus oli tasakaalus ja jagunes täpselt pooleks. |
| Kas oskan iseseisvalt selgitada kõiki rühma loodud lahendusi? | Jah |

Ron-Sebastian Lübek

Tabel 25. Ron-Sebastian Lübeki eneseanalüüs

| Küsimus | Vastus |
| --- | --- |
| Milliste ülesannete eest<br>vastutasin? | Vastutasin Hortensia OÜ kodulehe ([http://<br>www.hortensia.techno](http://www.hortensia.techno)), kliendikontode autoriseerimissüsteemi ja kohaliku postiserveri seadistamise ning testimise eest. Teoreetilises osas vastutasin operatsioonisüsteemide valiku põhjendamise, veebi- ja postiteenuse analüüsi ning lõpliku testimistulemuste tabeli ja tulemuste analüüsi koostamise eest. |
| Milliseid praktilisi töid tegin ise?<br>Milliseid uusi teadmisi ja oskusi omandasin?<br>Millised tööetapid osutusid kõige keerulisemaks?<br>Kuidas toimis koostöö<br>rühmakaaslasega?<br>Kas tööjaotus oli õiglane ja mõlemad panustasid piisavalt?<br>Kas oskan iseseisvalt selgitada kõiki rühma loodud lahendusi? | Paigaldasin ja seadistasin veebiserveri ning lõin kodulehe koos ettevõtte tutvustuse, koolituste info ja kontaktivormiga. Seadistasin tegeliku autoriseerimise, et ainult sisseloginud kliendid pääseksid ligi koolitusmaterjalide lehele<br>Sain teadmisi, et kuidas on võimalik kontosi teha andmebaasis ja neid valideerita.<br>Kõige keerulisem oli veebivormi ja postiserveri omavahelise suhtluse töölesaamin<br>Koostöö Henriga oli väga hea ja konstruktiivne. Kooskõlastasime IP-aadressid, domeeninimed ja pordid omavahel varakult, mis tegi teenuste ühendamise ja ühise testimise sujuvaks.<br>Jah, tööjaotus oli tasakaalus ja jagunes täpselt pooleks. Jah |

## KASUTATUD ALLIKAD

PHP: Password_hash - Manual. (s.a.). Vaadatud 17. november 2026 https:// www.php.net/manual/en/function.password-hash.php

Postfix Documentation. (s.a.). Vaadatud 17. november 2026 https://www.postfix.org/ documentation.html

robinharwood. (s.a.). Install and configure DHCP Server on Windows Server. Vaadatud 17. november 2026 https://learn.microsoft.com/en-us/windows-server/ networking/technologies/dhcp/quickstart-install-configure-dhcp-server

robinharwood. (s.a.). Windows Time Service Tools and Settings. Vaadatud 17. november 2026 https://learn.microsoft.com/en-us/windows-server/networking/ windows-time-service/windows-time-service-tools-and-settings

```
Install and configure Postfix. (s.a.). Ubuntu Server. Vaadatud 17. november 2026 https://ubuntu.com/server/docs/how-to/mail-services/install-postfix/
```

## LISAD

## Lisa 1. Võrguskeem

## Lisa 2. Konfiguratsioonifailid

## Lisa 3. Veebilehe lähtekood

## Lisa 1. Võrguskeem

Hortensia OÜ võrguskeem on esitatud joonisel 29. Skeemil on kaks serverit ja kaks klientarvutit ühes sisevõrgus 192.168.10.0/24.

![Ekraanipilt](images/img_29.png)Joonis 29. Hortensia OÜ võrguskeem

## Lisa 2. Konfiguratsioonifailid

Lisas on esitatud Apache virtuaalhosti seadistus (joonis 30), Dovecoti seadistuse muutmine (joonis 31) ja Linuxi kliendi chrony seadistus (joonis 32).

![Ekraanipilt](images/img_30.png)Joonis 30. Apache virtuaalhosti seadistus (hortensia.conf)

![Ekraanipilt](images/img_31.png)Joonis 31. Dovecoti seadistuse muutmine

![Ekraanipilt](images/img_32.png)

Joonis 32. Linuxi kliendi chrony seadistus

## Lisa 3. Veebilehe lähtekood

Lisas on esitatud veebilehe PHP-failide lähtekood: avaleht index.php (joonis 33), sisselogimisleht login.php (joonis 34), kliendileht kliendileht.php (joonis 35), väljalogimine logout.php (joonis 36) ja koolituspäringu vorm kontakt.php (joonis 37).

![Ekraanipilt](images/img_33.png)Joonis 33. Fail index.php

![Ekraanipilt](images/img_34.png)Joonis 34. Fail login.php

![Ekraanipilt](images/img_35.png)Joonis 35. Fail kliendileht.php

![Ekraanipilt](images/img_36.png)Joonis 36. Fail logout.php

![Ekraanipilt](images/img_37.png)Joonis 37. Fail kontakt.php
