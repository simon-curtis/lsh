# $! in a line typed at the prompt is the last job's process id, not a history reference
printf '%s\n' 'true &' 'echo "x$!;y" | tr -d 0-9' 'echo hi' '!echo' | "$BASH" -i 2>/dev/null
