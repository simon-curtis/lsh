mkdir -p t/a/b
touch t/a/b/f t/a/g
find t -depth | sort -r | head -3
find t -depth -type d
