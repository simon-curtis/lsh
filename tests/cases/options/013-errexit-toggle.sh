# set +e turns it off again
set -e
set +e
false
echo "st=$?"
set -o errexit
false
echo no
