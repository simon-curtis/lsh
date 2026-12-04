# basename and dirname compared with parameter expansion
for p in /usr/local/lib/libz.so.1.3 src/main.tar.gz plain .hidden dir/.cfg.bak \
         'a b/c d.txt' trailing/slash/ / ./x ../up; do
    base=$(basename -- "$p")
    dir=$(dirname -- "$p")
    stem=${base%.*}
    ext=
    [[ $base == ?*.* ]] && ext=${base##*.}
    printf '[%s] dir=%s base=%s stem=%s ext=%s\n' "$p" "$dir" "$base" "$stem" "$ext"
    printf '    %%/*=%s ##*/=%s %%%%.*=%s #*.=%s\n' "${p%/*}" "${p##*/}" "${p%%.*}" "${p#*.}"
done
p=archive/v2/app.tar.gz
echo "$(basename "$(dirname "$p")") $(basename "${p%.gz}" .tar)"
basename /a/b/c.sh .sh
basename -s .txt /x/one.txt /y/two.txt
dirname a/b/c d/e f
