# add a license header to source files that lack one
mkdir -p src/sub
printf '#!/bin/sh\necho run\n' > src/run.sh
printf '# Copyright Example\necho done\n' > src/done.sh
printf 'print(1)\n' > src/sub/tool.py
printf '' > src/sub/blank.py
header='# Copyright Example'

add_header() {
    local file=$1 first=
    read -r first < "$file"
    if grep -qF "$header" "$file"; then
        echo "skip  $file"
        return
    fi
    if [[ $first == '#!'* ]]; then
        { echo "$first"; echo "$header"; tail -n +2 "$file"; } > tmp
    else
        { echo "$header"; cat "$file"; } > tmp
    fi
    mv tmp "$file"
    echo "fixed $file"
}

find src -type f \( -name '*.sh' -o -name '*.py' \) | sort | while read -r f; do
    add_header "$f"
done

for f in src/*.sh src/sub/*; do
    echo "== $f"
    cat "$f"
done
grep -l 'Copyright' -r src | sort | wc -l | tr -d ' '
