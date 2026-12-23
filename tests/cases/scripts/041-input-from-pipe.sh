# the commands of a script on a pipe read the lines after them, and the shell goes on with what they leave
feed() { cat | "$BASH" "$@" 2>&1 | sed 's/^[^ ]*: line/line/'; }
feed <<'END'
read word
next line
echo "got $word"
if read word; then
echo "in $word"
fi
data
head -n1 /dev/stdin >/dev/null </dev/null; f() { read word; echo "f:$word"; }; f
argument
cat <<HERE; read word
here $((1+
1))
HERE
after document
echo "$word" \
  continued
(read word; echo "sub $word")
subshell
word=$(read word; echo "$word")
captured
echo "$word" $LINENO
trap 'echo ends' EXIT
echo one; exit 3; echo no
left ( ( over
END
feed -s first second <<'END'
echo "$1 $2 $#"
echo before
echo two (
echo never
END
feed <<'END'
while read -r word; do echo "[$word]"; done
a
b
END
feed <<'END'
echo one
if true
END
