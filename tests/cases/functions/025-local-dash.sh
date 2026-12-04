# local - restores the set options when the function returns
strict() { local -; set -e -o pipefail; echo "in: $-"; }
set +e
strict
echo "out: $-"
set -o | grep -E '^(errexit|pipefail)'
