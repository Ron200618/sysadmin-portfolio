# LAMP-serveri paigaldamine Ubuntu keskkonnas

## SISSEJUHATUS

Töö eesmärk on paigaldada ja seadistada Ubuntu baasil töötav LAMP-server (Linux, Apache, MySQL, PHP) ning koostada selle põhjal kirjalik aruanne. LAMP on üks levinumaid dünaamiliste veebirakenduste majutamise lahendusi, mistõttu on selle ülesehituse ja tööpõhimõtete mõistmine oluline veebiarenduse ja serverihalduse õppimisel.

Töö koosneb teoreetilisest osast, kus selgitatakse LAMP-serveri komponente ja seotud mõisteid, ning praktilisest osast, kus dokumenteeritakse autori enda paigaldus- ja seadistustöö Ubuntu keskkonnas koos eesmärgi, kasutatud käskude, ekraanipiltide ja tulemuste selgitustega.

Praktilise osa aluseks on juhend „How To Install LAMP Stack (Apache, MySQL, PHP) on Ubuntu", mida kasutati tegevuste järjekorra ja käskude leidmiseks, kuid kõik tegevused viidi läbi iseseisvalt ning kirjeldati ja analüüsiti oma sõnadega. Töö on vormistatud vastavalt Tallinna Tehnoloogiakolledži kirjalike tööde koostamise ja vormistamise juhendile.

### 1. TEOREETILINE OSA

#### 1.1. LAMP-stack ja selle komponendid

LAMP on lühend neljast koos kasutatavast tehnoloogiast: Linux, Apache, MySQL ja PHP. Kõik neli on vabavaralised ning igaüks täidab kindlat rolli — Linux on aluseks olev operatsioonisüsteem, Apache võtab vastu ja töötleb veebipäringuid, PHP genereerib nende põhjal dünaamilist sisu ning MySQL haldab rakenduse andmeid.

See koostoime võimaldab luua veebilehti, mille sisu tekib iga päringu korral andmebaasi põhjal, mitte ei ole püsivalt fikseeritud, mistõttu on LAMP-stack üks levinumaid ja stabiilsemaid lahendusi dünaamiliste veebirakenduste majutamiseks.

#### 1.2. Linux ja Ubuntu

Linux on avatud lähtekoodiga operatsioonisüsteemide perekond, mille aluseks on Linus Torvaldsi 1991. aastal loodud Linuxi kernel. Sellele on ehitatud palju erinevaid distributsioone, mida eristavad tarkvarapaketid ja tööriistad, kuid mis kasutavad sama tuuma. Serverikeskkondades eelistatakse Linuxit avatud lähtekoodi, stabiilsuse, turvalisuse ja tasuta litsentsi tõttu.

Ubuntu on Canonicali hallatav, Debianil põhinev Linuxi distributsioon. Ubuntu Server on selle graafikavaba versioon, mida kasutatakse sageli veebiserverite ja andmebaaside käitamiseks ning mida kasutati ka käesolevas töös, kuna selle paketihaldur (APT) lihtsustab LAMP-komponentide paigaldamist.

#### 1.3. Apache veebiserver

Veebiserveri ülesanne on võtta vastu kliendi päring ja tagastada sellele vastav ressurss. Apache HTTP Server on paindlik, HTTP/1.1-ühilduv ja üks maailma enimkasutatud veebiserveri tarkvarasid, mille populaarsus tuleneb avatud lähtekoodist ja moodulitel põhinevast laiendatavusest.

Apache funktsionaalsust saab laiendada moodulitega (nt PHP töötlemiseks või SSL toetamiseks) ning selle seadistus toimub konfiguratsioonifailide kaudu, kus määratakse dokumendijuur, pordid, virtuaalhostid ja õigused.

#### 1.4. MySQL ja andmebaasid

Andmebaas võimaldab andmeid struktureeritult salvestada ja kiirelt kätte saada. Relatsiooniline andmebaas korraldab andmed omavahel seotud tabelitesse, kus ridade ja veergude abil kirjeldatakse kirjeid.

