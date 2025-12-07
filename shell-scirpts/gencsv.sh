#/bin/bash

first=$1
last=$2

for i in $(seq $first $last)
do
        echo $i,$(shuf -i 1-1000 -n 1) >> inputFile
done