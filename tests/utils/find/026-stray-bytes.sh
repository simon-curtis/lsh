# needs: special-names
# A name that is not valid UTF-8 is matched by byte.
export LC_ALL=C.UTF-8
dir=$(mktemp -d)
cd "$dir"
touch $'a\377b' $'\303\251\377' $'\377'
for pattern in '?' '??' '???' '[!a]*' 'a?b' $'*\377*' $'\303*' '[[:alpha:]]*' 'é?'; do
    find . -name "$pattern" | sort | od -An -to1
    printf '%s\n' $pattern | sort | od -An -to1
    grep -rlc --include="$pattern" x . ; echo $?
done
cd /
rm -r "$dir"
