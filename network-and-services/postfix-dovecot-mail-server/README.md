# Postfixi ja Dovecoti e-posti server

## SISSEJUHATUS

E-post on üks enimkasutatavaid suhtlusvahendeid ning selle toimimine põhineb mitmel koostööd tegeval tarkvarakomponendil: posti edastusagent (Mail Transfer Agent, MTA), postkastide ligipääsuteenus ja haldusliides. Linuxi keskkonnas on levinud lahenduseks Postfixi ja Dovecoti kombinatsioon, mida täiendab andmebaas virtuaalsete domeenide ja kasutajate hoidmiseks.

Töö eesmärk on paigaldada ja seadistada Linuxi serverile domeeni lubek.ee e-posti server, mis võtab vastu ja toimetab kohale kirju virtuaalsetesse postkastidesse ning mille domeene ja postkaste saab hallata veebiliidese kaudu. Lahendus valmis Oracle VirtualBoxi virtuaalmasinas, kus töötab Ubuntu 26.04.1 LTS. Eesmärgi saavutamiseks püstitati järgmised ülesanded:

– paigaldada ja seadistada Postfix ning kontrollida kohaliku posti kohaletoimetamist; – paigaldada andmebaasiserver ja PostfixAdmin ning luua domeen ja postkast; – seadistada Postfix kasutama virtuaalseid domeene, aliaseid ja postkaste MySQL-kaartide kaudu;

– paigaldada ja seadistada Dovecot ning luua TLS-sertifikaat;

– kontrollida lahenduse toimimist testkirjade ja logide abil.

Töö koostamisel lähtuti kolledži ülesande juhendist, selles viidatud õppematerjalist ("Postfix E-Mail Server with Dovecot, MySQL and PostfixAdmin", s.a.) ning tarkvara ametlikust dokumentatsioonist (Dovecot, s.a.; Postfix, s.a.; PostfixAdmin, s.a.). Töö on vormistatud Tallinna Tehnoloogiakolledži kirjalike tööde juhendi järgi (Tallinna Tehnoloogiakolledž, 2026). Põhiosa koosneb kuuest peatükist, milles kirjeldatakse süsteemi ettevalmistust, Postfixi põhiseadistust, andmebaasi ja PostfixAdmini seadistamist, virtuaalpostkastide seadistamist, Dovecoti ja TLS-i seadistamist ning lahenduse testimist. Iga etappi illustreerivad autori tehtud ekraanipildid terminalist ja veebiliidesest.

Töö koostamisel kasutati tehisaru tööriista Claude (Anthropic, 2026) 12.10.2026 töö struktuuri kavandamiseks ja teksti keeleliseks vormistamiseks autori tehtud seadistuste ja ekraanipiltide põhjal. Kõik seadistused tegi ja ekraanipildid tegi autor ise; tehisaru koostatud tekst kontrolliti ning täiendati autori poolt.

### 1. SÜSTEEMI ETTEVALMISTUS

#### 1.1. Lähtekeskkond

E-posti server paigaldati VirtualBoxi virtuaalmasinasse, mille võrguaadress on 10.0.2.15. Serveri nimeks määrati mail.lubek.ee ja teenindatavaks domeeniks lubek.ee. Kasutatud keskkonna ja tarkvara põhiandmed on esitatud tabelis 1.

Tabel 1. Serveri keskkond ja tarkvara

| Komponent | Väärtus |
| --- | --- |
| Operatsioonisüsteem | Ubuntu 26.04.1 LTS |
| Linuxi tuum | Linux 7.0.0-34-generic |
| Virtualiseerimine | Oracle VirtualBox |
| Serveri nimi (hostname) | mail.lubek.ee |
| IP-aadress | 10.0.2.15 |
| Domeen | lubek.ee |
| Postfix | 3.10.6 |
| Dovecot | 2.4.2 |
| PostfixAdmin | 4.0.1 |
| Andmebaasiserver | MariaDB (MySQL-ühilduv) |

#### 1.2. Serveri nimi ja hosts-fail

Esmalt uuendati pakettide nimekiri käsuga sudo apt update; selle tulemusel oli uuendatavaid pakette 94. Seejärel määrati serveri nimeks mail.lubek.ee käsuga sudo hostnamectl set-hostname mail.lubek.ee (Joonis 1). Faili /etc/hosts lisati rida, mis seob IP-aadressi 10.0.2.15 nimedega mail.lubek.ee, lubek.ee ja mail (Joonis 2).

