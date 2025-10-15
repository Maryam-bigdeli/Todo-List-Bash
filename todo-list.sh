#!/usr/bin/env bash

echo "HEllo"

DATA="${HOME}/todo.txt"

[ -f "$DATA" ] || touch "$DATA"



tla() {
     [ $# -eq 0 ] && cat $DATA || (
        echo "$(echo $* | md5sum | cut -c 1-4) 👉🏼 $*" >> $DATA && cat $DATA
        ) 
 }

tlr() {
     sed -i '' "/^$*/d" $DATA && cat $DATA 
}

tl() {
     cat $DATA 
}

tlc() {
     cat /dev/null > $DATA 
}


