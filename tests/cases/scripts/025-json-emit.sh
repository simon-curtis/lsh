# emitting JSON with escaping
esc() { local s=$1; s=${s//\\/\\\\}; s=${s//\"/\\\"}; s=${s//$'\n'/\\n}; s=${s//$'\t'/\\t}; printf '"%s"' "$s"; }
obj() {
  local sep= out={
  while (($# >= 2)); do
    out+="$sep$(esc "$1"):$(esc "$2")"; sep=,
    shift 2
  done
  echo "$out}"
}
obj name 'a "b"' path 'c:\d' text $'l1\nl2\tx'
obj
