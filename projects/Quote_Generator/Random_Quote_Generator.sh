#!/bin/bash

declare -a quote # declaring the array.

#the checks and errors
if [ -z "$1" ]
then 
    echo "File name is not entered as arguement."
    exit 1
else

    if ls | grep -qw $1
    then 
        echo ""
    else
        echo "Error file does not exist in this directory."
        exit 1
    fi
fi

i=0

#running the while loop to store quotes in the array and counting the number of lines.
while read -r line
do
    quote[$i]="$line"
    i=$(( i + 1 ))
done < $1

#generating the random number from random function to print the random quote in the terminal.
random=$((RANDOM%i))


echo "----------------------------------------------------------------------------------------------"
echo "===================================  Welcome $(whoami)  ====================================="
echo ""
echo ${quote[$random]}
echo ""
echo "----------------------------------------------------------------------------------------------"
