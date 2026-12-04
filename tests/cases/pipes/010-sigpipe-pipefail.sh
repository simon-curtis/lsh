# under pipefail a writer killed by SIGPIPE reports 141
set -o pipefail
seq 1 100000 | head -n 1
echo $?
seq 3 | head -n 5; echo $?
