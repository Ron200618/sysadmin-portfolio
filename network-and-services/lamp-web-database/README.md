# LAMP-veebileht ja andmebaasid

## SISSEJUHATUS

Töö eesmärk on seadistada eelmises praktilises töös paigaldatud LAMP-serveri (Linux, Apache, MySQL, PHP) põhjal veebileht, mis töötab oma domeeninimega, ning luua MySQL andmebaasid ja tabelid, mille sisu kuvatakse ja mida täiendatakse PHP skriptide abil. Töö on jätk dokumentatsioonile „LAMP-serveri paigaldamine ja seadistamine Ubuntu operatsioonisüsteemis“ ning kasutab sama töökeskkonda.

Ülesande kohaselt tuli seadistada sait aadressil lubek.logitpe24.ee, luua kaks andmebaasi (üks sünnikuupäeva ja nime kolme esimese tähe järgi, teine lemmikvärvi järgi), lisada neisse tabelid asjade, piltide ja lemmiktoitudega ning koostada veebilehed andmete kuvamiseks ja lisamiseks, sh pildi üleslaadimiseks failina.

Töö koosneb teoreetilisest osast, kus selgitatakse töös kasutatud mõisteid, ja praktilisest osast, kus on kirjeldatud kõik tehtud tegevused koos käskude, ekraanipiltide ja selgitustega. Töö on vormistatud samal põhimõttel nagu eelnev dokumentatsioon.

### 1. TEOREETILINE OSA

#### 1.1. LAMP-stack

LAMP on lühend neljast koos kasutatavast vabavaralisest tehnoloogiast: Linux (operatsioonisüsteem), Apache (veebiserver), MySQL (andmebaasiserver) ja PHP (serveripoolne skriptimiskeel). Apache võtab brauserilt päringu vastu, PHP genereerib selle põhjal dünaamilise sisu ning MySQL salvestab ja annab kätte rakenduse andmed. Selle tulemusena tekib veebilehe sisu iga päringu korral andmebaasist, mitte ei ole püsivalt fikseeritud.

#### 1.2. Virtuaalhost ja domeen

Virtuaalhost võimaldab ühel Apache serveril majutada mitut veebilehte, millest igaühel on oma konfiguratsioon ja dokumendijuur. Dokumendijuur (DocumentRoot) on kataloog, kust Apache otsib veebilehe faile. Päringu jaoks õige virtuaalhosti valib Apache direktiivi ServerName järgi, milleks on veebilehe domeeninimi (käesolevas töös lubek.logitpe24.ee). Virtuaalhosti konfiguratsioon asub kataloogis /etc/apache2/sites-available ning aktiveeritakse käsuga a2ensite.

#### 1.3. MySQL, andmebaasid ja kasutajaõigused

MySQL on relatsiooniline andmebaasihaldussüsteem, mis salvestab andmed tabelitesse ning kasutab päringukeelt SQL. Andmebaasi luuakse käsuga CREATE DATABASE, tabel käsuga CREATE TABLE, kirjeid lisatakse käsuga INSERT ja muudetakse käsuga UPDATE. Rakendus ei tohiks andmebaasiga ühenduda administraatorikontoga, vaid eraldi kasutajaga, kellele on käsuga GRANT antud õigused ainult vajalikele andmebaasidele. Märgistik utf8mb4 tagab, et andmebaasis saab korrektselt hoida ka eesti tähti (õ, ä, ö, ü) ja muid Unicode’i märke.

#### 1.4. BLOB-andmetüüp piltide salvestamiseks

BLOB (Binary Large Object) on andmetüüp binaarandmete, näiteks piltide hoidmiseks otse andmebaasis.Veebilehel kuvatakse andmebaasist loetud pilt, kodeerides binaarandmed base64-vormingusse ja lisades need HTML-i img-elemendi src-atribuuti kujul data:image/png;base64,… .

#### 1.5. PHP PDO ja vormid

