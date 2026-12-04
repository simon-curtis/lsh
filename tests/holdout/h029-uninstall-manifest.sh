# uninstall files listed in a manifest and prune empty directories
root=$PWD/root
mkdir -p "$root"/{bin,share/{app/themes,other}}
touch "$root"/bin/{app,unrelated} "$root"/share/app/themes/{dark,light}.css
touch "$root/share/app/data file" "$root/share/other/x"
cat > manifest <<'EOF'
bin/app
share/app/themes/dark.css
share/app/themes/light.css
share/app/data file
share/app/never-there
# comment line

EOF

removed=0 missing=0
while IFS= read -r entry; do
    [[ -z $entry || $entry == \#* ]] && continue
    if [ -e "$root/$entry" ]; then
        rm -- "$root/$entry"
        removed=$((removed+1))
    else
        echo "not found: $entry"
        missing=$((missing+1))
    fi
    dir=$(dirname "$entry")
    while [ "$dir" != . ]; do
        rmdir "$root/$dir" 2>/dev/null || break
        echo "pruned $dir"
        dir=$(dirname "$dir")
    done
done < manifest

echo "removed=$removed missing=$missing"
cd "$root" || exit 1
find . | sort
