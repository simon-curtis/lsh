# set -a exports later assignments
set -a
A_VAR=1
set +a
B_VAR=2
env | grep '_VAR=' | sort