PDO (PHP Data Objects) on PHP andmebaasiliides, mille kaudu ühendutakse andmebaasiga ühtse programmeerimisliidese abil. Funktsiooniga htmlspecialchars välditakse andmebaasist loetud teksti käitlemist HTML-koodina (XSS-rünnakute ennetamine). Andmete lisamiseks veebilehelt kasutatakse HTML-vormi, mille meetod on POST; faili üleslaadimisel peab vormi atribuut enctype olema multipart/form-data ning faili ajutine asukoht serveris on kättesaadav massiivis $_FILES. Faili sisu loetakse funktsiooniga file_get_contents ning salvestatakse andmebaasi.

### 2. PRAKTILINE OSA

#### 2.1. Töökeskkonna kirjeldus ja ülevaade

Töö tehti samas VirtualBoxi virtuaalmasinas, kus töötab Ubuntu ja sellele eelmises töös paigaldatud LAMP-keskkond (hostinimi ron-VirtualBox). Veebilehe aadressiks seati lubek.logitpe24.ee ning dokumendijuureks /var/www/lubek.logitpe24.ee. Töös loodud andmebaasid ja tabelid on kokku võetud allolevas tabelis.

| Andmebaas | Tabel | Väljad Veebileht |
| --- | --- | --- |
| augustron | asjad | Nr, Nimetus, Kogus asjad.php |
| augustron | pildid | ID, nimetus, pilt (BLOB) vabateema.php |
| must | toidud | ID, nimetus, hind, kogus, pilt<br>vaate.php<br>(MEDIUMBLOB) |

Tabel 1. Töös loodud andmebaasid, tabelid ja neid kuvavad veebilehed.

#### 2.2. LAMP-stacki paigaldamine

Tegevuse eesmärk: Paigaldada Apache, MySQL ja PHP ning veenduda, et teenused käivituvad süsteemi käivitamisel automaatselt.

Kasutatud käsud ja seadistused:

```
sudo apt update
sudo apt install -y apache2 mysql-server php libapache2-mod-php php-mysql sudo systemctl enable --now apache2 mysql
```

![Ekraanipilt](images/img_01.png)Joonis 1. LAMP-komponentide paigaldamine ja teenuste käivitamine.

Selgitus: Esmalt uuendati käsuga apt update paketiinfo. Seejärel paigaldati ühe käsuga Apache, MySQL-server, PHP ning moodulid libapache2-mod-php (PHP töötlemine Apache’s) ja php-mysql (PHP ühendus MySQL-iga). Võti -y kinnitab paigalduse automaatselt. Käsk systemctl enable now käivitab teenused kohe ja seadistab need käivituma ka serveri taaskäivitamisel.

#### 2.3. Veebilehe domeeni ja virtuaalhosti seadistamine

Tegevuse eesmärk: Seadistada sait nii, et selle aadressiks oleks lubek.logitpe24.ee ehk perekonnanimi.rühm.ee.

Kasutatud käsud ja seadistused:

```
sudo mkdir /var/www/lubek.logitpe24.ee
sudo chown -R ron:www-data /var/www/lubek.logitpe24.ee
sudo nano /etc/apache2/sites-available/lubek.logitpe24.ee.conf
sudo a2ensite lubek.logitpe24.ee.conf sudo a2dissite 000-default.conf sudo systemctl reload apache2
```

![Ekraanipilt](images/img_02.png)![Ekraanipilt](images/img_03.png)Joonis 2. Dokumendijuure kataloogi loomine ja selle omaniku määramine.

![Ekraanipilt](images/img_04.png)![Ekraanipilt](images/img_05.png)Joonis 3. Virtuaalhosti konfiguratsioonifaili loomine ja selle sisu.

![Ekraanipilt](images/img_06.png)Joonis 4. Saidi aktiveerimine ja Apache seadistuse uuesti laadimine.

Selgitus: Dokumendijuure jaoks loodi kataloog /var/www/lubek.logitpe24.ee. Käsuga chown -R määrati kataloogi omanikuks kasutaja ron ja grupiks www-data, et kasutaja saaks faile ise muuta ning Apache neid lugeda. Virtuaalhosti failis määrati ServerName lubek.logitpe24.ee ja DocumentRoot selle kataloogi peale. Direktiiv Directory lubab kataloogile ligipääsu (Require all granted) ja .htaccess-failide kasutamise (AllowOverride All). Sait aktiveeriti käsuga

