short() { sed 's/.*line [0-9]*: //'; }
command_not_found_handle() {
    echo "missing <$1> $# in $FUNCNAME, given ${given-nothing}"
    changed=yes
    return 4
}
missing-command one two
echo "$?"
given=value missing-command
''
command missing-command
missing-command > part
cat part
missing-command | cat
echo "$(missing-command)"
missing-command && echo yes || echo no
missing-command &
wait "$!"
echo "$? ${changed-unchanged}"
{ ./missing-command; echo "$?"; } 2>&1 | short
{ type missing-command; echo "$?"; } 2>&1 | short
(exec missing-command) 2>&1 | short
trap 'echo bye' EXIT
command_not_found_handle() { exit 3; }
missing-command
echo "$?"
command_not_found_handle() { read -r line; echo "read $line"; }
echo text | missing-command
export -f command_not_found_handle
echo inherited | "$BASH" -c missing-command
unset -f command_not_found_handle
missing-command 2>&1 | short
set -e
command_not_found_handle() { return 5; }
missing-command
echo unreached
