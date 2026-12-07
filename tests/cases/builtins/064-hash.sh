mkdir bin
for p in one two; do
    printf '#!/bin/sh\nexit 0\n' > bin/$p
    chmod +x bin/$p
done
PATH=$PWD/bin
here() {
    "$@" > .out
    local rc=$? shown
    shown=$(< .out)
    [[ -n $shown ]] && echo "${shown//$PWD/.}"
    return $rc
}
here hash; echo rc=$?
here hash one two; echo rc=$?
here hash
one; one; two
here hash
here hash -t one; here hash -t one two; here hash -t nosuch; echo rc=$?
here hash -l
here hash -p "$PWD/bin/one" tt; here hash -t tt; tt; echo tt=$?
here hash -d one; here hash -d one; echo rc=$?
here hash -r; here hash; echo rc=$?
here hash nosuch; echo rc=$?
here hash -p "$PWD/bin/one"; echo rc=$?
PATH=$PWD/bin
here hash one
PATH=$PATH
here hash; echo rc=$?
here hash one
PATH=/nowhere true
here hash; echo rc=$?