a2ensite; vaikesait 000-default oli juba keelatud (teade „Site 000-default already disabled“), seega a2dissite muudatust ei teinud. Lõpuks laaditi Apache seadistus käsuga systemctl reload uuesti sisse.

#### 2.4. Andmebaaside ja andmebaasikasutaja loomine

Tegevuse eesmärk: Luua kaks andmebaasi ja eraldi kasutaja, kellele antakse õigused ainult nendele andmebaasidele.

Kasutatud käsud ja seadistused:

```
sudo mysql CREATE USER 'Ron'@'localhost' IDENTIFIED BY 'Ron1234!'; GRANT ALL ON augustron.* TO 'Ron'@'localhost';
```

GRANT ALL ON must.* TO 'Ron'@'localhost';

FLUSH PRIVILEGES;

ALTER USER 'Ron'@'localhost' IDENTIFIED BY 'Ron1234!';

CREATE DATABASE augustron CHARACTER SET utf8mb4;

CREATE DATABASE must CHARACTER SET utf8mb4;

![Ekraanipilt](images/img_07.png)

![Ekraanipilt](images/img_08.png)Joonis 5. MySQL kliendi avamine ning kasutaja Ron loomine ja õiguste andmine.

![Ekraanipilt](images/img_09.png)Joonis 6. Kasutaja parooli kinnitamine käsuga ALTER USER ja õiguste uuendamine.

![Ekraanipilt](images/img_10.png)![Ekraanipilt](images/img_11.png)Joonis 7. Andmebaaside augustron ja must loomine.

Selgitus: Andmebaasi nimeks valiti augustron (sünnikuu august ja nime kolm esimest tähte ron) ja lemmikvärvi põhjal must. Mõlemad loodi märgistikuga utf8mb4. Rakenduse jaoks loodi kasutaja Ron, kes saab ühenduda ainult kohalikust masinast (localhost) ning kellele anti käsuga GRANT ALL õigused ainult nendele kahele andmebaasile. Käsk FLUSH PRIVILEGES laeb õigused uuesti mällu. Hiljem kinnitati kasutaja parool käsuga ALTER USER ning õigused anti ja uuendati uuesti, et PHP-ühendus kindlasti töötaks.

#### 2.5. Esimene tabel „asjad“ ja skript asjad.php

Tegevuse eesmärk: Luua andmebaasis augustron tabel asjad (Nr, Nimetus, Kogus) ruumis olevate asjade loeteluga ning kuvada see veebilehel.

Kasutatud käsud ja seadistused:

INSERT INTO asjad (Nimetus, Kogus) VALUES ('pliiats',2),('särk',4),('arvuti',1),('lamp',1),('tool',2),

```
('laps1',1),('laps2',12),('laps3',1),('laps4',1),('laps5',3);
```

UPDATE asjad SET Nimetus='laud' WHERE Nr=6;

UPDATE asjad SET Nimetus='raamat' WHERE Nr=7;

UPDATE asjad SET Nimetus='hiir' WHERE Nr=8;

UPDATE asjad SET Nimetus='klaviatuur' WHERE Nr=9;

UPDATE asjad SET Nimetus='kruus' WHERE Nr=10;

![Ekraanipilt](images/img_12.png)Joonis 8. Kümne kirje lisamine tabelisse asjad.

![Ekraanipilt](images/img_13.png)Joonis 9. Ajutiste nimetuste (laps1–laps5) asendamine õigete asjadega käsuga UPDATE.

Andmebaasiga ühendumiseks koostati fail db.php, mis sisaldab funktsiooni yhenda(). Funktsioon võtab parameetriks andmebaasi nime, loob PDO ühenduse (märgistik utf8mb4) ja seab vigade käsitlemise režiimi ERRMODE_EXCEPTION. Tänu sellele saab sama faili kasutada kõigis veebilehtedes, andes ette vajaliku andmebaasi.

![Ekraanipilt](images/img_14.png)Joonis 10. Ühendusfunktsioon yhenda() failis db.php.

