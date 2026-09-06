# Automated Bug Bounty Recon Script

A Bash-based automation tool that streamlines the reconnaissance phase of a
bug bounty or penetration testing engagement. Instead of manually running
network scans and directory brute-forcing tools one by one, this script
runs them for you in a single guided workflow and organizes the results
neatly into a dedicated folder.

## What the project does

Reconnaissance is usually the first and most repetitive step of any
security assessment — you scan the target's open ports and services, then
probe its web server for hidden directories and files. This script
automates both steps back to back:

1. **Sets up a workspace** — asks for a directory name to store all
   results for this specific engagement, keeping every target's findings
   separate and organized.
2. **Collects target details** — takes a target IP (for network scanning)
   and a target URL (for web scanning).
3. **Runs an in-depth Nmap scan** on the target IP to discover open ports,
   running services, service versions, and OS details, saving everything
   to `nmap_output.txt`.
4. **Runs a Gobuster directory scan** on the target URL to uncover hidden
   directories and files on the web server, saving everything to
   `gobuster_output.txt`.

By the end, you have a clean, organized folder containing two ready-to-read
recon reports for the target — without having to type out long tool
commands by hand each time.

## Tech Used

- **Bash** — the entire workflow, including input handling and control
  flow, is scripted in shell.
- **Nmap** — industry-standard network scanning tool used for host
  discovery, port scanning, service/version detection, and OS fingerprinting.
- **Gobuster** — a fast directory/file brute-forcing tool used to discover
  hidden paths on a web server.
- **Shell built-ins** — functions, conditionals, and `read` are used to
  build the interactive menu and reusable input-validation logic.

## Key Benefits

- **Saves time** — turns a multi-step manual recon process into a single
  script execution.
- **Consistency** — every scan follows the same structure and produces the
  same output format, making results easy to compare across different
  targets.
- **Organization** — automatically creates a dedicated folder per
  engagement, so recon data doesn't get mixed up between different targets.
- **Beginner-friendly automation** — a great example of using core Bash
  concepts (functions, conditionals, loops, and external tool
  orchestration) to build a genuinely useful security tool.

## How It Works (Detailed Walkthrough)

- The `created()` function handles workspace setup — it checks if the
  requested directory already exists. If it doesn't, it creates it. If it
  does, it asks whether to reuse the same folder or abort, preventing
  accidental mixing of old and new scan data.
- The `check_input()` function is a lightweight validator that warns the
  user if they leave the IP or URL field blank, since either input is
  optional depending on what you're testing.
- The Nmap command used is:
  ```bash
  nmap -Pn -sV -A -v -T4 <target_ip>
  ```
  - `-Pn` skips the host discovery ping, so the scan proceeds even if the
    target blocks ping requests.
  - `-sV` detects the version of services running on open ports.
  - `-A` enables aggressive scanning — OS detection, script scanning,
    version detection, and traceroute all in one flag.
  - `-T4` speeds up the scan using a faster timing template.
- The Gobuster command used is:
  ```bash
  gobuster dir -u <target_url> -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt
  ```
  This brute-forces common directory and file names against the target URL
  using a well-known wordlist bundled with tools like Kali Linux.
- Both tools' outputs are redirected into text files inside the
  engagement's folder, so nothing is lost once the terminal is closed.

## Requirements

- `nmap`
- `gobuster`
- The dirbuster wordlist at
  `/usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt`
  (commonly pre-installed on Kali Linux, or available via SecLists)

## Usage

```bash
chmod +x Automated_Bug_Bounty.sh
./Automated_Bug_Bounty.sh
```

You'll be prompted for:
- Engagement directory name
- Target IP
- Target URL

Results are written as `nmap_output.txt` and `gobuster_output.txt` inside
that directory.
