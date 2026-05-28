#!/bin/sh
printf '\033c\033]0;%s\a' Perry and A
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Perry and A.x86_64" "$@"
