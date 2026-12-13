# Bash Data-Processing Script (getopts, sed, awk)

A Bash script that downloads a CSV file, cleans it up with `sed`, and splits it into files with `awk`. Made for **CS 3030 – Scripting Languages** at Weber State University (Fall 2024).

## What it does

`hw/hw3.sh` runs four steps:

1. **Options:** parses `-s` (sed script), `-a` (awk script) and `-f` (data file) with `getopts`, validates them, and prints usage on bad input.
2. **Fetch:** creates a folder named for the current month and downloads the data file with `wget`. It logs the transfer and checks the exit status.
3. **Clean (sed):** `hw/hw3.sed` rewrites dates from `dd/mm/yyyy` to `dd.mm.yyyy`. The original is kept as a `.bak` file.
4. **Split (awk):** `hw/hw3.awk` reads the presidents CSV, groups the records by the century in which each president took office, writes `President1700.txt` through `President2000.txt`, and prints a count for each.

## Run it

```bash
./hw/hw3.sh -f presidents.csv -s hw/hw3.sed -a hw/hw3.awk
```

The data file was served from the course web server, so the download step only works inside the class environment. The sed and awk scripts also run on their own against any CSV of the same shape.

## Also in this repo

Class notes and small exercises on grep, regular expressions, sed and awk (the text files and `notes/`).

## Tech

Bash, sed, awk, wget
