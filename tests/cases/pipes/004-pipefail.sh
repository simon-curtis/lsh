# pipefail gives the last nonzero status
set -o pipefail
false | true; echo $?
(exit 2) | (exit 5) | true; echo $?
true | true; echo $?
set +o pipefail
false | true; echo $?
