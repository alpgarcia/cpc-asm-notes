#!/bin/bash

RVM="/Applications/Retro Virtual Machine 2.app/Contents/MacOS/Retro Virtual Machine 2" 
MODEL="cpc464@es" 
MEDIA_PATH=$1
COMMAND='run"\n'+
AUTOPLAY="-p"
WARP="-w"

(set -x; "${RVM}" -b="${MODEL}" -i "${MEDIA_PATH}" -c="${COMMAND}" "${AUTOPLAY}" "${WARP}")
