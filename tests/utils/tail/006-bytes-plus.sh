printf 'abcdef\n' > f
tail -c 3 f
tail -c +3 f
tail -n +2 <(printf '1\n2\n3\n')
tail -n 0 f
tail -c 0 f
