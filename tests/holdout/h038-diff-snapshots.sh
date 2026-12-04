# compare two directory snapshots and report changes
mkdir -p before after
for f in a b c d; do echo "$f v1" > before/$f; done
for f in a b d e; do echo "$f v1" > after/$f; done
echo "b v2" > after/b

ls before > l1
ls after > l2
echo "removed: $(comm -23 l1 l2 | paste -sd, -)"
echo "added: $(comm -13 l1 l2 | paste -sd, -)"

changed=0
for f in $(comm -12 l1 l2); do
    if diff -q "before/$f" "after/$f" >/dev/null; then
        echo "same: $f"
    else
        echo "changed: $f"
        changed=1
    fi
done

diff -r before before > /dev/null; echo "identical dirs: $?"
diff before/a before/c > /dev/null; echo "different files: $?"
diff before/a nonexistent > /dev/null 2>&1; echo "trouble: $?"
cat l1 l2 | sort | uniq -d | tr '\n' ' '
echo
cat l1 l2 | sort | uniq -u | tr '\n' ' '
echo
exit $changed
