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
