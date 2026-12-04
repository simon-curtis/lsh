# complete registers specifications and compgen generates completions from them
complete -o nospace -W "alpha beta" foo
complete -p foo
compgen -W "apple apricot banana" -- ap
compgen -P '<' -S '>' -W "a b"
compgen -X '!b*' -W "ab ba bb"
mkdir -p dd/sub; touch dd/f1
compgen -f dd/
compgen -d dd/
compgen -k -- whi
compopt -o nospace 2>/dev/null; echo "compopt=$?"
complete -r foo; complete -p foo 2>/dev/null; echo "removed=$?"
