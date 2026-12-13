# Minecrafti serveri seadistamine ja haldus

## SISSEJUHATUS

### 1. OPERATSIOONISÜSTEEM JA ETTEVALMISTUS

### 2. SERVERI PAIGALDAMINE

### 3. ALGSEADISTAMINE

### 4. SERVERI KÄIVITAMINE JA KLIENDIGA ÜHENDAMINE

### 5. VARUNDAMINE JA AUTOMAATNE HALDUS

### 6. SYSTEMD TEENUSE SEADISTAMINE

### 7. TURVALISUS JA KASUTAJAROLLID

### 8. VARUKOOPIAST TAASTAMINE

### 9. LOGIDE ANALÜÜS JA TESTIMINE

### 10. KASUTUS- JA HALDUSJUHEND

### 11. LAHENDUSKÄIGU SELGITUS

## KOKKUVÕTE

## SISSEJUHATUS

Töö eesmärk oli paigaldada ja seadistada Linuxi keskkonda Minecrafti mänguserver ning õppida selle haldamist. Töö käigus seadistasin serveri, tulemüüri, varundamise, kasutajaõigused ja teenuse käivitamise. Lisaks kontrollisin serveri tööd, logisid, varukoopia taastamist ja lõin lihtsa automaatse tervisekontrolli.

### 1. OPERATSIOONISÜSTEEM JA ETTEVALMISTUS

Serveri operatsioonisüsteemina kasutasin Linuxit. Minecrafti kliendi jaoks paigaldasin SKlauncher'i ning serveri jaoks lõin eraldi kausta. Alustasin ka tulemüüri vajalike portide seadistamisega.

![Ekraanipilt](images/img_01.png)Joonis 1. SKlauncher'i allalaadimine Minecraft Java Editioni kasutamiseks

![Ekraanipilt](images/img_02.png)Joonis 2. Minecraft Java Editioni käivitamine

![Ekraanipilt](images/img_03.png)Joonis 3. Minecrafti serveri pordi avamine tulemüüris

![Ekraanipilt](images/img_04.png)Joonis 4. Minecrafti serverikausta loomine ja sellesse liikumine

### 2. SERVERI PAIGALDAMINE

Laadisin Minecrafti serverifaili serverikausta. Kasutasin screen-programmi püsiva terminaliseansi jaoks ning lisasin varundamise ajastuse crontab-i. Esimesel käivitamisel tuli lahendada EULA nõue.

![Ekraanipilt](images/img_05.png)Joonis 5. Minecrafti server.jar faili allalaadimine serverikausta

![Ekraanipilt](images/img_06.png)Joonis 6. Screen-programmi käivitamine püsiva terminaliseansi jaoks

![Ekraanipilt](images/img_07.png)Joonis 7. Automaatse varundamise ajastuse lisamine crontab-i

![Ekraanipilt](images/img_08.png)Joonis 8. Serveri esimene käivitus ja EULA-ga seotud veateade

### 3. ALGSEADISTAMINE

Muutsin serveri konfiguratsiooni ja seadistasin server.properties faili. Selles failis määratakse serveri põhilised tööparameetrid, näiteks port ja mängurežiim.

![Ekraanipilt](images/img_09.png)Joonis 9. Serveri seadistusfaili avamine muutmiseks

![Ekraanipilt](images/img_10.png)Joonis 10. Serveri seadistuse salvestamine pärast muudatuste tegemist

![Ekraanipilt](images/img_11.png)Joonis 11. server.properties faili algseadistamine

### 4. SERVERI KÄIVITAMINE JA KLIENDIGA ÜHENDAMINE

Käivitasin Minecrafti serveri Java käsuga ja kontrollisin serveri konsooli. Seejärel käivitasin Minecrafti kliendi, lisasin serveri Multiplayer-menüüsse ning kontrollisin, et mängija saab serveriga ühenduse.

![Ekraanipilt](images/img_12.png)Joonis 12. Minecrafti serveri käivitamine Java käsuga

![Ekraanipilt](images/img_13.png)Joonis 13. Serveri konsoolis kuvatavad halduskäsud

![Ekraanipilt](images/img_14.png)Joonis 14. SKlauncher'i kasutamine Minecrafti kliendi käivitamiseks

![Ekraanipilt](images/img_15.png)Joonis 15. Minecrafti server on Multiplayer-menüüs nähtav

![Ekraanipilt](images/img_16.png)Joonis 16. Serveri aadressi 127.0.0.1 lisamine kliendis

![Ekraanipilt](images/img_17.png)Joonis 17. Edukas ühendus Minecrafti serverisse

### 5. VARUNDAMINE JA AUTOMAATNE HALDUS

Lõin backup.sh skripti ja eraldi varukoopiate kausta. Skript võimaldab Minecrafti maailma failidest varukoopia teha ning seda saab ajastada cron-i abil.

