printf 'ABC\nabc\nAbC\n' > f
grep -i 'b' f
grep -i '[a]bc' f
grep -iE 'A(B|X)C' f
grep -io 'b' f
grep -y abc f
