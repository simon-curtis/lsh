dir=$(mktemp -d)
cd "$dir"
printf 'a\nb\n' > two
printf 'a\n' > one
printf 'a\na\n' > same
: > none
printf 'abc\nxyz\n' > text
grep -P -e a -e b text 2>&1; echo "status $?"
grep -P -e a -e a text 2>&1; echo "status $?"
for file in two one same none; do
    echo "$file:"
    grep -P -f $file text 2>&1; echo "status $?"
    grep -vP -f $file text 2>&1; echo "status $?"
done
grep -P 'a
b' text 2>&1; echo "status $?"
grep -P '' text; echo "status $?"
grep -oP '' text; echo "status $?"
cd /
rm -r "$dir"
