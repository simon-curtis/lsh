# the common strict-mode header on a working script
set -euo pipefail
IFS=$'\n\t'
files='a b
c'
for f in $files; do echo "<$f>"; done
n=$(printf '%s\n' $files | wc -l | tr -d ' ')
echo "${1:-no-arg} $n"
