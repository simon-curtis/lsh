printf 'abcdef\nxy\n' > f
cut -c2-4 f
cut -b1,3,5 f
cut -c4- f
cut -c-2 f
cut -c1-2,5- --output-delimiter=: f
cut --complement -c2-3 f
