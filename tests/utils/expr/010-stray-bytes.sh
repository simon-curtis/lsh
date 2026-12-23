# In UTF-8 a byte that is not part of a character matches only itself.
for locale in C.UTF-8 C; do
    export LC_ALL=$locale
    for pattern in a.b '.*' '[^z]*' 'a\Wb' $'a\377' 'a\>'; do
        expr $'a\377b' : "$pattern"
    done
done
