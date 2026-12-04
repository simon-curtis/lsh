# comparing two command outputs
diff -q <(echo same) <(echo same) && echo equal
comm -12 <(printf 'b\na\n' | sort) <(printf 'a\nc\n')
diff -q <(echo a) <(echo b) >/dev/null || echo differ
sort <(printf "2\n1\n")
