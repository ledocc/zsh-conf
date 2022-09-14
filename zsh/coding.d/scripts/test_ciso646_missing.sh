#!/bin/sh


file=$1

not_keywork_count=$(grep -e " not " $file | grep  -v "//" | grep -v '".* not .*"'   | wc -l)
ciso646_count=$(grep -e '# *include *<ciso646>' $file | wc -l)

#echo "not_keywork_count = $not_keywork_count"
#echo "ciso646_count     = $ciso646_count"

if [ $not_keywork_count -ne 0 ]
then
    if [ $ciso646_count -eq 0 ]
    then
        echo "ciso646 missing in \"$file\""
        return
    fi
fi