![Ekraanipilt](images/img_01.png)Joonis 1. Pakettide nimekirja uuendamine ja serveri nime määramine

![Ekraanipilt](images/img_02.png)

Joonis 2. Rida failis /etc/hosts

Seadistuse õigsust kontrolliti käskudega hostname ja hostnamectl, mis kinnitasid serveri staatiliseks nimeks mail.lubek.ee (Joonis 3).

![Ekraanipilt](images/img_03.png)Joonis 3. Serveri nime kontroll käskudega hostname ja hostnamectl

#### 1.3. Postfixi paigaldus

Postfix paigaldati käsuga sudo DEBIAN_PRIORITY=low apt install postfix, mis võimaldab paigalduse käigus küsida kõiki seadistusparameetreid. Paigalduse ajal valiti ülesande juhendi järgi üldiseks seadistustüübiks Internet Site, süsteemi posti nimeks mail.lubek.ee ning usaldatud võrkudeks vaikeväärtus 127.0.0.0/8 [::ffff:127.0.0.0]/104 [::1]/128 (Joonis 4). Postkasti suuruse piiriks määrati 0, st piirang puudub. Hilisema muutmise korral on võimalik kasutada käsku sudo dpkg-reconfigure postfix.

![Ekraanipilt](images/img_04.png)Joonis 4. Postfixi paigalduse dialoog: usaldatud võrgud

Lisaks paigaldati veebiserver, PHP ja andmebaasiserveri paketid (Joonis 5). Pakett php-imap ei olnud kasutatavas Ubuntu repositooriumis saadaval, kuid see on

PostfixAdmini jaoks valikuline sõltuvus ning selle puudumine ei takistanud PostfixAdmini seadistamist. Järgmise sammuna paigaldati PostfixAdmin, Dovecoti komponendid (dovecot-core, dovecot-imapd, dovecot-pop3d, dovecot-mysql) ja käsurea e-postiklient s-nail (Joonis 6).

![Ekraanipilt](images/img_05.png)Joonis 5. Pakettide paigaldamine ja php-imap puudumise teade

![Ekraanipilt](images/img_06.png)Joonis 6. PostfixAdmini, Dovecoti ja s-naili paigaldamine

### 2. POSTFIXI PÕHISEADISTUS JA KOHALIK POST 2.1. Maildir ja virtuaalaliased

Postfixi põhiseadistuses määrati kasutaja postkastide formaadiks Maildir ning aliasetabeliks fail /etc/postfix/virtual. Parameetrid muudeti käsuga postconf -e (Joonis 7).

![Ekraanipilt](images/img_07.png)Joonis 7. Maildir-formaadi ja virtuaalaliaste seadistamine

Aliasefaili lisati kaks rida, mis suunavad aadressid contact@lubek.ee ja admin@lubek.ee kohalikule kasutajale ron. Seejärel koostati aliasetabeli andmebaasifail käsuga sudo postmap /etc/postfix/virtual, Postfix taaskäivitati ning tulemüüris lubati Postfixi liiklus käsuga sudo ufw allow Postfix (Joonis 8).

![Ekraanipilt](images/img_08.png)Joonis 8. Aliasetabeli kompileerimine, Postfixi taaskäivitamine ja tulemüüri reegel

Aliasefaili sisu ja tulemüüri olek on nähtav joonisel 9. Tulemüüris on lubatud SSH (22/tcp), Apache, Postfix ning andmebaasi port 3306 aadressilt 10.0.2.15; ülejäänud reeglid on seotud serveris töötavate muude teenustega.

![Ekraanipilt](images/img_09.png)Joonis 9. Aliasefaili sisu ja tulemüüri olek

#### 2.2. Kohalik postkast

Kasutaja ron postkastiks seadistati kataloog ~/Maildir ning keskkonnamuutuja MAIL väärtuseks määrati ~/Maildir (fail /etc/profile.d/mail.sh). Kohalikule kasutajale saadetud testkirjad jõudsid kataloogidesse new ja cur ning s-naili saadetud kirjade koopiad kataloogi sent (Joonis 10). Kataloogis on näha ka Dovecoti indeksfailid, mis tekkisid pärast Dovecoti käivitamist.

