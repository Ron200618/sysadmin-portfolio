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
