#!/bin/bash


DB="my_db.db"

#initialising the global variable i to check the number attampts taken/used by the user.
i=2

#user_Auth_sleep_time
auth_sleep=0



match_passwd () {  #matching the passwd from the database
    
    #generating the hash of the passwd
    STORED_HASH=$(sqlite3 "$DB" "SELECT hash FROM users WHERE username='$2'")
    HASH=$(openssl passwd -6 -salt "$(echo $STORED_HASH | cut -d'$' -f3)" "$1")
    
    if [[ "$HASH" = "$STORED_HASH" ]]
    then 
        echo "Login Successful"
        auth_sleep=0
        i=3
    else 
        if [ $i -gt 0 ]
        then
            (( i=i-1 ))

            echo "Incorrect Password"
        else
            echo "Reached Maximim login Attempt."
            
            block_user 
        fi
    fi
}




match_username () {
    if [[ "$1" = "$(sqlite3 "$DB" "SELECT username FROM users WHERE username='$1';")" ]]
    then
        match_passwd "$2" "$1" # calling the password match function.
    else
        if [ $i -gt 0 ]
        then    
            (( i=i-1 ))
            echo "Username or Passwd is Incorrect."
        else 
            echo "Reached Maximum login Attampt."
            
            block_user 
        fi
    fi
}




#user login function
user_login () {

    # making the user to enter the username and passwd.
    enter_credentials username
    
    enter_credentials passwd

    match_username "$username" "$passwd"

}



#user sign-in function
user_sign_in () {

    enter_credentials username

    enter_credentials passwd
    
    enter_credentials number #    ########

    enter_credentials email # ########

    HASH=$(openssl passwd -6 "$passwd")


sqlite3 "$DB" <<EOF
INSERT INTO users (username, hash, number, email)
VALUES ('$username', '$HASH', '$number', '$email');
EOF


}



#Forget passwd function
forget_passwd () {

    enter_credentials username
    enter_credentials number
    enter_credentials email

    if [ $i -gt 0 ]
    then
        RESULT=$(sqlite3 "$DB" "SELECT username FROM users WHERE username='$username' AND number='$number' AND email='$email';")
        
        if [[ "$username" = "$RESULT" ]]
        then
            read -s -p "$username Enter the new Password: " passwd
            echo
            HASH=$(openssl passwd -6 "$passwd")
            sqlite3 "$DB" "UPDATE users SET hash='$HASH' WHERE username='$username' AND number='$number' AND email='$email';"
            echo "Password Updated Successfully"
        else
            echo "Invalid Credentials"
            (( i=i-1 ))
        fi
    else
        echo "Reached Maximum limit"
        block_user
    fi
}




#enter credentail function
enter_credentials() {
if [[ "$1" == "username" || "$1" == "number" || "$1" == "email" ]]
    then
        while [[ -z ${!1} ]]
        do
            read -p "Enter $1: " "$1"
            echo
        done
    else
        while [[ -z ${!1} ]]
        do
            read -s -p "Enter $1: " "$1"
            echo
        done
fi
}



#function for blocking the user for some time.
block_user () {
        auth_sleep=$((auth_sleep + 30))
        echo "You have been Blocked for $auth_sleep seconds"
        sleep $auth_sleep
}






#running the db file funnction
Start_Auth () {
        echo 
        echo "Choose the number or the Option"
            echo "
            1) Login
            2) Sign-in
            3) Forget-Password
            4) quit"
        read -p "Enter the Choice: " choice

        choice=$(echo "$choice" | tr '[:upper:]' '[:lower:]') # making the string or number to lowercase

        echo
        menu
}




#making the menu function
menu () {
    case $choice in
        1|login)
            user_login
        ;;

        2|sign_in)
            user_sign_in
        ;;

        3|forget-password|forgetpassword|forget_password|forget)
            forget_passwd
        ;;

        4|quit)
            echo "Exiting...."
            exit
        ;;

        *)
            clear
            echo "Invalid Option Choosen."
            Start_Auth
        ;;

    esac
}




bash Auth_db.sh
Start_Auth








