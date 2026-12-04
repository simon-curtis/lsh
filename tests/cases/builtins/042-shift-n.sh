# shift N in an option loop
set -- -a 1 -b 2 -c
while [ $# -gt 0 ]; do
  case $1 in
    -a|-b) echo "$1=$2"; shift 2 ;;
    *) echo "flag $1"; shift ;;
  esac
done
shift 1; echo $?
