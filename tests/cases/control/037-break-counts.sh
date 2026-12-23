# The counts that break and continue refuse, and what each error ends.
run() {
    "$BASH" -c "$1" sh 2>&1
    echo "[$?] -c: $1"
    "$BASH" -s 2>/dev/null <<< "$1"
    echo "[$?] script: $1"
}
run 'for item in 1 2; do for inner in 1 2; do break 0; echo no; done; echo no; done; echo $?'
run 'for item in 1 2; do continue -1; echo no; done; echo $?'
run 'for item in 1 2; do eval "break 0; echo no"; echo no; done; echo $?'
run 'set -e; for item in 1 2; do break 0; done; echo no'
run 'for item in 1 2; do break bad; echo no; done; echo no'
run 'f() { for item in 1 2; do continue ""; done; echo no; }; f; echo no'
run '(for item in 1 2; do break bad; done; echo no); echo $?'
run 'for item in 1 2; do break 1 2; echo no; done; echo no
echo $?'
run '(for item in 1 2; do break 1 2; done; echo no); echo $?'
run 'value=$(for item in 1 2; do break 1 2; done 2>/dev/null; echo no); echo $? $value'
run 'for item in 1 2; do break 9; done; echo $? $item'
run 'until continue; do echo no; done; echo $?'
