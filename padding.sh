#! /bin/bash

readarray -t files < <(printf '%s\n' *.mp4 | sort -V)
total_files="${#files[@]}"

[ "$total_files" -lt 2 ] && total_files=2

for i in "${files[@]}"; do
	padCount=$(printf "%0${total_files}d" "$count")
done
