#!/usr/bin/env bash
# suid_sgid_min.sh — minimal SUID/SGID tracker
set -euo pipefail

purpose(){                               # guess purpose from name/description
  n="$(basename "$1" | tr A-Z a-z)"; d="$2"
  case "$n" in
    passwd|chpasswd|usermod|useradd|userdel) echo "Account/password management"; return;;
    sudo|doas) echo "Privilege delegation"; return;;
    su) echo "Switch user"; return;;
    ping|ping6) echo "ICMP reachability"; return;;
    mount|umount|fusermount*) echo "Mount/unmount ops"; return;;
    newgrp) echo "Group switching"; return;;
    chsh|chfn) echo "Account property change"; return;;
  esac
  [[ "$d" =~ ELF ]] && { echo "Privileged ELF helper?"; return; }
  [[ "$d" =~ [Ss]cript|text ]] && { echo "Script — review carefully"; return; }
  echo "Unknown — review"
}

pkgof(){                                  # package owning file (if any)
  command -v dpkg-query >/dev/null && { dpkg-query -S "$1" 2>/dev/null | sed 's/:.*//' | head -n1 && return; }
  command -v rpm >/dev/null && { rpm -qf "$1" 2>/dev/null && return; }
  echo "-"
}

echo -e "SUID\tSGID\tOWNER\tPACKAGE\tPATH\tPURPOSE"
find "${1:-/}" -xdev -type f \( -perm -4000 -o -perm -2000 \) 2>/dev/null | while read -r f; do
  suid=$([ -u "$f" ] && echo YES || echo -); sgid=$([ -g "$f" ] && echo YES || echo -)
  owner=$(stat -c %U "$f" 2>/dev/null || ls -ld "$f" | awk '{print $3}')
  desc=$(file -b "$f" 2>/dev/null || echo "")
  echo -e "${suid}\t${sgid}\t${owner}\t$(pkgof "$f")\t$f\t$(purpose "$f" "$desc")"
done
