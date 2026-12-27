#!/bin/sh
printf '\033c\033]0;%s\a' BrickBreaker
base_path="$(dirname "$(realpath "$0")")"
"$base_path/BrickBreaker.x86_64" "$@"
