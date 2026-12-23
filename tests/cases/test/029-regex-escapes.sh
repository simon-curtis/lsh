# only the escapes of a POSIX regex are special: any other escaped letter is that letter
matches() {
    [[ $1 =~ $2 ]]
    echo "$1 =~ $2: $? ${BASH_REMATCH[*]}"
}
matches '1d' '\d'
matches 'n' '\n'
matches 't' '\t'
matches 'Ax41' '\x41'
matches 'az' 'a\z'
matches 'two words' '\<w'
matches 'two words' 'o\>'
matches 'two words' '\`two'
matches 'two words' "s\\'"
matches 'a b' 'a\sb'
matches 'a)b' 'a)b'
matches 'b-' '[[.-.]]'
matches 'xb' '[[.a.]-c]'
matches 'xb' '[[=b=]]'
