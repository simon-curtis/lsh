compgen -V found -W 'apple apricot banana' -- ap
echo "rc=$? ${#found[@]} ${found[*]}"
compgen -V found -W 'apple' -- z
echo "rc=$? ${#found[@]}"
