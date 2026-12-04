# feed files to xargs with batching, placeholders and null input
cat > show.sh <<'EOF'
echo "$# args:" "$@"
EOF
seq 1 7 | xargs -n 3 "$BASH" show.sh
seq 1 4 | xargs -I{} "$BASH" -c 'echo "item {}"'
printf 'a b\nc d\n' | xargs -n1 "$BASH" show.sh
printf 'a b\nc d\n' | xargs -I X "$BASH" show.sh '[X]'
mkdir -p data
printf '1\n2\n' > 'data/first file.txt'
printf '3\n' > data/second.txt
printf '4\n5\n6\n' > data/third.txt
find data -name '*.txt' -print0 | sort -z | xargs -0 cat | paste -sd+ -
total=$(find data -type f -print0 | xargs -0 cat | paste -sd+ -)
echo "sum=$((total))"
find data -name '*.txt' | sort | xargs -I{} basename {} .txt
printf '%s\n' x y z | xargs "$BASH" show.sh
printf '"quoted arg" plain\\ escaped\n' | xargs -n 1 "$BASH" show.sh
: | xargs -r "$BASH" show.sh never
: | xargs "$BASH" show.sh ran-once
printf 'ok\0two words\0' | xargs -0 -n 1 "$BASH" -c 'echo "$# $1"' _
seq 3 | xargs -n1 "$BASH" -c 'exit 1'; echo "status=$?"
echo 1 | xargs expr 0 '*' >/dev/null; echo "status=$?"
echo x | xargs no-such-command-here 2>/dev/null; echo "status=$?"
echo 255 | xargs "$BASH" -c 'exit "$0"' 2>/dev/null; echo "status=$?"
seq 10 | xargs -L 4 "$BASH" show.sh line
