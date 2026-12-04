# rotating numbered backups
rotate() {
  local f=$1 keep=$2 i
  rm -f "$f.$keep"
  for ((i=keep-1; i>=1; i--)); do
    [ -f "$f.$i" ] && mv "$f.$i" "$f.$((i+1))"
  done
  [ -f "$f" ] && cp "$f" "$f.1"
}
for n in 1 2 3 4 5; do echo "gen$n" > data; rotate data 3; done
for f in data*; do echo "$f: $(cat "$f")"; done
