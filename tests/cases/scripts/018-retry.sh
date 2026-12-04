# a retry loop with attempts and backoff
flaky() {
  local n=0
  [ -f count ] && n=$(< count)
  echo $((n+1)) > count
  (( n >= $1 ))
}
retry() {
  local max=$1 i; shift
  for ((i=1; i<=max; i++)); do
    if "$@"; then echo "ok after $i"; return 0; fi
    echo "attempt $i failed"
    sleep 0.01
  done
  echo "giving up"
  return 1
}
retry 5 flaky 2
rm count
retry 2 flaky 9
