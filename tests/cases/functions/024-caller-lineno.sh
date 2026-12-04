# caller, BASH_LINENO and FUNCNAME describe the call stack
inner() {
    caller 0 | cut -d' ' -f1,2
    echo "${BASH_LINENO[*]}|${FUNCNAME[*]}"
}
outer() {
    inner
}
outer
