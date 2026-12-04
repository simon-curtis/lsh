# a getopts loop with flags, arguments and operands
parse() {
  local OPTIND=1 opt verbose=0 out=
  while getopts 'vo:' opt; do
    case $opt in
      v) verbose=$((verbose+1)) ;;
      o) out=$OPTARG ;;
      *) echo bad; return 2 ;;
    esac
  done
  shift $((OPTIND-1))
  echo "v=$verbose out=$out rest=$*"
}
parse -v -o file a b
parse -vvofile -- -x
parse plain -v
parse
