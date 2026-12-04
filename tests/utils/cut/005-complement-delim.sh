printf 'a:b:c:d\n' > f
cut -d: -f2 --complement f
cut -d: -f1,3 --output-delimiter=- f
cut -c2- --complement f
cut -b1-3,5 f
printf 'no delim\n' | cut -d: -f2
printf 'no delim\n' | cut -d: -s -f2
