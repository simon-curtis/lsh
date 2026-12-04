# set -eo pipefail catches an earlier stage
set -eo pipefail
printf 'a\n' | grep a
printf 'a\n' | grep z | cat
echo not-reached
