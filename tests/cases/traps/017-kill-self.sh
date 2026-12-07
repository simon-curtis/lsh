"$BASH" -c 'kill -9 $$; echo alive'
echo "kill: $?"
"$BASH" -c 'trap "echo exit trap" EXIT; kill $$; echo alive'
echo "term: $?"
"$BASH" -c 'trap "echo exit trap" EXIT; kill -9 $$; echo alive'
echo "kill skips exit trap: $?"
"$BASH" -c 'f() { kill -INT $$; echo in f; }; f; echo after'
echo "function: $?"
"$BASH" -c 'trap "echo caught" TERM; (kill $$); echo after'
echo "trapped from subshell: $?"
"$BASH" -c 'trap "" TERM; kill $$; echo ignored'
echo "ignored: $?"
printf '%s\n' 'kill $$; echo alive' 'kill -INT $$; echo not shown' 'echo end' | "$BASH" -i 2> /dev/null
echo "interactive: $?"
d=$(mktemp -d)
printf '#!/bin/sh\nkill $$\necho alive\n' > "$d/term.sh"
printf '#!/bin/sh\ntrap "echo script exit" EXIT\nkill -9 $$\necho alive\n' > "$d/kill.sh"
chmod +x "$d/term.sh" "$d/kill.sh"
"$d/term.sh" 2> /dev/null
echo "script term: $?"
"$d/kill.sh" 2> /dev/null
echo "script kill: $?"
rm -rf "${d:?}"
