# path adds nothing and returns 1 when a directory is missing or is a file
mkdir -p one
: > plain
printf '%s\n' 'path one nothere 2>&1; echo "status=$?"' 'path plain 2>&1; echo "status=$?"' 'path | grep -c "one$"' | "$BASH" -i 2>/dev/null