MySQL on levinud avatud lähtekoodiga andmebaasihaldussüsteem (RDBMS), mis kasutab päringukeelt SQL. See töötab taustateenusena, millega suheldakse käsurea kliendi või programmiliidese (nt PHP PDO) kaudu, ning toetab kasutajate ja õiguste haldust.

#### 1.5. PHP

PHP (Hypertext Preprocessor) on serveripoolne skriptimiskeel, mis on loodud veebiarenduseks. Erinevalt staatilisest HTML-ist käivitatakse PHP-kood serveris enne lehe saatmist, mis võimaldab genereerida sisu dünaamiliselt.

LAMP-serveris seob PHP omavahel Apache ja MySQL: Apache edastab PHP-faili päringu PHP-le, skript pöördub vajadusel MySQL andmebaasi poole ning tagastab Apache kaudu valmis lehe kasutajale.

#### 1.6. HTTP ja HTTPS

HTTP on rakenduskihi protokoll veebilehtede edastamiseks brauseri ja serveri vahel. See järgib klient-server mudelit ning on olekuta – server ei säilita infot varasemate päringute kohta.

HTTPS on HTTP krüpteeritud versioon (TLS/SSL), mis tagab andmete turvalisuse. Kuna töö tehti kohalikus arenduskeskkonnas, kasutati testimisel lihtsat HTTP-protokolli.

#### 1.7. IP-aadress ja port

IP-aadress on seadme unikaalne aadress võrgus; kohalikus arenduses kasutatakse tihti aadressi 127.0.0.1 (localhost).

Port identifitseerib serveris töötava konkreetse teenuse, kuna ühel serveril võib korraga töötada mitu teenust. Vaikimisi kasutab HTTP porti 80, HTTPS porti 443 ja MySQL porti 3306.

#### 1.8. Virtuaalhost ja dokumendijuur

Virtuaalhost võimaldab ühel Apache serveril majutada mitut veebilehte, igaühele eraldi konfiguratsiooni ja dokumendijuurega, mis on kasulik erinevate projektide eraldamiseks.

Dokumendijuur on kataloog, kust Apache otsib konkreetse lehe faile (nt index.html), kui kasutaja domeeni poole pöördub.

#### 1.9. LAMP-serveri tööpõhimõte

LAMP-i komponendid töötavad kihiliselt: Linux on aluseks, millel töötavad Apache, MySQL ja PHP. Apache kuulab porti (tavaliselt 80) ja ootab päringuid, mille põhjal leiab õige virtuaalhosti ja faili.

Kui kasutaja avab PHP-d ja andmebaasi kasutava lehe: brauser saadab päringu → Apache tunneb .php faili ära ja edastab PHP töötlejale → PHP loob vajadusel ühenduse MySQL-iga ja saab andmed → PHP koostab HTML-lehe → Apache saadab selle kasutajale. Kasutaja näeb ainult lõpptulemust.

#### 1.10. Paigaldamise ja seadistamise põhimõtted

Paigaldus koosneb etappidest: süsteemi tarkvara uuendamine, Apache paigaldamine ja töö kontroll, MySQL paigaldamine koos turvaseadistustega, PHP paigaldamine ja sidumine Apache/MySQL-iga, virtuaalhosti loomine konkreetsele lehele ning lõpuks kõigi komponentide koostöö kontrollimine testfailide (nt phpinfo()) abil.

### 2. PRAKTILINE OSA

#### 2.1. Töökeskkonna kirjeldus

Praktiline töö teostati virtuaalmasinas, kasutades virtualiseerimistarkvara VirtualBox. Operatsioonisüsteemiks on Ubuntu Server, mille peale paigaldati LAMP-keskkonna komponendid vastavalt käesoleva töö teoreetilises osas kirjeldatud järjekorrale.

– Operatsioonisüsteem: Ubuntu Server (kernel Linux ron-VirtualBox 7.0.0-31-generic). – Töökeskkond: virtuaalmasin VirtualBox tarkvaras.

– PHP versioon: PHP 8.5.4 koos Apache 2 Handleriga.

– MySQL versioon: MySQL 8.4.11-0ubuntu0.26.04.1.

