# `local` starts a variable with the value that the call, or a call around it, was given for it.
show() { local value; echo "[${value-unset}]"; }
value=2 show
echo "${value-unset}"
value=1
value=2 show
show
echo "$value"
declared() { declare value; typeset other; echo "[$value][$other]"; }
value=2 other=3 declared
nested() { show; value=3 show; echo "$value"; }
value=2 nested
changed() { value=5; show; }
value=2 changed
hidden() { local value=3; show; }
value=2 hidden
deeper() {
    (($1 > 0)) || return
    local value
    echo "$1 [${value-unset}]"
    value=$1
    deeper $(($1 - 1))
    echo "$1 $value"
}
value=given deeper 3
attributes() {
    local -i value; declare -p value; value=3+4; echo "$value"
    local +x value; declare -p value
}
value=2 attributes
append() { local value+=5; echo "$value"; }
value=2 append
array() { local -a value; declare -p value; local -A other; declare -p other; }
value=2 other=3 array
readonly_local() { local -r value; echo "$value"; }
value=2 readonly_local
echo "$value"
subshells() { (local value; echo "$value"); echo $(local value; echo "$value"); }
value=2 subshells
splitting() { local IFS; words="a,b c"; printf '<%s>' $words; echo; }
IFS=, splitting
value=2 eval 'local_test() { local value; echo "$value"; }; local_test'
prefixed() { value=4 local value; declare -p value; }
prefixed
within() { value=4 eval 'local value; echo $value; value=5; echo $value'; echo "$value"; }
within
