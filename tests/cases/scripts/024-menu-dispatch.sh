# a subcommand dispatcher driven by a command list
cmd_add() { echo "$@" >> db; }
cmd_list() { [ -f db ] && nl -w1 -s'. ' db || echo empty; }
cmd_rm() { sed "/^$1\$/d" db > db.new && mv db.new db; }
cmd_help() { declare -F | sed -n 's/^declare -f cmd_//p'; }
run() {
  local sub=${1:-help}
  shift $(( $# > 0 ? 1 : 0 ))
  if [[ $(type -t "cmd_$sub") != function ]]; then echo "no such command: $sub"; return 64; fi
  "cmd_$sub" "$@"
}
while read -r -a line; do run "${line[@]}" || echo "rc=$?"; done <<'EOF'
list
add milk
add eggs
add bread
rm eggs
list
nope
help
EOF
