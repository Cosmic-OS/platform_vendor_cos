#!/bin/bash -e
#
# Copyright (C) 2016 The CyanogenMod Project
#               2017-2024 The LineageOS Project
#               2026 Cosmic-OS
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

PARAM_OUT=$1
PARAM_GENDIR=$2
PARAM_BOOTANIMATION_TAR=$3
PARAM_DESC_TXT=$4
PARAM_SOONG_ZIP=$5
SCREENHEIGHT=$6
SCREENWIDTH=$7

INTERMEDIATES=$PARAM_GENDIR/intermediates

rm -rf $INTERMEDIATES
mkdir -p $INTERMEDIATES

tar xf $PARAM_BOOTANIMATION_TAR -C $INTERMEDIATES

# The frames are square. trim.txt places them in the middle of the screen, as wide as its short side.
if [ $SCREENHEIGHT -lt $SCREENWIDTH ]; then
    SIZE=$SCREENHEIGHT
else
    SIZE=$SCREENWIDTH
fi
TRIM="${SIZE}x${SIZE}+$(((SCREENWIDTH - SIZE) / 2))+$(((SCREENHEIGHT - SIZE) / 2))"

for PART in $INTERMEDIATES/part*; do
    for FRAME in $PART/*.jpg; do
        echo "$TRIM"
    done > $PART/trim.txt
done

echo "$SCREENWIDTH $SCREENHEIGHT 30" > $INTERMEDIATES/desc.txt
cat $PARAM_DESC_TXT >> $INTERMEDIATES/desc.txt

$PARAM_SOONG_ZIP -L 0 -o $PARAM_OUT -C $INTERMEDIATES -D $INTERMEDIATES
