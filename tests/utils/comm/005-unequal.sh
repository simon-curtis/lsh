printf 'apple\nbanana\ncherry\n' > a
printf 'Apple\nbanana\ndate\nfig\n' > b
comm a b
comm -2 a b
comm -13 a b
comm --output-delimiter='|' -3 a b
