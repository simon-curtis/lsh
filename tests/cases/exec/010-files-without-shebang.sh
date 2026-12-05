# A text file without #! runs as a shell script, an empty one does nothing, and a binary one cannot run.
d=$(mktemp -d)
printf 'echo "text script: $1"\nexit 4\n' > "$d/text"
: > "$d/empty"
printf '\0\1\2binary' > "$d/binary"
chmod +x "$d/text" "$d/empty" "$d/binary"
"$d/text" arg; echo "status=$?"
"$d/empty"; echo "status=$?"
"$d/binary" 2>/dev/null; echo "status=$?"
rm -r "$d"
