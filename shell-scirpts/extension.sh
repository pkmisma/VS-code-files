#!/bin/bash
  
echo " this script will change the .jpg files in the directory to date and filename format"

read -p "Enter the directory name (Pls provide absolute path):  " dir

file_name_change () {
  cd $dir
  for i in `ls -l | grep .jpg | awk '{ print $9 }'`
  do
    mv $i `date +'%m-%d-%Y'`-$i
  done

}

file_name_change
