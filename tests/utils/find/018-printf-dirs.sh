mkdir -p t/a
touch t/a/f
find t -printf '%d %p\n' | sort
find t/ -printf '%P\n' | sort
find t -mindepth 1 -printf '%H|%P\n' | sort
