# a random order keeps equal keys together
printf 'a\nb\na\nb\na\n' | sort -R | uniq | wc -l
printf 'a\nb\na\nb\na\n' | sort -Ru | wc -l
printf 'a\nB\nA\nb\n' | sort -fR | tr A-Z a-z | uniq | wc -l
printf 'a 5\nb 2\na 3\nb 4\na 1\n' | sort -k1,1R -k2n | grep a
seq 20 | sort --sort=random | sort -n | tr '\n' ' '
echo
for _ in 1 2 3 4 5; do seq 20 | sort -R | tr '\n' ' '; echo; done | sort -u | wc -l
printf 'b\na\n' | sort -nR 2>&1
printf 'b\na\n' | sort -k1MR 2>&1
echo "rc=$?"