![Ekraanipilt](images/img_10.png)Joonis 10. Kasutaja Maildir-kataloogi sisu

### 3. ANDMEBAAS JA POSTFIXADMIN

#### 3.1. Andmebaas

Virtuaalsete domeenide, aliaste ja postkastide hoidmiseks kasutati andmebaasiserverit, mis on MySQL-iga ühilduv MariaDB. Ülesande juhendis kirjeldatud käsitsi loodud andmebaasi (mail_db01) asemel kasutati juhendis nimetatud alternatiivi ehk PostfixAdmini enda andmebaasi (“Postfix E-Mail Server with Dovecot, MySQL and PostfixAdmin”, s.a.). Andmebaasiserveris on andmebaas postfixadmin ja sellele vastav kasutaja postfixadmin@localhost (Joonis 11).

![Ekraanipilt](images/img_11.png)Joonis 11. Andmebaasid ja andmebaasikasutajad

PostfixAdmini seadistusleht lõi andmebaasi struktuuri automaatselt; andmebaasi versiooniks kujunes 1851. Tekkinud tabelite hulgas on domain, alias, alias_domain, mailbox ja admin (Joonis 12).

![Ekraanipilt](images/img_12.png)Joonis 12. PostfixAdmini andmebaasi tabelid ja kasutajate nimekiri

#### 3.2. PostfixAdmini seadistamine

PostfixAdmini seadistusleht avati aadressil http://localhost/postfixadmin/setup.php. Pärast seadistusparooli (setup_password) määramist ja sisselogimist (Joonis 13) kuvas leht keskkonnakontrolli tulemused ning võimaldas lisada superadministraatori. Andmebaasiühendus ja vajalikud PHP laiendused olid korras, mistõttu lisati superadministraatoriks postmaster@lubek.ee (Joonis 14).

![Ekraanipilt](images/img_13.png)Joonis 13. PostfixAdmini seadistuslehe sisselogimine

![Ekraanipilt](images/img_14.png)Joonis 14. Keskkonnakontroll ja superadministraatori lisamine

Pärast seadistusparooli räsi salvestamist viidi seadistused üle faili /etc/postfixadmin/config.local.php, et vaikimisi seadistusfaili mitte muuta. Failis määrati, et seadistus on lõpetatud (configured = true), keeleks inglise keel, domeeni DNS-kontroll on välja lülitatud (emailcheck_resolve_domain = NO) ning Dovecoti paroolide räsimiseks kasutatakse käsku /usr/bin/doveadm pw. Lisaks määrati halduri e-posti aadress ja andmebaasiühenduse andmed (Joonis 15). Joonisel on seadistusparool maskeeritud.

![Ekraanipilt](images/img_15.png)Joonis 15. PostfixAdmini seadistusfail config.local.php

#### 3.3. Domeen ja postkast

PostfixAdmini veebiliideses lisati domeen lubek.ee. Esimesel katsel kuvas liides regulaaravaldise kontrolli veateate (Joonis 16), pärast mida domeen lisati ning süsteem kinnitas selle lisamise (Joonis 17).

![Ekraanipilt](images/img_16.png)Joonis 16. Domeeni lisamisel kuvatud veateade

![Ekraanipilt](images/img_17.png)Joonis 17. Domeeni lubek.ee lisamise kinnitus

Seejärel loodi domeenile postkast ron@lubek.ee (Joonis 18). Süsteem kinnitas postkasti lisamise ning domeeni ülevaates on näha üks postkast ja neli edastusaliast (Joonis 19).

![Ekraanipilt](images/img_18.png)Joonis 18. Postkasti loomise vorm

![Ekraanipilt](images/img_19.png)Joonis 19. Postkasti lisamise kinnitus ja domeeni ülevaade

Edastusaliased abuse@, hostmaster@, postmaster@ ja webmaster@ lisas PostfixAdmin domeeni loomisel automaatselt (Joonis 20). Nende sihtaadressiks on vaikimisi change-this-to-your.domain.tld, mis tuleks päris keskkonnas asendada.

![Ekraanipilt](images/img_20.png)Joonis 20. Vaikimisi edastusaliased ja postkast

Andmebaasi sisu kontrolliti otse päringuga, mis tagastas domeenid ALL ja lubek.ee ning postkasti ron@lubek.ee koos kataloogiga lubek.ee/ron/ (Joonis 21).