Faili asjad.php laeb ühenduse faili, ühendub andmebaasiga augustron ning küsib tabelist asjad kõik read järjestatuna veeru Nr järgi. Iga rida kuvatakse HTML-tabeli reana, kusjuures tekstiväli Nimetus läbib funktsiooni htmlspecialchars.

![Ekraanipilt](images/img_15.png)Joonis 11. Skript asjad.php.

![Ekraanipilt](images/img_16.png)Joonis 12. Failide omaniku ja grupi uuesti määramine pärast uute failide loomist.

Selgitus: Esimeses INSERT-käsus lisati korraga kümme kirjet; veerg Nr täitub automaatselt (AUTO_INCREMENT), mistõttu seda käsus ei määrata. Kirjed 6–10 sisestati esialgu nimedega laps1–laps5, mis hiljem asendati käskudega UPDATE tegelike asjade nimedega (laud, raamat, hiir, klaviatuur, kruus). Käsk chown -R ron:www-data tagab, et uued failid kuuluvad õigele kasutajale ja grupile.

#### 2.6. Teine tabel „pildid“ ja skript vabateema.php

Tegevuse eesmärk: Luua tabel pildid (ID, nimetus, pilt) ja lisada sinna kümme pilti vabalt valitud teemal. Teemaks valiti riigilipud.

Kasutatud käsud ja seadistused:

