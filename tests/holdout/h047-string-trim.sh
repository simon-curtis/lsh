# trimming helpers built from parameter expansion
ltrim() { local s=$1; s=${s#"${s%%[![:space:]]*}"}; printf '%s' "$s"; }
rtrim() { local s=$1; s=${s%"${s##*[![:space:]]}"}; printf '%s' "$s"; }
trim()  { rtrim "$(ltrim "$1")"; }

inputs=('  both  ' $'\t tab and newline \n' 'none' '    ' '' '  inner   spaces  kept ' ' * ? [a] ')
for s in "${inputs[@]}"; do
    printf 'L<%s> R<%s> T<%s>\n' "$(ltrim "$s")" "$(rtrim "$s")" "$(trim "$s")"
done

s='///a/b///'
while [[ $s == /* ]]; do s=${s#/}; done
while [[ $s == */ ]]; do s=${s%/}; done
echo "$s"

s='xxhelloxx'
echo "${s#x} ${s##x} ${s##*(x)} ${s%x} ${s#*l} ${s##*l} ${s%l*} ${s%%l*}"
shopt -s extglob
echo "${s##*(x)} ${s%%+(x)}"
n=000123
echo "$((10#$n)) ${n##+(0)}"
q='"quoted"'
q=${q#\"}; echo "${q%\"}"
pre='[x]' v='[x]rest'
echo "${v#$pre}|${v#"$pre"}"
