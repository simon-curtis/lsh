# a recursive directory walk with globs
walk() {
  local entry indent=$2
  for entry in "$1"/*; do
    [ -e "$entry" ] || continue
    if [ -d "$entry" ]; then
      echo "$indent${entry##*/}/"
      walk "$entry" "$indent  "
    else
      echo "$indent${entry##*/}"
    fi
  done
}
mkdir -p 'r/b dir/c' r/a r/empty
touch r/a/1 'r/b dir/2 two' 'r/b dir/c/3' r/z
walk r ''