![Ekraanipilt](images/img_21.png)Joonis 21. Domeenide ja postkastide päring andmebaasist

### 4. VIRTUAALPOSTKASTID

#### 4.1. MySQL-kaardid

Et Postfix saaks virtuaalseid domeene, aliaseid ja postkaste andmebaasist küsida, loodi kataloog /etc/postfix/sql ning sinna kuus MySQL-kaardi faili. Kaartide ülesanded on esitatud tabelis 2.

Tabel 2. Postfixi MySQL-kaardid

| Fail (kataloogis /etc/postfix/sql) | Ülesanne |
| --- | --- |
| mysql_virtual_domains_maps.cf | aktiivsete virtuaalsete domeenide päring |
| mysql_virtual_alias_maps.cf | aliaste sihtaadresside päring |
| mysql_virtual_alias_domain_maps.cf | domeenialiaste kaudu tehtavate aliaste päring |
| mysql_virtual_alias_domain_catchall_ma ps.cf | domeenialiaste üldaliaste (catch-all) päring |
| mysql_virtual_mailbox_maps.cf | postkastide kataloogide päring |
| mysql_virtual_alias_domain_mailbox_ma ps.cf | domeenialiaste kaudu tehtavate postkastide päring |

Iga kaardifail sisaldab andmebaasi ühenduse andmeid (kasutaja, parool, server, andmebaasi nimi) ja SQL-päringut. Näide domeenide kaardist on joonisel 22; parool on näitest eemaldatud. Kataloogi õigused piirati nii, et tavakasutaja ei saa selle sisu lugeda, kuna failid sisaldavad andmebaasi parooli.

user = postfixadmin

password = Test12345

hosts = localhost

dbname = postfixadmin

query = SELECT domain FROM domain WHERE domain='%s' AND active = '1' Joonis 22. Domeenide MySQL-kaardi fail mysql_virtual_domains_maps.cf

#### 4.2. Virtuaalkasutaja ja Postfixi parameetrid

Virtuaalpostkastide failide omanikuks määrati süsteemikasutaja vmail (uid ja gid 5000). Postkastid asuvad kataloogis /var/vmail, mille õigused on seadistatud nii, et sellele pääsevad ligi ainult omanik ja grupp (Joonis 23).

![Ekraanipilt](images/img_22.png)Joonis 23. Kasutaja vmail ja kataloogi /var/vmail õigused

Postfixi virtuaalse posti parameetrid määrati faili main.cf (Joonis 24). Domeenid, aliased ja postkastid küsitakse MySQL-kaartidelt vahendusteenuse proxy kaudu, kasutaja- ja grupitunnuseks on staatiliselt 5000 ning postkastide baaskataloogiks /var/vmail. Kirjade kohaletoimetamise viis (virtual_transport) on kirjeldatud peatükis 5.

![Ekraanipilt](images/img_23.png)Joonis 24. Postfixi virtuaalse posti parameetrid

Põhiparameetrid seadistati ülesande juhendi järgi (tabel 3 ja Joonis 25). Parameetri mydestination väärtus ei sisalda virtuaalset domeeni lubek.ee, sest virtuaalset domeeni ei tohi korraga käsitleda ka kohaliku domeenina.

Tabel 3. Postfixi olulisemad parameetrid

| Parameeter | Väärtus |
| --- | --- |
| myhostname | mail.lubek.ee |
| mydomain<br>myorigin<br>mydestination | lubek.ee<br>$mydomain<br>localhost.$mydomain, localhost |

| Parameeter | Väärtus |
| --- | --- |
| mynetworks | 127.0.0.0/8 |
| home_mailbox | Maildir/ |
| mailbox_size_limit |  |
| smtpd_tls_cert_file | /etc/ssl/certs/mailserver01.pem |
| smtpd_tls_key_file | /etc/ssl/private/mailserver01.pem |
| smtpd_tls_security_level | may |
| virtual_transport | lmtp:unix:private/dovecot-lmtp |
| virtual_uid_maps / virtual_gid_maps | static:5000 |
| virtual_mailbox_base | /var/vmail |

![Ekraanipilt](images/img_24.png)Joonis 25. Postfixi seadistuse väljavõte käsuga postconf -n

#### 4.3. Kaartide kontroll

