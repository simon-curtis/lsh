# counting files by extension with find
mkdir -p p/src p/test p/doc
touch p/src/{a,b,c}.rs p/test/{t1,t2}.rs p/doc/x.md p/Makefile
declare -A by
find p -type f | sort > files
while IFS= read -r f; do
  base=${f##*/}
  if [[ $base == *.* ]]; then ext=${base##*.}; else ext=none; fi
  by[$ext]=$(( ${by[$ext]:-0} + 1 ))
done < files
for e in $(printf '%s\n' "${!by[@]}" | sort); do echo "$e ${by[$e]}"; done
find p -type f -name '*.rs' | wc -l | tr -d ' '