– Serveri aadress: http://localhost (testimine teostati kohapeal virtuaalmasinas). 2.2. Operatsioonisüsteemi ettevalmistamine

Tegevuse eesmärk: Veenduda, et operatsioonisüsteemi tarkvarapakettide nimekiri ja paigaldatud paketid on ajakohased, enne kui alustatakse LAMP-komponentide paigaldamisega.

Kasutatud käsud ja seadistused:

```
sudo apt update
sudo apt upgrade
```

Selgitus: Käsk apt update uuendab kohaliku paketihalduri andmebaasi, tõmmates serveritest info uusimate saadaolevate tarkvaraversioonide kohta, ilma pakette endid veel uuendamata. Käsk apt upgrade paigaldab olemasolevate paketkide uued versioonid. See samm on vajalik, kuna hilisemate paigalduskäskude (apt install) käivitamisel kasutatakse värsket ja turvatud paketiinfot, mis vähendab riski, et paigaldatakse aegunud või turvaauke sisaldav tarkvaraversioon.

#### 2.3. Apache veebiserveri paigaldamine

Tegevuse eesmärk: Paigaldada Apache2 veebiserveri tarkvara ning kontrollida, et see on käivitunud ja kättesaadav veebilehitseja kaudu.

Kasutatud käsud ja seadistused:

```
sudo apt install apache2
sudo systemctl status apache2
```

![Ekraanipilt](images/img_01.png)

Joonis 1. Apache2 vaiketestileht aadressil http://localhost, virtuaalhosti konfiguratsioonifail ron.conf ning kataloogi /var/www/ron leht index.html.

Selgitus: Apache2 paigaldati paketihalduri apt kaudu ning selle teenuse olek kontrolliti käsuga systemctl status apache2, mis näitas, et teenus on aktiivne (active/running). Brauseris aadressile http://localhost pöördudes kuvati Apache2 vaikimisi tervituslehekülg „It works!", mis kinnitab, et veebiserver on paigaldatud õigesti, kuulab pordil 80 ja on valmis päringuid teenindama.

#### 2.4. MySQL andmebaasiserveri paigaldamine

Tegevuse eesmärk: Paigaldada MySQL andmebaasiserver, luua vajalikud andmebaasid ja kasutajad ning määrata neile sobivad õigused.

Kasutatud käsud ja seadistused:

```
sudo apt install mysql-server
sudo mysql
```

CREATE DATABASE RON_DATABASE;

CREATE USER 'ron'@'%' IDENTIFIED BY 'Qwerty1!';

GRANT ALL ON RON_DATABASE.* TO 'ron'@'%';

FLUSH PRIVILEGES;

![Ekraanipilt](images/img_02.png)

Joonis 2. Kasutajaõiguste (GRANT) käskude testimine ning andmebaasi RON_DATABASE ja kasutaja ron loomine MySQL käsurea klientprogrammis.

![Ekraanipilt](images/img_03.png)

Joonis 3. Andmebaaside nimekiri (SHOW DATABASES) ning tabeli TODO_LIST loomine ja esimese kirje lisamine.

Selgitus: MySQL server paigaldati ning selle tööd kontrolliti käsuga sudo mysql, mis avas ühenduse MySQL monitoriga (versioon 8.4.11). Loodi andmebaas RON_DATABASE ning kasutaja ron, kellele anti käsuga GRANT kõik õigused loodud andmebaasile. Töö käigus testiti õiguste andmist ka teisele kasutajale (remote_user), kus esines algul käsu süntaksiviga – sõna GRANT asemel kirjutati ekslikult GRAND, mistõttu server tagastas veateate ERROR 1064. Viga leiti ja parandati, misjärel käsk töötas korrektselt. Loodud andmebaasi olemasolu kinnitas käsk SHOW DATABASES, kus RON_DATABASE oli näha süsteemsete andmebaaside information_schema ja performance_schema kõrval. Seejärel loodi andmebaasis tabel TODO_LIST veergudega item_id (primaarvõti, automaatselt suureneva väärtusega) ja content, ning lisati sellesse INSERT-käsuga esimene testkirje.

#### 2.5. PHP paigaldamine

