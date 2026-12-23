# a script on standard input that is a file: commands move the position the shell goes on from
cat > script <<'END'
read word
next line
echo "got $word"
"$BASH" -c 'read word; echo "child $word"'
for the child
head -c 5
1234
echo "line $LINENO"
exec < other; echo same line
echo not reached
END
printf 'echo other one\necho other $LINENO\n' > other
"$BASH" < script
printf 'echo closing\nexec 0<&-\necho no\n' > script
"$BASH" < script
echo "status $?"
