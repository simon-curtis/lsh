# In UTF-8 a byte that is not part of a character matches only itself; in C it is a character.
show() { od -An -to1 | tr -s '\n' ' '; echo; }
for locale in C.UTF-8 C; do
    export LC_ALL=$locale
    echo "== $locale"
    for script in 's/a.b/X/' 's/./X/g' 's/[^a]/X/g' 's/\W/X/g' 's/\S/<&>/2' '/a.b/d' '/a[^z]b/!d' 's/\xff/X/' 's/[\xff]/X/' 's/a\xff*b/X/' 's/\(\xff\)b/b\1/' 's/\xc3/X/g' 's/[\xc3\xa9]/X/g' 's/[\x80-\xff]//g' 's/A.B/X/I' $'y/\377/x/' $'y/\303/x/' 'y/\xc3\xa9/e/' 'y/b/\xff/' 's/\bb/X/'; do
        printf '%s: ' "$script" | cat -v
        printf 'a\377b \303\251\n' | sed "$script" | show
    done
done
