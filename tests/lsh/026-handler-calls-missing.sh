# a missing command inside command_not_found_handle is reported and does not call the handler again
command_not_found_handle() {
    echo "handling $1"
    inner-missing "$1"
    echo "inner status $?"
    (inner-missing) | cat
    return 3
}
outer-missing 2>&1 | sed 's/.*line [0-9]*: //'
echo "${PIPESTATUS[0]}"
