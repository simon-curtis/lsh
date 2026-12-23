exec 2>&1
"$BASH" -c 'echo out; echo err >&2' | sed 's/^/piped /' | sort
"$BASH" -c 'echo out; echo err >&2' 2>&1 >/dev/null
"$BASH" -c 'echo out; echo err >&2' 3>&1 >/dev/null 2>&3
