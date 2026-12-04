# file tools over a tree of small files
dir=$(mktemp -d)
for ((i = 0; i < 200; i++)); do
  mkdir -p "$dir/d$((i % 10))"
  printf 'alpha %d\nbeta\n' "$i" > "$dir/d$((i % 10))/f$i.txt"
done
find "$dir" -name '*.txt' | wc -l
grep -rl alpha "$dir" | wc -l
cat "$dir"/d1/*.txt | wc -l
ls -R "$dir" | wc -l
cp -r "$dir/d1" "$dir/copy" && rm -rf "$dir"
