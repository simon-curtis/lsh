# subshell traps run before the parent trap
trap 'echo parent' EXIT
(
  trap 'echo child' EXIT
  ( trap 'echo grandchild' EXIT; echo deepest )
  echo middle
)
echo top
