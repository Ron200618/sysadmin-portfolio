# DHCP-serveri paigaldamine ja seadistamine

## SISSEJUHATUS

Selle töö eesmärk oli paigaldada ja seadistada DHCP Server PowerShelli abil ning kontrollida võrgu toimimist. Töö käigus seadistasin DHCP võrgu, kontrollisin Ubuntu ja Windowsi arvutite ühendust ning tegin Ubuntu arvutile IP-aadressi reserveeringu. Kõik vajalikud seadistused kontrollisin käsurealt.

### 1. DHCP SERVERI PAIGALDAMINE

Server

![Ekraanipilt](images/img_01.png)Joonis 1. DHCP Serveri rolli paigaldamine PowerShelli abil

Paigaldasin Windows Serverile DHCP Serveri rolli PowerShelli käsuga. Paigaldus lõppes edukalt.

### 2. DHCP VÕRGU SEADISTAMINE

Server

![Ekraanipilt](images/img_02.png)Joonis 2. DHCP võrguparameetrite seadistamine PowerShellis

Seadistasin DHCP võrgu jaoks vajalikud aadressid ja DNS-serveri.

Ubuntu masin

![Ekraanipilt](images/img_03.png)Joonis 3. Ubuntu arvuti võrguandmete kontroll

Kontrollisin Ubuntu võrguandmeid. Arvuti sai võrgust IP-aadressi.

Windows 11 klientimasin

![Ekraanipilt](images/img_04.png)5

Joonis 4. Windowsi arvuti võrguandmete kontroll

Kontrollisin Windowsi võrguandmeid ja IP-aadresse.

### 3. VÕRGUÜHENDUSE KONTROLL

Ubuntu masin

![Ekraanipilt](images/img_05.png)Joonis 5. Ühenduse kontroll Ubuntust Windowsi arvutisse

Kontrollisin Ubuntu arvutist ping-käsuga ühendust Windowsi arvutiga. Ühendus töötas. Windows 11 klientimasin

![Ekraanipilt](images/img_06.png)Joonis 6. Ühenduse kontroll Windowsist Ubuntu arvutisse

Kontrollisin ka Windowsi arvutist ühendust Ubuntu arvutiga. Kõik paketid jõudsid kohale.

### 4. UBUNTU IP-AADRESSI RESERVEERING

Server

![Ekraanipilt](images/img_07.png)Joonis 7. Ubuntu arvutile DHCP reserveeringu loomine PowerShellis

Lõin Ubuntu arvutile DHCP reserveeringu ja määrasin sellele IP-aadressi 192.168.56.5. Ubuntu masin

![Ekraanipilt](images/img_08.png)Joonis 8. Ubuntu võrguühenduse uuesti ühendamine

Pärast reserveeringu loomist ühendasin Ubuntu võrguühenduse uuesti, et uus IP-aadress rakenduks.

Ubuntu masin

![Ekraanipilt](images/img_09.png)

Joonis 9. Ubuntu reserveeritud IP-aadressi kontroll

Kontrollisin Ubuntu võrguandmeid uuesti. Ubuntu sai reserveeritud IP-aadressi 192.168.56.5.

## KOKKUVÕTE

Töö käigus paigaldasin DHCP Serveri PowerShelli abil ja seadistasin vajalikud võrguparameetrid. Kontrollisin Ubuntu ja Windowsi arvutite IP-aadresse ning nende omavahelist ühendust. Lisaks lõin Ubuntu arvutile DHCP reserveeringu ja kontrollisin, et määratud IP-aadress 192.168.56.5 rakendus.
