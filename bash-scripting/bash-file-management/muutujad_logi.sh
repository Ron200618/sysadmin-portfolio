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
