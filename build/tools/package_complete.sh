#!/bin/bash
#
# SPDX-FileCopyrightText: Cosmic-OS
# SPDX-License-Identifier: Apache-2.0
#
# Shown when a build is done: package_complete.sh <package> <version>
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
${G}   Package complete${W}  $2${R}
${line}
EOF

if [ -f "$1" ]; then
    echo "${G}   Folder  ${W}$(dirname "$1")${R}"
    echo "${G}   Zip     ${W}$(basename "$1")${R}"
    if [ -f "$1.sha256sum" ]; then
        echo "${G}   SHA256  ${W}$(cut -d' ' -f1 "$1.sha256sum")${R}"
    fi
    echo "${G}   Size    ${W}$(du -shL "$1" | cut -f1)${R}"
    echo "${line}"
fi
echo
