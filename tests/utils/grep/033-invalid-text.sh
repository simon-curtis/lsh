printf 'abc\n' > plain
printf 'abc\xff\n' > only
printf 'abc\nabc\xff\nabc\nxyz\n' > matching
printf 'abc\nxyz\xff\nabc\n' > other
printf 'xyz\xff\nabc\n' > before
printf 'abc\xe2\x82' > cut
printf 'h\xc3\xa9 abc \xe2\x82\xac \xf0\x9f\x98\x80\n' > valid
printf 'abc \xc0\x80\n' > overlong
printf 'abc \xed\xa0\x80\n' > surrogate
printf 'abc \xff abc\n' > between
show() {
    LC_ALL=$locale grep "$@" 2>&1 | LC_ALL=C sed -n l
    echo "rc=${PIPESTATUS[0]}"
}
for locale in C.UTF-8 C; do
    for file in plain only matching other before cut valid overlong surrogate between; do
        echo "$locale $file:"
        show abc $file
        show -v abc $file
        show -o abc $file
    done
    show abc matching plain only other
    show -h xyz matching plain only other
    show abc - plain < matching
    show --label=name abc < only
done
LC_ALL= LC_CTYPE=C LANG=C.UTF-8 grep -c abc only
LC_ALL= LC_CTYPE= LANG=C.UTF-8 grep abc only
LC_ALL= LC_CTYPE=C.UTF-8 LANG=C grep abc only
