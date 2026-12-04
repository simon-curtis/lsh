# substring extraction, replacement and length operations
s='the cat sat on the mat'
echo "${#s}"
echo "[${s:4:3}] [${s:19}] [${s: -3}] [${s: -7:3}] [${s:4:-4}]"
echo "${s/at/AT}"
echo "${s//at/AT}"
echo "${s/#the/THE}"
echo "${s/%mat/rug}"
echo "${s//t?e/X}"
echo "${s// /_}"
echo "${s// }"
echo "${s//[aeiou]/}"
p='a.b*c'
echo "${p//./\/} ${p//\*/x} ${p//'*'/y}"
r='&'
echo "${s/cat/<&>}"
echo "${s/cat/"$r"}"
i=4 len=3
echo "${s:i:len} ${s:i+4:len*1} ${s:$i}"
count_of() {
    local hay=$1 needle=$2 stripped
    stripped=${hay//"$needle"/}
    echo $(( (${#hay} - ${#stripped}) / ${#needle} ))
}
echo "at=$(count_of "$s" at) the=$(count_of "$s" the) q=$(count_of "$s" q)"
index_of() {
    local pre=${1%%"$2"*}
    [[ $pre == "$1" ]] && { echo -1; return; }
    echo ${#pre}
}
echo "$(index_of "$s" sat) $(index_of "$s" dog) $(index_of "$s" the)"
reverse() {
    local s=$1 out= i
    for ((i=${#s}; i>0; i--)); do out+=${s:i-1:1}; done
    echo "$out"
}
reverse "$s"
