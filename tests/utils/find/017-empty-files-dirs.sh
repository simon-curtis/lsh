mkdir -p t/e t/f
touch t/f/x t/z
printf 'x' > t/nz
find t -empty -type f | sort
find t -empty -type d
find t -not -empty -type f
