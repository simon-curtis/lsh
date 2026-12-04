# a minimal test framework using function discovery
pass=0 fail=0
assert_eq() { if [[ $1 == "$2" ]]; then ((++pass)); else ((++fail)); echo "FAIL ${FUNCNAME[1]}: '$1' != '$2'"; fi; }
test_add() { assert_eq $((2+2)) 4; }
test_upper() { local s=abc; assert_eq "${s^^}" ABC; assert_eq "${s^}" abc; }
test_cmd() { assert_eq "$(printf 'a\n' | tr a b)" b; }
for t in $(declare -F | sed -n 's/^declare -f \(test_.*\)/\1/p'); do "$t"; done
echo "pass=$pass fail=$fail"
((fail == 0))
