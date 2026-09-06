# Remote Backup Script

A Bash automation script that creates a timestamped archive of a scripts
directory and securely copies it to a remote server — designed to run on
a schedule via cron for hands-off, ongoing backups.

## What the project does

This script automates a common sysadmin task: taking regular backups of
important files and keeping a copy safely stored on a separate remote
machine, so data isn't lost if the local system fails.

- **Archives** a target directory into a single `.tar` file.
- **Timestamps** each backup so every run produces a uniquely named file,
  preventing older backups from being overwritten.
- **Verifies** that the archive was actually created before attempting to
  transfer it.
- **Transfers** the backup to a remote server over a secure connection.
- **Checks** whether the remote transfer succeeded or failed.
- Is built to be **scheduled with cron**, so backups happen automatically
  at regular intervals without manual intervention.

## Tech Used

- **Bash** — orchestrates the entire backup and transfer workflow.
- **`tar`** — used to bundle the target directory into a single archive
  file for easy storage and transport.
- **`scp` (Secure Copy)** — transfers the backup file to a remote server
  over SSH, keeping the transfer encrypted.
- **SSH key-based authentication** — enables the script to connect to the
  remote server without manual password entry, which is essential for
  unattended, automated runs.
- **`cron`** — used to schedule the script to run automatically at fixed
  intervals (e.g. daily or nightly).

## Key Benefits

- **Automated data protection** — backups happen on a schedule without
  anyone needing to remember to run them.
- **Off-site redundancy** — copying backups to a remote server protects
  against local hardware failure, accidental deletion, or disk corruption.
- **Secure by design** — using `scp` over SSH means backup data is
  encrypted in transit rather than sent in the clear.
- **Unique, traceable backups** — the timestamp-based naming convention
  means every backup is preserved individually and easy to identify by
  the exact date and time it was taken.
- **Simple and dependency-light** — built entirely from standard Linux
  tools (`tar`, `scp`, `cron`) that are available on virtually any
  Unix-like system, with no extra software to install.

## Files

| File                  | Purpose                                          |
|-----------------------|---------------------------------------------------|
| `remote_backup.sh`    | The backup and remote-transfer script             |

## How It Works (Detailed Walkthrough)

1. **Generates a unique filename** for the backup using the current date
   and time:
   ```bash
   filename="Backups_$(date +%j_%B_%Y__%H_%M_%S).tar"
   ```
   (`%j` = day of year, so filenames look like `Backups_218_August_2026__14_30_05.tar`)

2. **Creates the archive** with `tar`:
   ```bash
   tar -cf /path/to/backups/${file} /path/to/scripts
   ```
   Bundles everything in the source directory into a single `.tar` file
   inside the backups folder.

3. **Verifies the backup was created** by checking whether the new
   filename shows up in the backups directory listing, giving immediate
   feedback on whether the archive step succeeded.

4. **Copies the archive to a remote host** using `scp`:
   ```bash
   scp /path/to/backups/${file} user@remote_ip:/destination
   ```
   This relies on **passwordless SSH** (key-based authentication) being
   set up beforehand between the local machine and the remote server, so
   the transfer can run unattended.

5. **Checks the exit code** of the `scp` command to report whether the
   remote copy succeeded or failed, giving clear feedback after each run.

6. Is designed to be added to **cron**, so it runs automatically at
   regular intervals for continuous, ongoing backup protection.

## Requirements

- `tar`, `scp` (from `openssh-client`)
- Passwordless SSH key authentication already configured to the remote host
- Source, local backup, and remote destination paths configured to match
  your own environment

## Usage

```bash
chmod +x remote_backup.sh
./remote_backup.sh
```

To run it automatically, add a line to your crontab (`crontab -e`), e.g.
every night at 2 AM:
```
0 2 * * * /path/to/remote_backup.sh
```
