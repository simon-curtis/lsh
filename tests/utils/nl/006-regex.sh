printf 'apple\nberry\navocado\ncherry\n' > f
nl -bp'^a' f
nl -bp'rr' f
nl -b pe$ f
nl -bx f 2>&1
echo "rc=$?"
