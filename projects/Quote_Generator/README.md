# Random Quote Generator

A lightweight Bash utility that reads a text file of quotes and displays a
random one in the terminal each time it's run, wrapped in a friendly
welcome banner addressed to the current user.

## What the project does

This script turns any plain text file of quotes (one per line) into a
simple "quote of the moment" tool:

- Takes a quotes file as input.
- Loads every line of that file into memory.
- Randomly selects one line and displays it inside a decorated banner that
  greets whoever is running the script.

It's a small, self-contained example of reading structured text data,
storing it in an array, and using randomness to create a simple
interactive experience — all using nothing but core Bash features.

## Tech Used

- **Bash** — handles argument parsing, file reading, arrays, and output
  formatting.
- **Bash Arrays** — quotes are loaded line-by-line into an indexed array
  (`quote[]`).
- **`$RANDOM`** — Bash's built-in pseudo-random number generator, used to
  pick a random index from the array.
- **Plain text storage** — quotes are stored in a simple `.txt` file,
  making the "database" human-readable and easy to edit.

## Key Benefits

- **Extremely lightweight** — no external dependencies, databases, or
  libraries; runs instantly on any system with Bash.
- **Fully customizable content** — since quotes are just plain text lines,
  anyone can add, remove, or edit quotes without touching the script at
  all.
- **Reusable design** — because the quotes file is passed as an argument
  rather than hardcoded, the same script can power multiple different
  quote collections (motivational, funny, tech, etc.) just by swapping the
  input file.
- **Great for learning core Bash concepts** — demonstrates file reading
  loops, array population, randomness, and clean terminal formatting in a
  small, easy-to-follow script.

## Files

| File                          | Purpose                                |
|-------------------------------|-----------------------------------------|
| `Random_Quote_Generator.sh`   | The script                              |
| `quotes.txt`                  | A file of quotes, one per line          |

## How It Works (Detailed Walkthrough)

1. Takes the quotes file as a **command-line argument** (`$1`) and
   validates that it was provided and exists in the current directory
   before continuing.
2. Reads the file **line by line** into a Bash array (`quote[]`) using a
   `while read` loop, counting the total number of lines as it goes
   (`i`).
3. Picks a random index with `$((RANDOM % i))` — Bash's built-in `$RANDOM`
   variable — ensuring a different quote is chosen almost every run.
4. Prints the chosen quote inside a banner that greets the current system
   user via `$(whoami)`, giving the output a personalized touch.

## Usage

```bash
chmod +x Random_Quote_Generator.sh
./Random_Quote_Generator.sh quotes.txt
```

Example output:
```
----------------------------------------------------------------------------------------------
===================================  Welcome yourname  =====================================

The only way to do great work is to love what you do. - Steve Jobs

----------------------------------------------------------------------------------------------
```
