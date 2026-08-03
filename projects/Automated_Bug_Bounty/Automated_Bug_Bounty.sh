#!/bin/bash

#function to check file or directory has crated or not and already exists or not.
created (){
    if [ ! -d $1 ] # -d is to check file alrady exist or not.
    then
        mkdir $1
    elif [ -d $1 ]
    then
        echo "File/directory already exists."
        sleep 1
        echo "enter 1 to continew with same directory or 2 to abort."
        read value

        case $value in
            1)
                echo "Continewing with the Directory $1."
                ;;
            2)
                echo "Exiting"
                exit 1
                ;;
            *)
                echo "Invalid input Exiting the Program."
                exit 1
                ;;

        esac
    else 
        echo "Error to create File/Director  $1."
        exit 1
    fi
}

#function use input check.
check_input (){
    if [ -z $1 ]
    then
        echo "No $1 entered."
    fi
}


echo "======================================="
echo "Welcome to bug bounty Automated_Script."
echo "======================================="
echo ""
echo "Enter the Directory name."
read dir_name
echo ""

#calling the function to make the dir.
created $dir_name
cd $dir_name
echo ""

echo "Enter the target ip[if any]"
read target_ip
check_input $target_ip
echo ""


echo "Enter the target url[if any]"
read target_url
check_input $target_url


#Now we will use tools to recon
echo ""
echo "[+] Initiating nmap."
nmap -Pn -sV -A -v -T4 $target_ip >> "nmap_output.txt" 2>/dev/null
echo ""

echo "[+] Initiating dirbuster"
gobuster dir -u $target_url -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt >> "gobuster_output.txt" 2>/dev/null 