CREATE TABLE pildid (

ID INT AUTO_INCREMENT PRIMARY KEY,

nimetus VARCHAR(255),

pilt BLOB

```
);
sudo mysql augustron -e "SELECT COUNT(*) FROM pildid; SELECT ID, nimetus FROM pildid;" file ~/pildid/*.png
```

![Ekraanipilt](images/img_17.png)

Joonis 13. Tabeli pildid loomine (esimesel katsel oli käsus kirjaviga CRETE). Tabelisse lisati kümne riigi lipp: Eesti, Soome, Rootsi, Norra, Taani, Saksamaa, Prantsusmaa, Itaalia, Hispaania ja Suurbritannia. Pildifailid asuvad kodukataloogis ~/pildid ning on PNG-vormingus (laiusega 80 pikslit), mida kinnitas käsk file. Kirjete arvu ja nimetusi kontrolliti käsurealt; pilte terminalis kuvada ei saa, seetõttu päriti ainult veerud ID ja nimetus.

![Ekraanipilt](images/img_18.png)Joonis 14. Kirjete arvu (10) ja nimetuste kontroll tabelis pildid.

![Ekraanipilt](images/img_19.png)Joonis 15. Pildifailide vormingu kontroll käsuga file.

Skript vabateema.php loeb tabelist pildid kõik read järjestatuna ID järgi ja kuvab need tabelina, kus pilt on esitatud base64-kodeeringus img-elemendina (kõrgus 40 pikslit).

![Ekraanipilt](images/img_20.png)Joonis 16. Skript vabateema.php.

![Ekraanipilt](images/img_21.png)

Joonis 17. Veebileht vabateema.php: kümme riigilippu tabelis.

Selgitus: Veerg pilt on tüüpi BLOB, kuhu salvestati pildifailide binaarsisu. Kuna ühegi lipu pilt ei ole suurem kui 64 KB, piisab selle tüübi mahust. Veebilehel kuvati kõik kümme lippu ja nende nimetused, mis kinnitab, et pildid on andmebaasi õigesti salvestatud ja PHP suudab neid lugeda.

2.7. Lemmiktoitude tabel „toidud“ ja vorm andmete lisamiseks Tegevuse eesmärk: Luua andmebaasis must tabel toidud (ID, nimetus, hind, kogus, pilt) ning veebileht vaate.php, mille abil saab tabelisse lisada uusi toite koos pildiga nii lingi kui ka failina.

Kasutatud käsud ja seadistused:

USE must;

CREATE TABLE toidud (

ID INT AUTO_INCREMENT PRIMARY KEY,

nimetus VARCHAR(255),

hind DECIMAL(6,2),

kogus INT, pilt MEDIUMBLOB

```
);
```

![Ekraanipilt](images/img_22.png)

Joonis 18. Tabeli toidud loomine andmebaasis must.

Skript vaate.php ühendub andmebaasiga must. Kui leht avatakse POST-päringuga, loeb skript vormist välja nimetuse, hinna ja koguse ning teisendab need sobivasse tüüpi (trim, float, int). Kui kasutaja on valinud pildifaili ja üleslaadimisel vigu ei ole, loetakse faili sisu funktsiooniga file_get_contents ning salvestatakse veergu pilt; muul juhul jääb pilt tühjaks (null).

![Ekraanipilt](images/img_23.png)Joonis 19. Skript vaate.php: andmete vastuvõtmine ja pildi lugemine üleslaaditud failist.

Lehel on kaks vormi: esimene lisab toidu pildi URL-i kaudu, teine laeb pildi üles failina. Viimase vormi näitel lisati toit „Jäätis“ hinnaga 3 € ja kogusega 1 ning pilt valiti kohalikust failist.

![Ekraanipilt](images/img_24.png)Joonis 20. Veebileht vaate.php andmete lisamise vormidega.

![Ekraanipilt](images/img_25.png)Joonis 21. Toidu lisamine vormi kaudu koos pildifaili üleslaadimisega.

Lõpptulemusena kuvab leht „Minu lemmiktoidud“ tabelit automaatse nummerdamise (ID), toidu nimetuse, hinna (eurodes), koguse ja pildiga.

![Ekraanipilt](images/img_26.png)

Joonis 22. Veebileht „Minu lemmiktoidud“ (Pitsa, Lasagna, Tiramisu, Jäätis jt). Selgitus: Hind on tüüpi DECIMAL(6,2), mis sobib rahasummade jaoks, sest salvestab täpsed väärtused kahe komakohaga. Pildi veerg on MEDIUMBLOB, kuna toitude fotod on suuremad kui lipud. Vormi kaudu lisatud kirje ilmus tabelisse automaatselt järgmise ID-ga, mis tõestab, et andmete lisamine ja kuvamine töötavad.

## KOKKUVÕTE

Töö eesmärk oli seadistada LAMP-serveris oma domeeninimega veebileht ning luua andmebaasid ja tabelid, mille sisu kuvatakse ja mida saab veebilehelt täiendada. Eesmärk saavutati: sait töötab aadressil lubek.logitpe24.ee, andmebaasidesse augustron ja must loodi kolm tabelit (asjad, pildid ja toidud) ning veebilehed asjad.php, vabateema.php ja vaate.php kuvavad nende sisu.

Töö käigus õpiti looma Apache virtuaalhosti eraldi dokumendijuurega, andma MySQL kasutajale õigusi ainult vajalikele andmebaasidele, salvestama pilte BLOB-tüüpi veergudesse ning kuvama neid base64-kodeeringus. Samuti õpiti tegema vormi, mis lisab andmeid ja üleslaaditud pildifaile andmebaasi. Ühenduse loomine eraldati faili db.php, mis vähendab korduvat koodi.

Töö käigus tekkis väike probleem: tabeli pildid loomisel kirjutati käsus CREATE asemel kogemata CRETE, mistõttu server käsku ei tundnud. Viga parandati ja tabel loodi õigesti. See näitas jällegi, kui oluline on SQL-käskude täpne süntaks.

KASUTATUD KIRJANDUS

```
Install LAMP Stack on Ubuntu: Complete Guide | DigitalOcean. (s.a.). Salvestatud 1. oktoober 2026
```

https://www.digitalocean.com/community/tutorials/how-to-install-linux-apache-mys ql-php-lamp-stack-on-ubuntu-16-04

How To Use the MySQL BLOB Data Type to Store Images with PHP on Ubuntu 18.04 | DigitalOcean. (s.a.). Salvestatud 1. oktoober 2026

https://www.digitalocean.com/community/tutorials/how-to-use-the-mysql-blob-data type-to-store-images-with-php-on-ubuntu-18-04

How to Install MySQL on Ubuntu – Step-by-Step Guide | DigitalOcean. (s.a.). Salvestatud 1. oktoober 2026

https://www.digitalocean.com/community/tutorials/how-to-install-mysql-on-ubuntu 20-04
