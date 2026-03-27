# 🧹 Linux System Cleaner

A simple Bash script to free up disk space on Debian/Ubuntu-based Linux systems.

## Result

![Result](Снимок%20экрана%20от%2027.03.2026%2011-52-22.png)

## What it does

- Cleans APT package cache
- Removes unused old kernels
- Clears systemd journal logs (keeps last 7 days)
- Deletes /tmp files
- Removes thumbnail cache
- Empties user trash

## Usage

git clone https://github.com/IgorUspehov/-linux-cleaner.git
cd -- -linux-cleaner
chmod +x clean.sh
sudo bash clean.sh

## Desktop shortcut (Linux Mint / Ubuntu)

Copy Очистка-системы.desktop from this repo to your desktop, make it executable, then right-click and select Allow launching.

## Requirements

- Debian / Ubuntu / Linux Mint
- Root access (sudo)

## Author

Ihor Kriazhev — github.com/IgorUspehov
AI-assisted automation | Linux | Android | Python
