# rev, tac and nl
printf 'abc\ndef\n' | rev
printf '1\n2\n3\n' | tac
printf 'x\n\ny\n' | nl
printf 'x\ny\n' | nl -ba -w2 -s': '
