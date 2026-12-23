# A byte that is not part of a character matches only the same byte in a pattern, and never inside a character.
show() { od -An -to1 | tr -s '\n' ' '; echo; }
for locale in C.UTF-8 C; do
    export LC_ALL=$locale
    for pattern in a.b '[^a]' 'a[^z]b' $'\377' $'a\377b' $'\303' $'[a\377]+'; do
        printf 'a\377b \303\251 \303\n' | PATTERN=$pattern awk '{ print match($0, ENVIRON["PATTERN"]), RLENGTH, gsub(ENVIRON["PATTERN"], "<&>"), $0 }' 2>/dev/null | show
    done
done
