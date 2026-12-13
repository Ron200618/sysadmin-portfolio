# Bash-failihaldus ja automatiseerimine

## SISSEJUHATUS

Töö eesmärk oli koostada neli Bash-skripti ning dokumenteerida nende loomine, toimimine ja testimine. Skriptide abil harjutati failide rekursiivset otsimist, sorteerimist ja väljundi suunamist, failinimede töötlemist parameetri laiendamise abil, faili ajatemplite väljastamist ning muutujate, massiivide ja logifailide kasutamist.

Skriptid koostati ja testiti virtuaalmasinas, mis töötas VirtualBox-i tarkvaras. Operatsioonisüsteemiks oli Ubuntu ning skriptid kirjutati Bash-shellile. Failide redigeerimiseks kasutati tekstiredaktorit nano ja skripte käivitati terminalis. Ajatemplite ja keskväärtuse arvutamisel kasutati programmi gawk, mille olemasolu kontrolliti käsuga sudo apt install gawk less (joonis 1).

Iga skripti testiti terminalis eraldi: käivitati erinevate parameetritega, võrreldi tegelikku väljundit oodatud tulemusega ning salvestati ekraanipildid. Skriptides kasutatud käskude ja konstruktsioonide kohta leiti info GNU dokumentatsioonist (Bash, Coreutils, Gawk, Grep) ja find käsu man-lehelt. Iga skripti juures on tabel, kus on näidatud käsk, selle otstarve ja infoallikas. Töö on vormistatud vastavalt Tallinna Tehnoloogiakolledži kirjalike tööde koostamise ja vormistamise juhendile.

![Ekraanipilt](images/img_01.png)

![Ekraanipilt](images/img_02.png)

![Ekraanipilt](images/img_03.png)

Joonis 1. Tööks vajalike pakettide kontroll (gawk, less), töökataloogi bashtoo ja alamkataloogi andmed loomine ning skriptifailide loomine käsuga touch.

Töökeskkonna käskude selgitused:

```
sudo apt install gawk less
```

– paigaldab programmid gawk ja less (gawki on vaja ajatemplite ja keskväärtuse jaoks).

```
mkdir bashtoo
```

– loob uue kataloogi bashtoo, kus skriptid asuvad.

```
chmod 600 bashtoo/
```

– andis kataloogile õigused ainult omanikule.

```
mkdir andmed
```

– loob kataloogi andmed.

```
touch pikad_nimed.sh
```

– loob tühja skriptifaili (samamoodi loodi ka vahetarida.sh, ajatemplid.sh ja muutujad_logi.sh).

### 1. PIKKADE FAILINIMEDE OTSING

#### 1.1. Ülesande lühikirjeldus

Tegevuse eesmärk: Koostada skript, mis otsib ette antud kataloogist rekursiivselt kõik failid, mille nimi on pikem kui ette antud arv tähemärke. Leitud failid sorteeritakse täieliku tee järgi (tee algab märgiga /) ning loend kuvatakse korraga ekraanile ja salvestatakse faili. Skript saab kaks parameetrit: kataloogi nimi ja minimaalne nimepikkus (naturaalarv).

#### 1.2. Skripti kood

Skript pikad_nimed.sh:

```
#!/bin/bash
# Kasutus: ./pikad_nimed.sh kataloog min_pikkus
kataloog=$(realpath $1)
pikkus=$2
# find annab kõigi failide loendi, for käib need ükshaaval läbi
for fail in $(find $kataloog -type f)
do
nimi=${fail##*/}
if [ ${#nimi} -gt $pikkus ] # ${
then
echo $fail
fi
done | sort | tee pikad_nimed.txt
```

![Ekraanipilt](images/img_04.png)

Joonis 2. Skripti pikad_nimed.sh sisu tekstiredaktoris nano.

#### 1.3. Skripti töö selgitus

