printf '1\nabc\n3\n4\n5\nabc\nabc\n8\n' > f
printf 'abc\n2\n' > g
for options in -A0 -B0 -C0 '-A1 -C2' '-C2 -A1' '-C2 -B0' '-m1 -A1' '-v -A1' '-o -B1' '-l -L' '-L -l'; do
    echo "[$options]:"
    grep -n $options abc f g
    echo "rc=$?"
done
