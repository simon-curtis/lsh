# a getopts tool with usage and validation
usage() { echo "usage: count [-n N] [-u] file..." >&2; return 2; }
count() {
  local OPTIND=1 OPTARG o n=10 upper=
  while getopts 'n:uh' o; do
    case $o in
      n) [[ $OPTARG =~ ^[0-9]+$ ]] || { echo "bad -n"; return 2; }; n=$OPTARG ;;
      u) upper=1 ;;
      h|?) usage; return ;;
    esac
  done
  shift $((OPTIND - 1))
  [ $# -gt 0 ] || { usage; return; }
  head -n "$n" -- "$@" | if [[ $upper ]]; then tr a-z A-Z; else cat; fi
}
printf 'a\nb\nc\n' > f
count -n 2 -u f
count f
count -n x f
count -h 2>/dev/null; echo $?
count 2>/dev/null; echo $?
