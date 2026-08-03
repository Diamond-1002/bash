#!/bin/bash

DB="my_db.db"


#enter credentail function for the admin
enter_credentials_admin() {
if [[ "$1" == "username_admin" || "$1" == "number_admin" || "$1" == "email_admin" ]]
    then
        while [[ -z ${!1} ]]
        do
            read -p "Enter the Admin $1: " "$1"
            echo
        done
    else
        while [[ -z ${!1} ]]
        do
            read -s -p "Enter the Admin $1: " "$1"
            echo
        done
fi
}



if [[ ! -f "$DB" ]]
then

    #entering the admin credentials
    enter_credentials_admin username_admin
    enter_credentials_admin passwd_admin
    enter_credentials_admin number_admin
    enter_credentials_admin email_admin

    # Hash the default admin password
    HASH=$(openssl passwd -6 "$passwd_admin")

    sqlite3 "$DB" <<EOF
CREATE TABLE IF NOT EXISTS users (
    username    TEXT PRIMARY KEY,
    hash        TEXT NOT NULL,
    role        TEXT DEFAULT 'user',
    number      TEXT NOT NULL,
    email       TEXT NOT NULL

);

INSERT INTO users (username, hash, role, number, email)
VALUES ('$username_admin', '$HASH', 'admin', '$number_admin', '$email_admin');
EOF

    echo "Database created and admin inserted."
else
    echo
fi