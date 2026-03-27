#!/bin/bash

# =============================================
# Linux System Cleaner
# Author: Ihor Kriazhev (IgorUspehov)
# GitHub: https://github.com/IgorUspehov
# =============================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "======================================"
echo "       Linux System Cleaner"
echo "======================================"
echo -e "${NC}"

if [ "$EUID" -ne 0 ]; then
  echo -e "${RED}Please run as root: sudo bash clean.sh${NC}"
  exit 1
fi

TOTAL_BEFORE=$(df / | awk 'NR==2 {print $3}')

echo -e "${YELLOW}[1/6] Cleaning APT cache...${NC}"
apt-get clean -y &>/dev/null
apt-get autoclean -y &>/dev/null
apt-get autoremove -y &>/dev/null
echo -e "${GREEN}    Done.${NC}"

echo -e "${YELLOW}[2/6] Removing old kernels...${NC}"
dpkg -l 'linux-*' | sed '/^ii/!d;/'"$(uname -r | sed "s/\(.*\)-\([^0-9]\+\)/\1/")"'/d;s/^[^ ]* [^ ]* \([^ ]*\).*/\1/;/[0-9]/!d' | xargs apt-get -y purge &>/dev/null
echo -e "${GREEN}    Done.${NC}"

echo -e "${YELLOW}[3/6] Cleaning systemd journal logs (keep last 7 days)...${NC}"
journalctl --vacuum-time=7d &>/dev/null
echo -e "${GREEN}    Done.${NC}"

echo -e "${YELLOW}[4/6] Removing /tmp files...${NC}"
rm -rf /tmp/* &>/dev/null
echo -e "${GREEN}    Done.${NC}"

echo -e "${YELLOW}[5/6] Cleaning thumbnail cache...${NC}"
rm -rf /home/*/.cache/thumbnails/* &>/dev/null
echo -e "${GREEN}    Done.${NC}"

echo -e "${YELLOW}[6/6] Cleaning trash...${NC}"
rm -rf /home/*/.local/share/Trash/* &>/dev/null
echo -e "${GREEN}    Done.${NC}"

TOTAL_AFTER=$(df / | awk 'NR==2 {print $3}')
FREED=$(( (TOTAL_BEFORE - TOTAL_AFTER) / 1024 ))

echo ""
echo -e "${CYAN}======================================"
echo -e "  Cleanup complete!"
echo -e "  Freed approx: ${FREED} MB"
echo -e "======================================${NC}"
