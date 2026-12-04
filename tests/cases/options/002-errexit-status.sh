# set -e exits with the failing command's status
set -e
echo a
( exit 5 )
echo b
