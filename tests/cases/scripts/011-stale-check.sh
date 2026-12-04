# rebuilding only when the source is newer
needs_build() { [[ ! -e $2 || $1 -nt $2 ]]; }
mkdir -p src out
for n in a b c; do echo $n > src/$n.txt; touch -d '2021-01-01' src/$n.txt; done
echo old > out/a.o; touch -d '2022-01-01' out/a.o
echo old > out/b.o; touch -d '2020-01-01' out/b.o
for s in src/*.txt; do
  o=out/$(basename "$s" .txt).o
  if needs_build "$s" "$o"; then cp "$s" "$o"; echo "built $o"; else echo "fresh $o"; fi
done
