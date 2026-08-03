#!/bin/bash

#generating the unique name for the file. 
filename="Backups_$(date +%j_%B_%Y__%H_%M_%S).tar"


file=$filename  #put the file name in variable so the while taking long backups the seconds may change and due to which file name may change

#creating the tar file as a backup      change the directory path according to you
tar -cf /home/whiteterror/bash/projects/backups/${file} /home/whiteterror/bash/scripts 2>/dev/null

#checking backup has taken or not
if ls /home/whiteterror/bash/projects/backups | grep -qw $file
then
    echo "Backup has been successfully taken and stored as $file in backups directory."
else 
    echo "Error in generating the backup file."
    exit 1
fi

#scp it stads for secure copy, copys the rar file to the remote server 
#remember to setup the password less ssh setup between the host and target mashine/servers
scp -cf /home/whiteterror/bash/projects/backups/${file} whiteterror@192.168.23.45:/home 2>/dev/null #dont forget to change the username and target ip.


#checking  error remote backup
error1=$?
if [[ $error1 == 1 ]]
then
    echo ""
else 
    echo "Error in Storing the backup at Remote Location."
fi



#the cron job
#cron job = frequency of the backup
# so if you want to perform backup after regular interval just put this file location * * * * * /absolute_adderss in cron tab