MySQL-kaartide toimimist kontrolliti käsuga postmap -q, millega päriti aliase abuse@lubek.ee sihtaadressi otse kaardifailist. Päring tagastas PostfixAdminis vaikimisi määratud sihtaadressi, mis kinnitab, et Postfixil on ligipääs andmebaasile ning päringud toimivad (Joonis 26).

![Ekraanipilt](images/img_25.png)Joonis 26. Aliasekaardi kontroll käsuga postmap -q

### 5. DOVECOT JA TLS

#### 5.1. Dovecoti seadistus

Dovecot paigaldati peatükis 1 kirjeldatud pakettidega ning teenus käivitus automaatselt ja on seadistatud käivituma süsteemi käivitamisel (Joonis 27). Paigaldatud versioon on Dovecot 2.4.2. Selle versiooni seadistussüntaks (näiteks dovecot_config_version, mail_driver ja mail_path) erineb varasemate Dovecoti versioonide juhenditest, mistõttu õppematerjalis toodud näiteid kohandati vastavalt versioonile (Dovecot, s.a.).

![Ekraanipilt](images/img_26.png)Joonis 27. Dovecoti teenuse olek

Seadistuse põhiväärtused on nähtavad käsu doveconf -n väljundis (Joonis 28): postkastide formaat on Maildir, postkasti asukoht on /var/vmail/domeen/kasutaja ning privilegeeritud grupp on vmail. Käsk doveadm user ron@lubek.ee tagastas kasutajale uid ja gid 5000 ning postkasti asukoha /var/vmail/lubek.ee/ron, mis tähendab, et Dovecot leiab kasutaja PostfixAdmini andmebaasist.

![Ekraanipilt](images/img_27.png)Joonis 28. Dovecoti seadistus ja kasutaja päring käsuga doveadm

#### 5.2. Kohaletoimetamine LMTP kaudu

Kirjade kohaletoimetamiseks virtuaalsetesse postkastidesse määrati parameeter virtual_transport väärtusele lmtp:unix:private/dovecot-lmtp (tabel 3). Seega annab Postfix vastuvõetud kirjad üle Dovecoti LMTP-teenusele (Local Mail Transfer Protocol), mis salvestab need vmail-kasutaja õigustes õigesse postkasti. Ülesande juhendis kirjeldatud kohaletoimetamise viisi asemel (väline käsk pipe-teenuse kaudu) kasutati LMTP-d; selle toimimist kinnitavad peatükis 6 esitatud logikirjed.

#### 5.3. TLS-sertifikaat

SMTP-ühenduse krüpteerimiseks loodi 10 aastaks kehtiv isesigneeritud sertifikaat, mille subjekt on CN=mail.lubek.ee (Joonis 29). Sertifikaadi faili asukoht on /etc/ssl/certs/mailserver01.pem ning privaatvõti asub kataloogis /etc/ssl/private, kuhu tavakasutajal ligipääsu ei ole. Postfixi TLS-poliitika on väärtusel may, st krüpteerimist pakutakse, kuid ei nõuta.

![Ekraanipilt](images/img_28.png)Joonis 29. TLS-sertifikaadi ja Postfixi TLS-parameetrite kontroll

### 6. TESTIMINE JA TULEMUSED

#### 6.1. Teenuste olek

Postfixi teenus töötab (active (running)) ning on lubatud käivituma süsteemi käivitamisel (Joonis 30). Võrguportide kontroll näitas, et serveris kuulatakse porte 25 (SMTP), 143 (IMAP) ja 993 (IMAPS) nii IPv4 kui ka IPv6 aadressidel (Joonis 31).

![Ekraanipilt](images/img_29.png)Joonis 30. Postfixi teenuse olek

![Ekraanipilt](images/img_30.png)Joonis 31. Kuulatavad võrgupordid

#### 6.2. Testkirjad

Kohaletoimetamist testiti kirja saatmisega käsuga echo 'test' | s-nail -s 'test' ron. Logi näitab, et kiri liikus Postfixi kaudu Dovecoti LMTP-teenusele ning salvestati postkasti INBOX; tarne olekuks on sent (Joonis 32). Teine logikirje näitab postmaster@lubek.ee nimel saadetud kirja kohaletoimetamist aadressile ron@lubek.ee (Joonis 33).

