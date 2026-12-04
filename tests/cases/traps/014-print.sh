# trap -p prints a reusable form
trap 'echo "it'\''s done"' EXIT
trap -p EXIT
x=$(trap -p EXIT)
[ -n "$x" ] && echo captured
