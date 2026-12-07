d=$(mktemp -d)
ended=$("$BASH" -c 'echo $$')
mkdir "$d/lsh-$ended"
: > "$d/lsh-$ended/1"
TMPDIR=$d TEMP=$d TMP=$d "$BASH" -c 'cat <(echo two)'
ls -A "$d" | sed 's/[0-9][0-9]*$/PID/'
rm -rf "${d:?}"
echo done
