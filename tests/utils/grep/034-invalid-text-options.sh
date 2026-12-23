printf 'abc\nabc\xff\nabc\nxyz\n' > matching
printf 'abc\nxyz\xff\n1\n2\nabc\n' > other
printf 'abc\xff\0abc\0xyz\xff\0' > zero
printf 'abc\nxyz\n' > plain
show() {
    echo "$*:"
    LC_ALL=C.UTF-8 grep "$@" 2>&1 | LC_ALL=C sed -n l
    echo "rc=${PIPESTATUS[0]}"
}
for options in -c -l -L -q -a -U -n -b -H -s -i -I -cv -cl -lv -Lv -m1 -m2 -A1 -B1 -C1 -A3 -nB2 -E -F -P -vP -oP \
    --binary-files=text --binary-files=without-match --binary-files=binary -aI -Ia -aU -vI -oI -cI; do
    show $options abc matching other plain
done
for options in -z -zo -zv -zc -zl -za -zU -zI; do
    show $options abc zero matching
done
