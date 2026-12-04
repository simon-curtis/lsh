# string helper functions
trim() { local s=$1; s=${s#"${s%%[![:space:]]*}"}; printf '%s' "${s%"${s##*[![:space:]]}"}"; }
starts_with() { [[ $1 == "$2"* ]]; }
ends_with() { [[ $1 == *"$2" ]]; }
repeat() { local out= i; for ((i=0; i<$2; i++)); do out+=$1; done; echo "$out"; }
reverse() { local s=$1 r= i; for ((i=${#s}-1; i>=0; i--)); do r+=${s:i:1}; done; echo "$r"; }
pad() { printf '%*s|\n' "$2" "$1"; }
echo "[$(trim $'  \t x y \n ')]"
starts_with 'refs/heads/main' refs/ && echo starts
ends_with 'a*b' '*b' && echo ends
ends_with abc '?' || echo not-glob
repeat '-=' 4
reverse 'hello world'
pad hi 6
