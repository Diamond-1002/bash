# Project Auth — Bash + SQLite Authentication System

A command-line authentication system built entirely in Bash, backed by a
SQLite database. It provides a full login flow — sign-up, login, and
password recovery — complete with salted password hashing and a
login-attempt lockout mechanism, all without needing any external
programming language or web framework.

## What the project does

This project recreates the core building blocks of a typical web app's
authentication system, but entirely from the command line using shell
scripting and SQLite:

- New users can **create an account** with a username, password, phone
  number, and email.
- Existing users can **log in** with their username and password.
- Users who forget their password can **recover access** by verifying
  their identity with their username, phone number, and email, then set a
  new password.
- An **admin account** is automatically created the first time the script
  is run, seeding the database with an initial privileged user.
- Repeated failed login attempts trigger a **temporary lockout**, which
  grows longer each time the limit is hit.

## Tech Used

- **Bash** — drives the entire application logic: menus, input handling,
  functions, and control flow.
- **SQLite3** — a lightweight, file-based database used to persist user
  records (`my_db.db`), queried directly through the `sqlite3` CLI.
- **OpenSSL** — used to generate salted **SHA-512 crypt hashes**
  (`openssl passwd -6`) for secure password storage.
- **Shell functions & recursion** — the whole menu system is built from
  modular Bash functions that call each other.

## Key Benefits

- **Zero external dependencies beyond standard Linux tools** — no
  language runtime, no web server, no package manager needed; it runs
  anywhere Bash, SQLite, and OpenSSL are available.
- **Real password security fundamentals** — passwords are never stored in
  plaintext; they're hashed and salted using the same SHA-512 crypt
  algorithm Linux itself uses for system passwords.
- **Persistent storage** — user accounts survive across script runs since
  everything is saved to a real SQLite database file rather than memory or
  temporary files.
- **Self-contained account recovery** — users don't need email/SMS
  integrations to reset their password; identity is verified using details
  already on file.
- **A strong learning project** — demonstrates how authentication systems
  work under the hood (hashing, salting, database schemas, and attempt
  limiting) using nothing but shell scripting.

## Files

| File            | Purpose                                                        |
|-----------------|-----------------------------------------------------------------|
| `Auth_db.sh`    | First-run setup — creates the SQLite DB and the initial admin user |
| `Auth.sh`       | Main entry point — the interactive login/sign-up/forgot-password menu |
| `my_db.db`      | SQLite database file (created automatically, holds the `users` table) |

## How It Works (Detailed Walkthrough)

### 1. Database bootstrap (`Auth_db.sh`)
- On first run (if `my_db.db` doesn't exist yet), it prompts for admin
  **username, password, phone number, and email**.
- Hashes the admin password with `openssl passwd -6` (SHA-512 crypt).
- Creates a `users` table:
  ```sql
  CREATE TABLE users (
      username TEXT PRIMARY KEY,
      hash     TEXT NOT NULL,
      role     TEXT DEFAULT 'user',
      number   TEXT NOT NULL,
      email    TEXT NOT NULL
  );
  ```
- Inserts the admin as the first row with `role = 'admin'`.
- `Auth.sh` calls this script automatically on every run, so it's a no-op
  after the first time (the DB already exists).

### 2. Main menu (`Auth.sh`)
On startup you're shown:
```
1) Login
2) Sign-in
3) Forget-Password
4) quit
```

- **Login** (`user_login`)
  - Prompts for username and password.
  - `match_username` checks the username exists in the DB.
  - `match_passwd` re-hashes the entered password using the **same salt**
    extracted from the stored hash (`openssl passwd -6 -salt ...`) and
    compares it against the stored hash.
  - You get **3 attempts** (tracked via the `i` counter). Exceeding them
    triggers `block_user`.

- **Sign-in** (`user_sign_in`)
  - Collects username, password, phone number, and email.
  - Hashes the password and inserts a new row into `users`.

- **Forget-Password** (`forget_passwd`)
  - Verifies identity by matching username + phone number + email together.
  - If they match, prompts for (and silently reads) a new password and
    updates the stored hash.
  - Also limited by the shared attempt counter.

- **Blocking** (`block_user`)
  - Adds 30 seconds to a growing `auth_sleep` timer and sleeps for that
    long, so repeated wrong attempts get progressively more expensive.

### 3. Shared input helper (`enter_credentials`)
- A generic prompt loop used by both scripts.
- Uses **plain `read -p`** for non-secret fields (`username`, `number`,
  `email`) and **`read -s -p`** (silent input) for anything else, i.e.
  passwords.
- Loops until the variable is non-empty, so you can't submit blank fields.

## Usage

```bash
chmod +x Auth.sh Auth_db.sh
./Auth.sh
```

The first run will walk you through creating the admin account; every run
after that goes straight to the login menu.
