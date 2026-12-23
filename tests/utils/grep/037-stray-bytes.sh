# In UTF-8 a byte that is not part of a character matches only itself; in C it is a character.
printf 'a\377b\n' > one
printf 'x\303y a\200\200b \303\251\377\303\251 z_\377_z\n' > many
show() { od -An -to1 | tr -s '\n' ' '; echo; }
for locale in C.UTF-8 C; do
    export LC_ALL=$locale
    echo "== $locale"
    for pattern in a.b 'a.*b' '^.*$' '[^a]' '[^z]*' 'a\Wb' 'a\Sb' 'a[^[:space:]]b' $'a\377b' $'a[\377]b' $'[^\377]' $'\377*' '\(.\)\1' $'\\(\200\\)\\1' 'a\>' '\<b' '\Bb' '.\{2\}' 'a.\?b' $'[\200-\377]' $'\303' $'\251'; do
        printf '%s: ' "$pattern" | cat -v
        for option in -a -v -c -x; do
            grep -a $option -e "$pattern" one many > found
            printf '%s ' $?
        done
        grep -aoh -e "$pattern" one many | show
        grep -aioh -e "$pattern" one | show
    done
    grep a.b one; echo $?
    grep a one; echo $?
    grep -Fao $'\377' many | show
    grep -Pao 'a..' many | show
done
