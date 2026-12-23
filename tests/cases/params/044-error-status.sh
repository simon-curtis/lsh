# An error of ${name?} or of set -u ends a shell started with -c with status 127, and any other with 1.
command_string() {
    "$BASH" -c "$1" sh 2>&1
    echo "[$?] $1"
}
script() {
    "$BASH" -s 2>/dev/null <<< "$1"
    echo "[$?] script: $1"
}
command_string 'echo "${nope?}"; echo no'
command_string 'echo "${nope:?bad}"; echo no'
command_string 'f() { echo "${nope?}"; }; f; echo no'
command_string 'eval "echo \${nope?}"; echo no'
command_string 'set -u; echo $nope; echo no'
command_string 'set -u; echo $((nope + 1)); echo no'
command_string 'set -u; ((nope)); echo no'
command_string 'set -u; [[ $nope ]]; echo no'
command_string 'set -e; echo ${nope?}; echo no'
command_string '(echo ${nope?}; echo no); echo $?'
command_string 'value=$(echo ${nope?}); echo $?'
command_string 'echo ${nope?} | cat; echo ${PIPESTATUS[@]}'
command_string '{ echo ${nope?}; } | cat; echo ${PIPESTATUS[@]}'
command_string 'echo ${nope?} & wait $!; echo $?'
command_string '(echo ${nope?}) & wait $!; echo $?'
command_string 'trap "echo trap \$?" EXIT; echo ${nope?}'
command_string 'trap "echo \${nope?}; echo no" EXIT; exit 3'
command_string 'echo > ${nope?}; echo no'
command_string 'cat > ${nope?}; echo $?'
script 'echo "${nope?}"; echo no'
script 'f() { echo "${nope?}"; }; f; echo no'
script '[[ ${nope?} ]]; echo no'
script 'cat > ${nope?}; echo $?'
