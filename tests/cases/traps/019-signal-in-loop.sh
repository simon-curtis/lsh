"$BASH" -c 'trap "exit 5" TERM; while :; do kill $$; done'
echo "exit in a trap: $?"
"$BASH" -c 'trap "echo caught" TERM; trap - TERM; kill $$; echo alive' 2> /dev/null
echo "removed: $?"
"$BASH" -c 'while exit 5; do :; done; echo alive'
echo "exit in a condition: $?"
"$BASH" -c 'until exit 6; do :; done; echo alive'
echo "exit in an until: $?"
