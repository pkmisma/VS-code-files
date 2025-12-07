#!/bin/bash


function read-input() 
{

read -p "Enter 1st number: " num1
read -p "Enter 2nd number:  " num2

}


while true
do

echo "Select 1 for Add"
echo "Select 2 for Subtract"
echo "Select 3 for Multiply"
echo "Select 4 for Divide"
echo "Select 5 for Quit"
read -p "Enter your Choice" choice

        if [ $choice -eq 1 ]
        then
         read-input
         a=$(( $num1 + $num2 ))
         echo "Answer=$a"
        elif [ $choice -eq 2 ]
        then
         read-input
         if [ $num1 -lt $num2 ]
         then
         echo "Number1 is smaller than Number2"
         else
         s=$(( $num1 - $num2 ))
         echo "Answer=$s"
         fi
        elif [ $choice -eq 3 ]
        then
         read-input
         m=$(( $num1 * $num2 ))
         echo "Answer=$m"
        elif [ $choice -eq 4 ]
        then
         read-input
         d=$(( $num1 \ $num2 ))
         echo "Answer=$d"
        elif [ $choice -eq 5 ]
        then
         break
        else
         continue
        fi

done