printf 'abc123\nxyz\n' > f
sed -E 's/([a-z]+)([0-9]+)/\2\1/' f
sed -r 's/(x|z)/[\1]/g' f
sed -E 's/[0-9]{2}/N/' f
sed -E 's/a|b/X/g' f
sed -E -n '/^[a-z]+$/p' f