Skript salvestab esimese parameetri täisteeks käsuga realpath ja teise parameetri muutujasse pikkus. Käsk find leiab kataloogist kõik failid ning for-tsükkel käib need ükshaaval läbi. Igal korral eraldatakse täisteest ainult failinimi, kasutades parameetri laiendamist ${fail##*/}, ning nime pikkust võrreldakse etteantud arvuga. Kui nimi on pikem, trükitakse faili täistee. Kogu

tsükli väljund suunatakse toruga käsule sort, mis järjestab read täistee järgi, ning seejärel käsule tee, mis kuvab tulemuse ekraanile ja kirjutab selle samal ajal faili pikad_nimed.txt.

| Käsk /<br>konstruktsioon | Milleks seda skriptis kasutati? Link |  |
| --- | --- | --- |
| find -type f | Failide rekursiivseks otsimiseks kataloogist (otsi: -type) | https://man7.org/linux/man-pages /man1/find.1.html |
| for ... do ... done | Leitud failide loendi ükshaaval läbimiseks (otsi: Looping Constructs) | https://www.gnu.org/software/bas h/manual/bash.html |
| $( ) | Käsu find ja realpath tulemuse võtmiseks muutujasse /<br>tsüklisse (otsi: Command Substitution) | https://www.gnu.org/software/bas h/manual/bash.html |
| realpath | Kataloogi nime täisteeks (algab /) tegemiseks (otsi: realpath invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| ${fail##*/}<br>${#nimi}<br>if [ ... -gt ... ]<br>$1, $2 | Tee eemaldamiseks, et jääks ainult failinimi (otsi: Shell Parameter Expansion)<br>Failinime pikkuse leidmiseks (otsi: Shell Parameter<br>Expansion)<br>Nime pikkuse võrdlemiseks minimaalse pikkusega (otsi: Conditional Constructs; Bash Conditional Expressions)<br>Skripti parameetrite lugemiseks (otsi: Positional Parameters) | https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/bas h/manual/bash.html |
| \| (toru) | Tsükli väljundi edastamiseks käsule sort ja tee (otsi:<br>Pipelines) | https://www.gnu.org/software/bas h/manual/bash.html |
| sort | Loendi sorteerimiseks täieliku tee järgi (otsi: sort invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| tee | Tulemuse kuvamiseks ekraanile ja faili kirjutamiseks korraga (otsi: tee invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |

#### 1.4. Käivitamise näide

Enne käivitamist tehti skript käivitatavaks ja loodi testkataloog koos failidega:

```
chmod +x pikad_nimed.sh
mkdir -p test2/alam
touch test2/a.txt test2/pikkfailinimi.txt test2/alam/teinepikkfail.md
```

./pikad_nimed.sh test2 8

```
cat pikad_nimed.txt
```

![Ekraanipilt](images/img_05.png)

Joonis 3. Skripti pikad_nimed.sh käivitamine kataloogil test2 minimaalse nimepikkusega 8.

#### 1.5. Testimise tulemus

| Test | Sisend | Oodatud tulemus | Tegelik tulemus | Hinna<br>ng |
| --- | --- | --- | --- | --- |
|  | ./pikad_nimed.sh andmed 8 | Väljund puudub, kui kataloogis pole<br>piisavalt pikki<br>nimesid | Väljundit ei tekkinud, kataloog andmed oli tühi | Õnnest us |
|  | ./pikad_nimed.sh test2 8 | Kaks faili täisteega, sorteeritud | /home/ron/bashtoo/test2/alam/t einepikkfail.md ja<br>/home/ron/bashtoo/test2/pikkfai linimi.txt | Õnnest us |

### 2. FAILILAIENDI ASENDAMINE

#### 2.1. Ülesande lühikirjeldus

Tegevuse eesmärk: Koostada skript, mis asendab failinimes oleva laiendi uue laiendiga. Algne failinimi ja uus laiend antakse skriptile parameetritena. Lisaülesandena peab skript reageerima olukorrale, kus algsel failinimel laiend puudub.

#### 2.2. Skripti kood

Skript vahetarida.sh:

```
#!/bin/bash
# Kasutus: ./vahetarida.sh failinimi uus_laiend
fail=$1
uus=$2
if [[ $fail == *.* ]]
then
echo ${fail%.*}.$uus # %.*
else
echo "Laiendit ei olnud"
echo $fail.$uus
fi
```

![Ekraanipilt](images/img_06.png)

Joonis 4. Skripti vahetarida.sh sisu tekstiredaktoris nano.

#### 2.3. Skripti töö selgitus

Skript salvestab parameetrid muutujatesse fail ja uus. Tingimuslause if kontrollib, kas failinimes on punkt. Kui punkt on olemas, eemaldab parameetri laiendamine ${fail%.*} nime lõpust viimase punkti ja kõik sellele järgneva ning selle asemele lisatakse uus laiend. Kui punkti pole, teatab skript, et laiendit ei olnud, ja lisab uue laiendi nime lõppu, nii et skript ei anna vigast tulemust ka laiendita nime korral.

| Käsk /<br>konstruktsioon | Milleks seda skriptis kasutati? Link |  |
| --- | --- | --- |
| fail=$1, uus=$2 | Parameetrite salvestamiseks muutujatesse (otsi: Positional Parameters) | https://www.gnu.org/software/bas h/manual/bash.html |
| [[ $fail == *.* ]] | Kontrollimiseks, kas failinimes on laiend (punkt) (otsi:<br>Conditional Constructs) | https://www.gnu.org/software/bas h/manual/bash.html |
| if ... then ... else ... fi | Kahe erineva olukorra (laiend on / puudub) eristamiseks (otsi: Conditional Constructs) | https://www.gnu.org/software/bas h/manual/bash.html |
| ${fail%.*} | Vana laiendi nime lõpust<br>eemaldamiseks (otsi: Shell Parameter Expansion) | https://www.gnu.org/software/bas h/manual/bash.html |

```
echo Uue failinime ja teate väljastamiseks (otsi: Bash
```

Builtins)

#### 2.4. Käivitamise näide

./vahetarida.sh foto.jpeg png

./vahetarida.sh README txt

https://www.gnu.org/software/bas h/manual/bash.html

![Ekraanipilt](images/img_07.png)

Joonis 5. Skripti vahetarida.sh käivitamine failinimega, millel on laiend, ja failinimega, millel laiend puudub.

#### 2.5. Testimise tulemus

| Test | Sisend | Oodatud tulemus | Tegelik tulemus | Hinna<br>ng |
| --- | --- | --- | --- | --- |
|  | ./vahetarida.sh<br>foto.jpeg png | foto.png | foto.png | Õnnest us |
|  | ./vahetarida.sh<br>README txt | Teade laiendi<br>puudumisest ja<br>README.txt | Laiendit ei olnud,<br>README.txt | Õnnest us |

Laiendiga failinime korral asendati vana laiend uuega. Laiendita failinime korral kuvas skript teate ja lisas uue laiendi nime lõppu.

### 3. FAILI AJATEMPLID

#### 3.1. Ülesande lühikirjeldus

Tegevuse eesmärk: Koostada skript, mis väljastab antud faili kohta korraga kolm ajatemplit: viimane juurdepääs (atime), sisu muutmine (mtime) ja staatuse muutmine (ctime). Skript peab töötlema suvalist arvu failinimesid ja reageerima vigadele, näiteks olematu faili korral.

#### 3.2. Skripti kood

Skript ajatemplid.sh koos selgitusega:

```
#!/bin/bash
# Kasutus: ./ajatemplid.sh fail1 fail2 ...
for fail in "$@"
do
if [ -e "$fail" ]
then
aeg=$(stat -c "%X %Y %Z" "$fail")
echo "Fail: $fail"
echo $aeg | gawk '{print "atime:", strftime("%F %T", $1)}{print "mtime:", strftime("%F %T", $2)}{print "ctime:", strftime("%F %T", $3)}'
else
echo "Viga: $fail puudub"
fi
done
```

![Ekraanipilt](images/img_08.png)

Joonis 6. Skripti ajatemplid.sh sisu tekstiredaktoris nano.

#### 3.3. Skripti töö selgitus

Skript käib for-tsükliga läbi kõik käsureal antud failinimed, kasutades konstruktsiooni "$@", mis võimaldab töödelda suvalist arvu nimesid. Iga nime puhul kontrollitakse, kas fail on

olemas. Olemasoleva faili kolm ajatemplit küsitakse käsuga stat ning salvestatakse käsu asendamise abil muutujasse aeg. Seejärel saadetakse need programmile gawk, mis teisendab funktsiooniga strftime unix-aja kujule aasta-kuu-päev tunnid:minutid:sekundid. Kui faili pole, kuvab skript veateate ja liigub järgmise nime juurde.

| Käsk /<br>konstruktsioon | Milleks seda skriptis kasutati? Link |  |
| --- | --- | --- |
| for fail in "$@" | Suvalise arvu failinimede<br>läbimiseks (otsi: Special<br>Parameters) | https://www.gnu.org/software/bas h/manual/bash.html |
| [ -e "$fail" ] | Faili olemasolu kontrollimiseks (vigadele reageerimine) (otsi: Bash Conditional Expressions) | https://www.gnu.org/software/bas h/manual/bash.html |
| if ... then ... else ... fi | Olemasoleva ja olematu faili eristamiseks (otsi: Conditional Constructs) | https://www.gnu.org/software/bas h/manual/bash.html |
| stat -c "%X %Y %Z" | Faili kolme ajatempli (atime, mtime, ctime) saamiseks (otsi: stat invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| $( )<br>echo $aeg \| gawk | Käsu stat tulemuse<br>salvestamiseks muutujasse aeg (otsi: Command Substitution)<br>Ajatemplite edastamiseks programmile gawk (otsi:<br>Getting Started with awk) | https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/ga wk/manual/gawk.html |
| strftime() | Unix-aja teisendamiseks<br>loetavaks kuupäevaks ja<br>kellaajaks (otsi: Time<br>Functions) | https://www.gnu.org/software/ga wk/manual/gawk.html |

#### 3.4. Käivitamise näide

./ajatemplid.sh pikad_nimed.sh vahetarida.sh

./ajatemplid.sh olematu.txt

![Ekraanipilt](images/img_09.png)

Joonis 7. Skripti ajatemplid.sh käivitamine kahe olemasoleva failiga.

#### 3.5. Testimise tulemus

| Sisend | Oodatud tulemus | Hinnang |
| --- | --- | --- |
| ./ajatemplid.sh pikad_nimed.sh vahetarida.sh | Kolm ajatemplit mõlema faili kohta | Õnnestus |

Skript väljastas iga olemasoleva faili kohta kolm ajatemplit korraga ja andis olematu faili korral arusaadava veateate.

### 4. MUUTUJAD, MASSIIVID JA LOGIMINE

#### 4.1. Ülesande lühikirjeldus

Tegevuse eesmärk: Koostada skript, mis harjutab muutujate, massiivi ja logifaili kasutamist. Skript salvestab algus- ja lõpuaja unix-ajatemplina, väljastab kellaaja kujul hh::mm::ss, tervitab kasutajat, kontrollib kasutaja olemasolu passwd failis, arvutab parameetrite keskväärtuse, küsib operaatorilt sünnipäeva ja -kuu, leiab kuunime massiivist, kontrollib sünnipäeva paarsust, loeb failid kataloogis /bin ja skripti read ning arvutab skripti tööaja. Tulemused kirjutatakse logifaili.

#### 4.2. Skripti kood

Skript muutujad_logi.sh koos selgitusega:

```
#!/bin/bash...
START=$(date +%s)
LOG=$USER.log
echo "START=$START" > $LOG # > loob logifaili
date +%H::%M::%S
echo "Tere, $USER"
# kas kasutaja "kasutaja" on passwd failis
if grep -q "^kasutaja:" /etc/passwd
then
echo "kasutaja on passwd failis"
else
echo "kasutajat ei ole passwd failis"
fi
# parameetrite keskväärtus gawk abil
echo $@ | gawk '{for(i=1;i<=NF;i++) s=s+$i; print "Keskvaartus:", s/NF}'
# massiiv kuunimedega
MONTHS=(January February March April May June July August September October November December)
read -p "Sunnipaev: " BDAY # sünnipäev klaviatuurilt
read -p "Sunnikuu: " BMONTH # sünnikuu klaviatuurilt
# massiivi indeks algab 0-st, seega BMONTH-1
echo "Sunnipaev: $BDAY ${MONTHS[$BMONTH-1]}"
echo "Sunnipaev: $BDAY ${MONTHS[$BMONTH-1]}" >> $LOG # >> lisab faili lõppu sleep 1
# paaris või paaritu päev
if [ $((BDAY % 2)) -eq 0 ]
then
echo "Sunnipaev on paarisarv"
echo "Sunnipaev on paarisarv" >> $LOG
else
echo "Sunnipaev on paaritu arv"
echo "Sunnipaev on paaritu arv" >> $LOG
fi
N=$(ls /bin | wc -l)
echo "Faile /bin kataloogis: $N"
echo "Faile /bin kataloogis: $N" >> $LOG
RIDU=$(wc -l < $0)
echo "Skripti ridu: $RIDU"
echo "Skripti ridu: $RIDU" >> $LOG
STOP=$(date +%s)
echo "STOP=$STOP" >> $LOG
echo "START: $START"
echo "STOP: $STOP"
echo "Aega kulus: $((STOP-START))"
sleep 3
cat $LOG
```

#### 4.3. Skripti töö selgitus

Skript salvestab muutujasse START praeguse aja unix-sekunditena ja loob logifaili, mille nimi tuleb keskkonnamuutujast USER. Kellaaeg väljastatakse kujul hh::mm::ss ning kasutajat tervitatakse tema login-nime järgi. Käsk grep kontrollib, kas passwd failis on rida kasutajaga "kasutaja". Käsurea parameetrite keskväärtus arvutatakse programmiga gawk, mis liidab kõik väljad kokku ja jagab nende arvuga.

Kuunimed hoitakse massiivis MONTHS. Sünnipäev ja sünnikuu küsitakse käsuga read ning kuunimi leitakse massiivist indeksi BMONTH-1 abil, sest massiivi indekseerimine algab nullist. Sünnipäeva paarsus kontrollitakse jäägiga (BDAY % 2). Failide arv kataloogis /bin leitakse käskudega ls ja wc -l, skripti ridade arv käsuga wc -l < $0. Tulemused lisatakse logifaili suunamisega >>. Lõpus arvutatakse tööaeg STOP ja START vahena ning viimasena kuvatakse logifaili sisu.

| Käsk /<br>konstruktsioon | Milleks seda skriptis kasutati? Link |  |
| --- | --- | --- |
| date +%s | START ja STOP väärtuse (unix-aeg) saamiseks (otsi: date invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| date +%H::%M::%S | Kellaaja väljastamiseks kujul hh::mm::ss (otsi: date<br>invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |

| Käsk /<br>konstruktsioon | Milleks seda skriptis kasutati? Link |  |
| --- | --- | --- |
| $USER | Jooksva kasutaja tervitamiseks login-nime järgi (otsi: Bash Variables) | https://www.gnu.org/software/bas h/manual/bash.html |
| > ja >> | Logifaili loomiseks ja sinna lisamiseks (otsi: Redirections) | https://www.gnu.org/software/bas h/manual/bash.html |
| grep -q | Kasutaja otsimiseks passwd failist (otsi: -q, General Output Control) | https://www.gnu.org/software/gre p/manual/grep.html |
| if ... then ... else ... fi | Passwd kontrolliks ja paarsuse kontrolliks (otsi: Conditional Constructs) | https://www.gnu.org/software/bas h/manual/bash.html |
| echo $@ \| gawk | Parameetrite keskväärtuse arvutamiseks (otsi: Getting Started with awk) | https://www.gnu.org/software/ga wk/manual/gawk.html |
| $@<br>MONTHS=( ... )<br>${MONTHS[$BMO NTH-1]}<br>read -p | Kõigi käsurea parameetrite kasutamiseks (otsi: Special Parameters)<br>Kuunimede massiivi loomiseks (otsi: Arrays)<br>Kuunime saamiseks massiivist indeksi järgi (otsi: Arrays)<br>Sünnipäeva ja -kuu küsimiseks operaatorilt (otsi: Bash Builtins) | https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/bas h/manual/bash.html<br>https://www.gnu.org/software/bas h/manual/bash.html |
| $(( )) | Paarsuse ja tööaja arvutamiseks (otsi: Shell Arithmetic) | https://www.gnu.org/software/bas h/manual/bash.html |
| sleep | Viivituste (1 s ja 3 s)<br>tekitamiseks (otsi: sleep<br>invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| ls /bin \| wc -l | Failide arvu leidmiseks<br>kataloogis /bin (otsi: ls<br>invocation; wc invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| wc -l < $0 | Skripti ridade arvu leidmiseks (otsi: wc invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |
| $( ) | Käskude tulemuste<br>salvestamiseks muutujatesse (otsi: Command Substitution) | https://www.gnu.org/software/bas h/manual/bash.html |
| cat | Logifaili sisu väljastamiseks (otsi: cat invocation) | https://www.gnu.org/software/cor eutils/manual/coreutils.html |

#### 4.4. Käivitamise näide

./muutujad_logi.sh 2 4 9

Sünnipäevaks sisestati 15 ja sünnikuuks 8.

![Ekraanipilt](images/img_10.png)

Joonis 8. Skripti muutujad_logi.sh käivitamine parameetritega 2 4 9 ning logifaili sisu skripti lõpus.

#### 4.5. Testimise tulemus

| Test | Sisend | Oodatud tulemus | Tegelik tulemus | Hinna<br>ng |
| --- | --- | --- | --- | --- |
|  | ./muutujad_logi.sh 2 4 9, sünnipäev 15, sünnikuu 8 | Keskväärtus 5,<br>kuu August,<br>paaritu arv,<br>logifail täidetud | Keskvaartus: 5, 15 August, paaritu arv, faile /bin kataloogis 1606, skripti ridu 53, aega kulus 16 | Õnnest us |

Skript väljastas kõik nõutud andmed ning logifaili lõppu kuvatud sisu vastas ekraanile trükitud väärtustele. Kasutajat "kasutaja" passwd failis ei olnud, mistõttu kuvati vastav teade. Kulunud aeg 16 sekundit sisaldab ka aega, mis kulus sünnipäeva ja -kuu sisestamiseks.

## KOKKUVÕTE

Töö eesmärk oli koostada neli Bash-skripti ning dokumenteerida nende toimimine ja testimine. Kõik neli skripti hakkasid lõpuks tööle: pikkade failinimede otsing, faililaiendi asendamine, faili ajatemplid ning muutujate, massiivi ja logimise skript. Igat skripti testiti terminalis ja tulemuse kohta tehti ekraanipilt.

Töö käigus tekkis mõni väiksem probleem. Töökataloogile bashtoo anti esialgu õigused chmod 600, mistõttu käsk cd andis veateate Permission denied, ning probleem lahendati käsuga chmod +x. Pikkade failinimede skript ei väljastanud esimesel katsel midagi, sest kataloog andmed oli tühi. Selle põhjal loodi testkataloog test2, kuhu lisati erineva pikkusega nimedega faile, ning siis andis skript oodatud tulemuse. Paigaldamisel tuli sudo parooli teine kord sisestada, kuna esimesel korral oli see vale.

Töö käigus õppisin kasutama parameetri laiendamist (${fail##*/}, ${fail%.*}, ${#nimi}), käsu asendamist, massiive, ümbersuunamist (> ja >>) ning programmi gawk funktsiooni strftime. Samuti sain praktikas aru, kuidas torud ja käsk tee võimaldavad väljundit korraga ekraanile ja faili suunata ning kui oluline on skripte enne kasutamist eri sisenditega testida.

KASUTATUD KIRJANDUS

GNU Bash Reference Manual—GNU Project—Free Software Foundation. (s.a.). Salvestatud 30. september 2026

https://www.gnu.org/software/bash/manual/bash.html

GNU Coreutils manual—GNU Project—Free Software Foundation. (s.a.). Salvestatud 30. september 2026

https://www.gnu.org/software/coreutils/manual/coreutils.html

GNU Awk User's Guide—GNU Project—Free Software Foundation. (s.a.). Salvestatud 30. september 2026

https://www.gnu.org/software/gawk/manual/gawk.html

GNU Grep manual—GNU Project—Free Software Foundation. (s.a.). Salvestatud 30. september 2026

https://www.gnu.org/software/grep/manual/grep.html

```
find(1)—Linux manual page. (s.a.). Salvestatud 30. september 2026
```

https://man7.org/linux/man-pages/man1/find.1.html

## Eraldi skriptifailid

- [pikad_nimed.sh](pikad_nimed.sh)
- [vahetarida.sh](vahetarida.sh)
- [ajatemplid.sh](ajatemplid.sh)
- [muutujad_logi.sh](muutujad_logi.sh)
