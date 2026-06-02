#!/bin/sh

set -eu

id=$(for name in $(ls ~/.config/argen/sessions/*.sh); do echo $(basename "${name%.sh}"); done | fuzzel -d -p'session> ')
if argenctl context list | grep "^${id}\$"; then
    argenctl context switch "${id}"
    exit
fi
argenctl context new "$id"

first=$(argenctl output list --json | jq -r 'min_by(80000 * .y + .x).id')
length=$(argenctl output list --json | jq -r 'length')
for n in $(seq $length); do
    current=$(argenctl output list --json | jq -r '.[] | select(.focused).id')
    if [ "$current" = "$first" ]; then
        break
    fi
    argenctl output focus next
done

if [ -e ~/.lightmode ]; then
    THEME=light
else
    THEME=dark
fi
export TERMINAL="footclient -o initial-color-theme=$THEME"

exec sh ~/.config/argen/sessions/"${id}.sh"
