#!/bin/sh
printf '\033c\033]0;%s\a' GWJ_100
base_path="$(dirname "$(realpath "$0")")"
"$base_path/GWJ_100.x86_64" "$@"