![Ekraanipilt](images/img_18.png)Joonis 18. Varundusskripti backup.sh sisu

![Ekraanipilt](images/img_19.png)Joonis 19. Varukoopiate kausta loomine ja varundusskripti ettevalmistamine

### 6. SYSTEMD TEENUSE SEADISTAMINE

Lõin minecraft.service teenuse, et serverit saaks hallata systemctl käskudega. Nii saab serverit käivitada, peatada, taaskäivitada ja selle olekut kontrollida.

![Ekraanipilt](images/img_20.png)Joonis 20. Minecrafti systemd teenuse minecraft.service seadistamine

![Ekraanipilt](images/img_21.png)Joonis 21. systemd seadistuse uuesti laadimine ja Minecrafti teenuse käivitamine![Ekraanipilt](images/img_22.png)

Joonis 22. Minecrafti teenuse oleku kontroll systemctl käsuga

### 7. TURVALISUS JA KASUTAJAROLLID

Seadistasin UFW tulemüüri ja lubasin vajalikud pordid. Dokumentatsioonis on näha Minecrafti pordi 25565 ning SSH pordi 22 lubamine. Lisaks lisasin käsu Minecrafti administraatori ehk operaatori õiguse andmiseks.

![Ekraanipilt](images/img_23.png)Joonis 23. UFW tulemüüri lubamine

![Ekraanipilt](images/img_24.png)Joonis 24. Minecrafti pordi 25565 lubamine tulemüüris

![Ekraanipilt](images/img_25.png)Joonis 25. SSH pordi 22 ja Minecrafti pordi 25565 lubamine

![Ekraanipilt](images/img_26.png)Joonis 26. UFW tulemüüri reeglite kontroll

![Ekraanipilt](images/img_27.png)Joonis 27. Minecrafti administraatori ehk operaatori õiguse andmise käsk

### 8. VARUKOOPIAST TAASTAMINE

Proovisin serverit varukoopiast taastada. Esimesel katsel tekkis failitee viga, mille järel kontrollisin logi ja varukoopiaid ning taastatud world-kausta olemasolu.

![Ekraanipilt](images/img_28.png)Joonis 28. Serveri logifailide vaatamine ja varukoopiast taastamise esimene katse ![Ekraanipilt](images/img_29.png)Joonis 29. Serveri logi analüüs ning veateate tuvastamine

![Ekraanipilt](images/img_30.png)Joonis 30. Varukoopia skripti käivitamine ja taastatud world-kausta kontroll

### 9. LOGIDE ANALÜÜS JA TESTIMINE

Lõin healthcheck.sh skripti serveri automaatseks kontrollimiseks. Skript kontrollib Minecrafti porti 25565 ning testimisel kinnitas tulemus, et port on avatud ja aktiivne.

![Ekraanipilt](images/img_31.png)Joonis 31. Automaatse tervisekontrolli skripti healthcheck.sh sisu

![Ekraanipilt](images/img_32.png)Joonis 32. Healthcheck-skriptile käivitusõiguse andmine

![Ekraanipilt](images/img_33.png)Joonis 33. Tervisekontrolli tulemus: port 25565 on avatud ja aktiivne

### 10. KASUTUS- JA HALDUSJUHEND

Serveri olekut saab kontrollida käsuga „sudo systemctl status minecraft“. Teenuse saab käivitada käsuga „sudo systemctl start minecraft“, peatada käsuga „sudo systemctl stop minecraft“ ja taaskäivitada käsuga „sudo systemctl restart minecraft“. Tulemüüri reegleid saab vaadata käsuga „sudo ufw status“. Varukoopia loomiseks kasutatakse backup.sh skripti.

Minecrafti klient ühendatakse serveriga Multiplayer-menüüst serveri aadressi kaudu.

### 11. LAHENDUSKÄIGU SELGITUS

Linux sobib mänguserveri jaoks, sest seda saab mugavalt hallata terminalist ning cron ja systemd võimaldavad tegevusi automatiseerida. UFW tulemüüriga saab lubada ainult vajalikud pordid. Varundusskript aitab säilitada maailma faile ning systemd lihtsustab serveri igapäevast haldamist. Healthcheck-skript kontrollib automaatselt, kas Minecrafti port on avatud ja server töötab.

## KOKKUVÕTE

Töö käigus paigaldasin ja seadistasin Linuxi keskkonda Minecrafti mänguserveri. Seadistasin serveri konfiguratsiooni, kliendi ühenduse, tulemüüri, kasutajaõigused, varundamise, systemd teenuse ning automaatse tervisekontrolli. Testimise käigus kontrollisin serveri ühendust, logisid ja varukoopia taastamist ning dokumenteerisin ka taastamisel tekkinud vea.
