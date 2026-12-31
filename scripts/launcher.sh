#!/bin/bash
# starts the game from the ports list: beside its folder, in it, or on muOS with the folder in the card's own ports folder
script="$(readlink -f "$0")"
here="$(cd "$(dirname "$script")" && pwd)"
for d in "$here" "$here/MK8 Redux" "$here/../../ports/MK8 Redux" "/mnt/mmc/ports/MK8 Redux" "/mnt/sdcard/ports/MK8 Redux" ""; do [ ! -f "$d/engine/play.sh" ] || break; done
# without its folder there's no other log to say so in
[ -n "$d" ] || { echo "MK8 Redux.sh: no MK8 Redux folder with engine/play.sh in it: copy the MK8 Redux folder and MK8 Redux.sh into the same folder ($here)" | tee "$here/mk8rlog.txt"; exit 1; }
# ArkOS runs ports as a user, and a copy over USB leaves nothing executable
[ "$(id -u)" = 0 ] || exec sudo -n bash "$d/engine/play.sh"
exec bash "$d/engine/play.sh"
