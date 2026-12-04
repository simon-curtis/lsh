# set -e looks only at the last stage without pipefail
set -e
false | true
echo ok
true | false
echo not-reached
