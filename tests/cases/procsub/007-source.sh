# sourcing a process substitution
. <(echo 'v=sourced')
echo $v
source <(printf "g() { echo from-g; }\n")
g
