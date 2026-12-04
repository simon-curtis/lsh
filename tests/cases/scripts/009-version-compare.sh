# comparing dotted version numbers
vercmp() {
  local IFS=. i
  local -a a=($1) b=($2)
  for ((i=0; i<${#a[@]} || i<${#b[@]}; i++)); do
    local x=${a[i]:-0} y=${b[i]:-0}
    ((10#$x > 10#$y)) && { echo '>'; return; }
    ((10#$x < 10#$y)) && { echo '<'; return; }
  done
  echo '='
}
for p in '1.2 1.10' '2.0 2' '1.0.09 1.0.8' '3 2.9.9'; do
  set -- $p
  echo "$1 $(vercmp $1 $2) $2"
done