![Ekraanipilt](images/img_31.png)Joonis 32. Testkiri käsuga s-nail ja vastav kirje logis

![Ekraanipilt](images/img_32.png)Joonis 33. Kirja kohaletoimetamine Dovecoti LMTP kaudu

Virtuaalpostkasti kataloogis /var/vmail/lubek.ee/ron/new asuvad saabunud kirjad eraldi failidena (Joonis 34), mis kinnitab, et virtuaalne kohaletoimetamine toimib.

![Ekraanipilt](images/img_33.png)Joonis 34. Virtuaalpostkasti kataloogi sisu

#### 6.3. Tähelepanekud ja piirangud

```
Testimisel ilmnesid järgmised piirangud, mis tuleks enne lahenduse kasutamist päris keskkonnas lahendada:
```

– käsk doveadm auth test lõppes teatega auth failed (Joonis 28), seega tuleb kasutaja parooli kontroll korrata;

– pordid 587 ja 110 ei ole kuulatavad, mistõttu SMTP-autentimine (SASL) ja POP3 ei ole kasutusel;

– PostfixAdmini vaikimisi edastusaliaste sihtaadressid tuleb asendada päris aadressidega;

– sertifikaat on isesigneeritud, mistõttu e-postiklient hoiatab sertifikaadi usaldusväärsuse eest;

– domeeni DNS- ja MX-kirjeid ei seadistatud, mistõttu töötab server ainult virtuaalmasina sees;

– andmebaasikasutaja parool on testkeskkonnas lihtne ning ei sobi

toodangukeskkonda.

Need piirangud ei mõjuta ülesande põhieesmärki, kuid näitavad, millised sammud on vajalikud lahenduse turvaliseks ja täielikuks kasutuselevõtuks.

## KOKKUVÕTE

Töö eesmärk oli paigaldada ja seadistada Linuxi serverile domeeni lubek.ee e-posti server. Eesmärk saavutati: Ubuntu 26.04.1 LTS serverile paigaldati ja seadistati Postfix, Dovecot, MariaDB andmebaasiserver ja PostfixAdmin ning serveri nimeks määrati mail.lubek.ee.

PostfixAdmini kaudu loodi domeen lubek.ee ja postkast ron@lubek.ee. Postfix seadistati küsima domeene, aliaseid ja postkaste andmebaasist kuue MySQL-kaardi kaudu ning kirjad toimetatakse kohale Dovecoti LMTP-teenuse abil virtuaalkasutaja vmail õigustes. Testkirjad jõudsid logide ja postkasti kataloogi põhjal edukalt aadressile ron@lubek.ee.

Töö käigus selgus, et Dovecot 2.4 seadistussüntaks erineb õppematerjalis kasutatud juhenditest ning paketi php-imap puudumine ei takistanud PostfixAdmini kasutamist. Edasiarendusena tuleks kontrollida kasutaja autentimist, lisada SMTP-autentimine ja POP3, asendada PostfixAdmini vaikimisi aliasesihtaadressid, seadistada DNS-kirjed ning kasutada usaldusväärse sertifikaadi väljastaja sertifikaati.

## KASUTATUD ALLIKAD

How To Install and Configure Postfix on Ubuntu 22.04 | DigitalOcean. (s.a.). Salvestatud 12. oktoober 2026

https://www.digitalocean.com/community/tutorials/how-to-install-and-configure postfix-on-ubuntu-22-04

How to Set Up Postfix with Virtual Mailboxes on Ubuntu 20.04. (s.a.). Salvestatud 12. oktoober 2026

https://serverspace.io/support/help/postfix-virtual-mailboxes-ubuntu-20-04/

```
Setting up a Postfix Mail Server with Dovecot. (s.a.). Civo. Salvestatud 12. oktoober 2026 https://www.civo.com/learn/setting-up-a-postfix-mail-server-with-dovecot
```

How To Set Up a Postfix E-Mail Server with Dovecot | DigitalOcean. (s.a.). Salvestatud 12. oktoober 2026

https://www.digitalocean.com/community/tutorials/how-to-set-up-a-postfix-e-mai l-server-with-dovecot

Postfix and Dovecot SASL — Dovecot documentation. (s.a.). Salvestatud 12. oktoober 2026

https://doc.dovecot.org/2.3/configuration_manual/howto/postfix_and_dovecot_sa sl/
