# set -e applies inside eval and sourced files
set -e
eval 'false || echo handled'
printf 'echo in-lib\nfalse\necho no\n' > lib.sh
. ./lib.sh
echo not-reached
