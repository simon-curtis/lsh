# silent mode reports : and ? with OPTARG
set -- -x -a
while getopts ':a:' o; do
  echo "$o ${OPTARG-}"
done
OPTIND=1
set -- -z
getopts 'a' o 2>/dev/null
echo "$o [${OPTARG-unset}]"
