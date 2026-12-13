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
