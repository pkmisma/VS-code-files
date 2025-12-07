#!/bin/bash


# script to compress and create backup of a given folder

read -p "enter the folder name:  " folder
  

if [ -d $folder ]
then
 tar -zcvf /tmp/backup/`date +"%d-%m-%Y"`.tar.gz $folder
else
 echo "Folder doesnt exist"
fi


