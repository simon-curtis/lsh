# A regular expression in UTF-8 matches a byte that is not part of a character only where the pattern has it.
text=$'a\377b'
for LC_ALL in C.UTF-8 C; do
    echo "== $LC_ALL"
    for pattern in 'a.b' 'a.*b' '[^a]' '[^z]*' 'a[^z]b' $'a[\377]b' $'a\377b' $'(\377)b' $'\377+' '.{2}' 'a\>' '\bb' '\Bb' '\w\W' $'[a-\377]*'; do
        if [[ $text =~ $pattern ]]; then
            printf '%s' "${BASH_REMATCH[@]}" | od -An -to1
        else
            echo no
        fi
    done
done
