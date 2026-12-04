# a CI build matrix with nested loops and a summary
results=()
failed=0
build() { [[ $1 != windows || $2 != arm64 ]]; }
for os in linux windows; do
  for arch in amd64 arm64; do
    if build $os $arch; then r=pass; else r=FAIL; ((failed++)); fi
    results+=("$os/$arch=$r")
  done
done
printf '%s\n' "${results[@]}"
echo "$failed of ${#results[@]} failed"
((failed == 0)) || exit 1
