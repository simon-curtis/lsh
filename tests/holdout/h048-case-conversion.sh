# case conversion operators and naming style converters
name='hello_world_example'
echo "${name^} ${name^^} ${name^^[aeiou]}"
UP='MIXED Case TEXT'
echo "${UP,} | ${UP,,} | ${UP,,[AEIOU]}"

to_camel() {
    local IFS='_- ' word out= first=1
    for word in $1; do
        word=${word,,}
        if ((first)); then out=$word first=0
        else out+=${word^}
        fi
    done
    echo "$out"
}
to_snake() {
    local s=$1 i c out=
    for ((i=0; i<${#s}; i++)); do
        c=${s:i:1}
        if [[ $c == [[:upper:]] ]]; then
            ((i > 0)) && out+=_
            out+=${c,}
        else
            out+=$c
        fi
    done
    echo "$out"
}

for n in "$name" 'build-the THING' single; do
    c=$(to_camel "$n")
    echo "$n -> $c -> $(to_snake "$c") -> ${c^}"
done
words=(alpha bravo charlie)
echo "${words[@]^}"
echo "${words[*]^^}"
declare -u shout=quiet
declare -l hush=LOUD
shout+=ly
echo "$shout $hush ${shout@L} ${hush@U} ${hush@u}"
echo "$name" | tr '_a-z' ' A-Z'
