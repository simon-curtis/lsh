# expand a build matrix with brace expansion and exclusions
oses=(linux windows darwin)
arches=(amd64 arm64)
exclude=" windows/arm64 darwin/amd64 "

jobs=()
for os in "${oses[@]}"; do
    for arch in "${arches[@]}"; do
        key=$os/$arch
        if [[ $exclude == *" $key "* ]]; then
            echo "skip $key"
            continue
        fi
        ext=
        [ "$os" = windows ] && ext=.exe
        jobs+=("$key:app-$os-$arch$ext")
    done
done

mkdir -p dist
for job in "${jobs[@]}"; do
    platform=${job%%:*}
    artifact=${job#*:}
    echo "platform=$platform artifact=$artifact" > "dist/$artifact"
done
ls dist
echo "count: ${#jobs[@]}"
echo "exe: $(ls dist/*.exe)"
touch dist/app-{x,y}-{1..3}
echo dist/app-x-*
echo {a,b{1,2},c}.{o,h} pre{}post {5..1..2} {a..e..2} {01..04}
for f in dist/app-nomatch-*; do
    echo "unmatched stays literal: $f"
done
shopt -s nullglob
none=(dist/*.nomatch)
echo "nullglob count: ${#none[@]}"
rm -r dist && echo removed
