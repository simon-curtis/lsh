# a tiny test framework that runs test_ functions and summarises
passed=0 failed=0
declare -a failures=()

assert_eq() {
    if [[ "$1" != "$2" ]]; then
        printf '    expected %q got %q\n' "$1" "$2"
        return 1
    fi
}

test_addition()   { assert_eq 4 $((2+2)); }
test_concat()     { local a=foo; a+=bar; assert_eq foobar "$a"; }
test_wrong()      { assert_eq "a b" "a  b"; }
test_status()     { false | true; assert_eq 0 $?; }
test_pipestatus() { false | true | false; assert_eq "1 0 1" "${PIPESTATUS[*]}"; }
test_exit()       { exit 3; }
test_array()      { local x=(1 2 3); assert_eq 3 "${#x[@]}" && assert_eq 9 "${x[2]}"; }

for t in $(declare -F | cut -d' ' -f3 | grep '^test_' | sort); do
    if (set -e; "$t"); then
        echo "PASS ${t#test_}"
        ((passed+=1))
    else
        echo "FAIL ${t#test_} ($?)"
        failures+=("${t#test_}")
        failed=$((failed+1))
    fi
done

echo "passed=$passed failed=$failed"
(IFS=,; echo "failures: ${failures[*]}")
exit $failed
