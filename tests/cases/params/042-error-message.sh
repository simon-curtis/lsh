# ${name?} and ${name:?} name the parameter as it is written and tell unset from null.
check() {
    (text=$1; set --; eval "$text") 2>&1 | sed 's/^.*line [0-9]*: //'
    echo "[${PIPESTATUS[0]}] $1"
}
unset nope
empty=
declare -a list=(one "")
declare -A map=([key]=)
ref=nope
check 'echo "${nope?}"'
check 'echo "${nope:?}"'
check 'echo "${empty?}"'
check 'echo "${empty:?}"'
check 'echo "${nope?""}"'
check 'echo "${nope:?$empty}"'
check 'echo "${nope?no $((1 + 1))}"'
check 'echo "${1?}"'
check 'echo "${1:?}"'
check 'echo "${@?}"'
check 'echo "${*:?}"'
check 'set -- ""; echo "${1?}"; echo "${1:?}"'
check 'echo "${list[7]?}"'
check 'echo "${list[1]?}"; echo "${list[1]:?}"'
check 'echo "${none[@]?}"'
check 'echo "${map[other]?}"'
check 'echo "${map[key]:?bad}"'
check 'echo "${!ref?}"'
check 'f() { local inner; echo "${inner?}"; echo no; }; f; echo no'
check '[[ -n ${nope?} ]]; echo no'
check '(( ${nope?} )); echo no'
check '! echo ${nope?}; echo no'
