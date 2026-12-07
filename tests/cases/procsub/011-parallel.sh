d=$(mktemp -d)
for i in 1 2 3 4; do
    cat <(echo "$i"; sleep 0.2) > "$d/$i" &
done
wait
cat "$d/1" "$d/2" "$d/3" "$d/4"
rm -rf "${d:?}"
