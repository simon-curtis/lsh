# a while/case argument parser with long options
parse() {
  local verbose=0 out=a.out jobs=1
  local -a inputs=()
  while (($#)); do
    case $1 in
      -v|--verbose) ((verbose++)) ;;
      -o|--output) out=${2:?}; shift ;;
      --output=*) out=${1#*=} ;;
      -j*) jobs=${1#-j}; [[ -n $jobs ]] || { jobs=$2; shift; } ;;
      --) shift; inputs+=("$@"); break ;;
      -*) echo "unknown option $1"; return 2 ;;
      *) inputs+=("$1") ;;
    esac
    shift
  done
  echo "verbose=$verbose out=$out jobs=$jobs"
  printf 'input <%s>\n' "${inputs[@]}"
}
parse -v --verbose -o x 'a b' -j4 -- -notopt
parse --output=y -j 8 f
parse --bogus
