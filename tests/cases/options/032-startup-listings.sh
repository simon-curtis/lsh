# -o and -O without a name list the options and go on
for flag in -o +o -xo; do
    "$BASH" "$flag" < /dev/null 2> /dev/null | grep 'errexit\|xtrace\|noglob\|pipefail'
    echo "status ${PIPESTATUS[0]}"
done
for flag in -O +O; do
    "$BASH" "$flag" < /dev/null | grep 'glob\|login_shell\|sourcepath\|extquote'
    echo "status ${PIPESTATUS[0]}"
done
echo 'echo from input' | "$BASH" -O | tail -n 1
"$BASH" -c -o 2> /dev/null | grep errexit
"$BASH" -co > /dev/null 2>&1; echo "status $?"
