# the main "$@" script layout with guards
set -e
readonly NAME=tool
usage() {
  cat <<-EOF
	Usage: $NAME [command]
	  greet NAME
	  sum N...
	EOF
}
greet() { printf 'hello %s\n' "${1:-world}"; }
sum() { local t=0 n; for n; do t=$((t+n)); done; echo $t; }
main() {
  case ${1-} in
    greet|sum) "$@" ;;
    ''|-h|--help) usage ;;
    *) echo "$NAME: unknown $1"; usage; return 64 ;;
  esac
}
main
main greet
main greet 'big world'
main sum 1 2 3
main frob
echo not-reached