Tegevuse eesmärk: Paigaldada PHP koos Apache ja MySQL jaoks vajalike moodulitega, kontrollida PHP versiooni ning veenduda, et Apache suudab PHP-faile töödelda.

Kasutatud käsud ja seadistused:

```
sudo apt install php libapache2-mod-php php-mysql
sudo nano /var/www/html/info.php
```

<?php phpinfo(); ?>

![Ekraanipilt](images/img_04.png)Joonis 4. Faili info.php sisu ning selle avamisel kuvatud phpinfo() väljund, mis näitab paigaldatud PHP versiooni 8.5.4. Selgitus: PHP ja vajalikud laiendid (sh MySQL-i tugi) paigaldati paketihalduri kaudu. PHP töövõime kontrollimiseks loodi kataloogi /var/www/html testfail info.php sisuga <?php phpinfo(); ?>. Faili avamisel aadressil http://localhost/info.php kuvas Apache serveripoolselt

genereeritud lehe, mis sisaldas detailset ülevaadet PHP seadistusest – versioon PHP 8.5.4, serveri API Apache 2 Handler ning laaditud konfiguratsioonifailide loend. See tõestas, et Apache tunneb PHP-faile ära ja suudab neid enne kasutajale saatmist korrektselt töödelda.

#### 2.6. Virtuaalhosti seadistamine

