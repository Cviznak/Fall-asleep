#!/bin/sh
printf '\033c\033]0;%s\a' Countdown
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Countdown_linux.x86_64" "$@"
