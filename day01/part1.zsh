#!/bin/zsh

(( result = 1 ))
cat $1 | sort | uniq -c | sort -gr | head -n3 | while read -r _ num; do (( result *= num )); done
echo $result