Tegevuse eesmärk: Luua eraldi kataloog ja Apache virtuaalhosti konfiguratsioon uue veebilehe (domeen „ron") jaoks, et eristada seda vaikimisi veebilehest.

Kasutatud käsud ja seadistused:

```
sudo mkdir /var/www/ron
sudo nano /etc/apache2/sites-available/ron.conf
sudo a2ensite ron.conf
sudo systemctl reload apache2
```

![Ekraanipilt](images/img_05.png)

Joonis 5. Virtuaalhosti ron.conf abil majutatud lehekülg „ron website" brauseris aadressil http://localhost.

Selgitus: Loodi kataloog /var/www/ron ning selles fail index.html sisuga „Hello world!" ja täpsustava lausega lehe kohta. Konfiguratsioonifailis /etc/apache2/sites-available/ron.conf määrati ServerName ron, ServerAlias www.ron, DocumentRoot /var/www/ron ning vea- ja päringulogide asukohad. Sait aktiveeriti käsuga a2ensite ning Apache teenus laaditi käsuga systemctl reload uuesti sisse. Brauseris avanes lehekülg pealkirjaga „ron website", mis kuvas loodud index.html sisu, kinnitades, et Apache suunab päringud õigesti uude dokumendijuurde ja et virtuaalhosti seadistus töötab korrektselt.

#### 2.7. LAMP-serveri töö kontrollimine

Tegevuse eesmärk: Kontrollida, kas kõik LAMP-serveri komponendid (Apache, MySQL, PHP) töötavad koos, luues PHP rakenduse, mis loeb andmeid MySQL andmebaasist ja kuvab need veebilehel.

Kasutatud käsud ja seadistused:

```
SELECT * FROM RON_DATABASE.TODO_LIST;
sudo nano /var/www/ron/todo_list.php
```

$db = new PDO("mysql:host=localhost;dbname=$database", $user, $password); ![Ekraanipilt](images/img_06.png)

Joonis 6. Andmete kontroll SELECT-päringuga, PHP faili todo_list.php lähtekoodi väljavõte ning tulemus brauseris aadressil http://localhost/todo_list.php.

Selgitus: Enne rakenduse koostamist kontrolliti päringuga SELECT * FROM RON_DATABASE.TODO_LIST, et varem lisatud kirje andmebaasis olemas on. Seejärel koostati fail todo_list.php, mis loob PDO (PHP Data Objects) liidese abil ühenduse MySQL andmebaasiga, kasutades kasutajat ron ja tema parooli, päärib tabelist TODO_LIST kõik kirjed ning kuvab need HTML-nummerdatud loendina. Faili avamisel brauseris aadressil http://localhost/todo_list.php kuvati pealkiri „TODO" ning loend, mille esimeseks

elemendiks oli varem andmebaasi lisatud kirje „My first important item". See tulemus tõendab, et kõik neli LAMP-serveri komponenti – Linux, Apache, MySQL ja PHP – töötavad omavahel korrektselt koos: Apache võttis vastu päringu, edastas selle PHP-le, PHP lõi ühenduse MySQL-iga, luges andmed ning tagastas valmis HTML-lehe kasutaja veebilehitsejasse.

## KOKKUVÕTE

Töö eesmärk oli paigaldada ja seadistada Ubuntu baasil töötav LAMP-server ning dokumenteerida tegevused kirjaliku aruandena. Teoreetilises osas selgitati LAMP-serveri komponente (Linux, Apache, MySQL, PHP) ja seotud mõisteid (HTTP/HTTPS, IP-aadress ja port, virtuaalhost, dokumendijuur) ning kirjeldati, kuidas need komponendid koos töötavad, kui kasutaja avab PHP-d ja andmebaasi kasutava lehe.

Praktilises osas paigaldati ja seadistati Apache, MySQL ja PHP, loodi virtuaalhost domeenile „ron" ning kontrolliti komponentide koostoimimist PHP-PDO rakenduse abil, mis loeb andmeid MySQL andmebaasist ja kuvab need veebilehel. Kõik tegevused viidi lõpuni ning paigaldamine ja seadistamine õnnestus.

Iga komponendi tööd kontrolliti eraldi: Apache teenuse olek ja vaiketestleht, PHP seadistus phpinfo() kaudu, MySQL andmebaasi ja tabeli olemasolu SQL päringutega ning lõpuks kõigi komponentide koostöö töötava veebirakenduse kaudu.

Töö käigus tekkis üks probleem – MySQL kasutajaõiguste andmisel tehti süntaksiviga (GRAND OPTION õige GRANT OPTION asemel), mis parandati veateate põhjal. See näitas SQL-käskude täpse süntaksi ja veateadete diagnoosimise olulisust.

Töö andis praktilise arusaama, kuidas Linux, Apache, MySQL ja PHP koos toimivad, kuidas seadistada virtuaalhosti, hallata MySQL kasutajaid ja õigusi ning suhelda PHP PDO abil andmebaasiga – hea aluse edaspidiseks veebiarenduseks ja serverihalduseks.

KASUTATUD KIRJANDUS

How To Install LAMP Stack (Apache, MySQL, PHP) on Ubuntu | DigitalOcean

Kirje tüüp Veebilehekülg

Abstrakt Learn how to deploy a production-grade LAMP stack on Ubuntu. This guide walks through the optimised installation of Apache, MySQL, and PHP.

Keel en

URL https://www.digitalocean.com/community/tutorials/how-to-install-lamp-sta ck-on-ubuntu

Vaadatud 23.9.2026, 14:56:06

Lisamise aeg

23.9.2026, 14:56:06

Muudetud 23.9.2026, 14:56:06

## LISAD

## Lisa 1. Faili todo_list.php lähtekood

<?php

```
$user = "ron";
$password = "Qwerty1!";
$database = "example_database";
$table = "todo_list";
try {
$db = new PDO("mysql:host=localhost;dbname=$database", $user, $password); echo "<h2>TODO</h2><ol>";
foreach($db->query("SELECT content FROM $table") as $row) {
echo "<li>" . $row["content"] . "</li>";
}
echo "</ol>";
} catch (PDOException $e) {
echo "Viga andmebaasiga ühendumisel: " . $e->getMessage();
}
```

?>

Märkus: reaalses kasutuses tuleks andmebaasi kasutajanimi ja parool paigutada eraldi konfiguratsioonifaili või keskkonnamuutujatesse, mitte hoida neid otse lähtekoodis.

## Lisa 2. Virtuaalhosti konfiguratsioonifail ron.conf

<VirtualHost *:80>

ServerName ron

ServerAlias www.ron

ServerAdmin webmaster@localhost

DocumentRoot /var/www/ron

ErrorLog ${APACHE_LOG_DIR}/error.log

CustomLog ${APACHE_LOG_DIR}/access.log combined

</VirtualHost>
