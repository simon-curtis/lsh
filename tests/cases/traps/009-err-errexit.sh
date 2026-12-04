# ERR runs before set -e exits, then EXIT
set -e
trap 'echo ERR' ERR
trap 'echo EXIT $?' EXIT
echo start
false
echo not-reached
