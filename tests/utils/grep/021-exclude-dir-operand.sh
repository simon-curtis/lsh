dir=$(mktemp -d)
cd "$dir"
mkdir -p src/deep
echo hi > src/a
echo hi > src/deep/b
for operand in src ./src src/ src/deep; do
    echo "$operand:"
    grep -r --exclude-dir=src hi $operand | sort
done
grep -r --exclude-dir='*' hi | sort
cd /
rm -r "$dir"
