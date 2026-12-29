#!/bin/bash
#
# SPDX-FileCopyrightText: Cosmic-OS
# SPDX-License-Identifier: Apache-2.0
#
# Shown by lunch and when a build is done:
#   cos_banner.sh start <version> <device> <variant> <type>
#   cos_banner.sh complete <version> <package>
#

W=$'\e[1;38;2;242;238;255m'  # soft white
G=$'\e[1;38;2;255;196;94m'   # comet gold
D=$'\e[38;2;181;123;255m'    # violet
R=$'\e[0m'

line="${D}  ──────────────────────────────────────────────────────${R}"

cat <<EOF

${D}        .        *${G}                        _.-~=${R}
${G}                                    _.-~==~-'${R}
${D}             .${G}               _.-~=====~-'${D}    *${R}
${D}        *${G}              _.-~=======~-'  _.-~${R}
${G}                 _.-~=========~-'_.-~=~-'${R}
${G}               .~=========~-'.-~=~-'${D}       .${R}
${G}              ( ${W}@@${G} )==~-'~-'${R}
${G}               '~~'${D}                *${R}

${W}    ▄█████  ▄████▄  ▄█████ ██▄   ▄██ ██ ▄█████${R}
${W}    ██      ██  ██  ██     ███▄ ▄███ ██ ██${R}
${W}    ██      ██  ██  ▀████▄ ██ ▀█▀ ██ ██ ██${R}
${W}    ██      ██  ██      ██ ██     ██ ██ ██${R}
${W}    ▀█████  ▀████▀  █████▀ ██     ██ ██ ▀█████${R}

${line}
EOF

case "$1" in
start)
    echo "${G}   Ready to build${W}  $2${R}"
    echo "${line}"
    echo "${G}   Device   ${W}$3${R}"
    echo "${G}   Variant  ${W}$4${R}"
    echo "${G}   Type     ${W}$5${R}"
    echo "${line}"
    ;;
complete)
    echo "${G}   Package complete${W}  $2${R}"
    echo "${line}"
    if [ -f "$3" ]; then
        echo "${G}   Folder  ${W}$(dirname "$3")${R}"
        echo "${G}   Zip     ${W}$(basename "$3")${R}"
        if [ -f "$3.sha256sum" ]; then
            echo "${G}   SHA256  ${W}$(cut -d' ' -f1 "$3.sha256sum")${R}"
        fi
        echo "${G}   Size    ${W}$(du -shL "$3" | cut -f1)${R}"
        echo "${line}"
    fi
    ;;
esac
echo
