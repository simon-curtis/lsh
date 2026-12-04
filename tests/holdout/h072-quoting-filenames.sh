# handle filenames with spaces, globs, quotes and leading dashes
mkdir files
cd files || exit 1
names=('plain' 'with space' 'two  spaces' 'single'\''quote' 'star[1]' '-dash' '$dollar' 'semi;colon' 'am&p' '(paren)')
for n in "${names[@]}"; do
    printf '%s\n' "$n" > "./$n"
done

count=0
for f in *; do
    [ "$(cat -- "$f")" = "$f" ] && count=$((count+1))
done
echo "$count of ${#names[@]} match"
printf '<%s>\n' *
ls -- *space*
pat='star[1]'
echo $pat
echo "$pat"
[[ $pat == $pat ]] && echo "unquoted matches" || echo "unquoted differs"
[[ $pat == "$pat" ]] && echo "quoted matches"
mv -- -dash dashed
cp 'with space' 'with space.bak'
rm -- 'two  spaces' '$dollar'
ls | wc -l | tr -d ' '
find . -type f -name '*;*'
find . -type f -name '*\[*'
var='w*'
echo $var
echo "$var"
