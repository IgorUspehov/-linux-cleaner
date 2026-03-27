# 🧹 Linux System Cleaner

A simple Bash script to free up disk space on Debian/Ubuntu-based Linux systems.

## What it does

- Cleans APT package cache
- Removes unused old kernels
- Clears systemd journal logs (keeps last 7 days)
- Deletes `/tmp` files
- Removes thumbnail cache
- Empties user trash

## Usage

```bash
git clone https://github.com/IgorUspehov/linux-cleaner.git
cd linux-cleaner
sudo bash clean.sh
```

## Requirements

- Debian / Ubuntu / Linux Mint
- Root access (`sudo`)

## Example output

```
======================================
       Linux System Cleaner
======================================
[1/6] Cleaning APT cache...    Done.
[2/6] Removing old kernels...  Done.
[3/6] Cleaning journal logs... Done.
[4/6] Removing /tmp files...   Done.
[5/6] Cleaning thumbnails...   Done.
[6/6] Cleaning trash...        Done.

======================================
  Cleanup complete!
  Freed approx: 340 MB
======================================
```

## Author

Ihor Kriazhev — [github.com/IgorUspehov](https://github.com/IgorUspehov)

AI-assisted automation | Linux | Android | Python
