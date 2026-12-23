export LC_ALL=C.UTF-8
expr length 日本; expr index aéb bé; expr substr éàü 2 9; expr substr éàü 4 1; expr éàü : '.*'; expr éàü : 'é\(.\)'
echo 'éàé' | sed 'y/éà/ae/'
echo abc | sed 'y/abc/éàü/'
echo aba | sed 'y/aa/bc/'
echo 'été ça' | sed -E 's/(\w+) (\w+)/\U\1 \E\u\2/'
echo ÉA | sed 's/.*/\l&/;s/$/ /;s/.*/&\L&/'
printf 'éàüö\nab\n' | cut -c1,3-
printf 'éàüö\nab\n' | cut --complement -c2
printf 'éàüö\n' | cut --output-delimiter=: -c1,3
printf 'éàüö\n' | cut -b1-2
printf 'aébéc\nxyz\n' | cut -dé -f2,3
printf 'aébéc\nxyz\n' | cut -dé -sf1,3 --output-delimiter=,
seq 6 | paste -d'é,' - - -
dir=$(mktemp -d)
cd "$dir"
touch é Ü ab
find . -name '?' | sort
find . -iname 'é' -o -iname 'ü' | sort
find . -name '[[:upper:]]'
find . -iname '[[:lower:]]' | sort
mkdir ö
echo hi > ö/é.t
grep -r --include='?.t' hi .
cd /
rm -r "$dir"
printf 'été\n' | LC_ALL=C sed 's/[\x80-\xff]//g'
printf 'é\n' | LC_ALL=C grep -c '^..$'
printf 'éa\n' | LC_ALL=C cut -c2- | od -An -tx1
printf 'éa\n' | LC_ALL= LANG=C.UTF-8 wc -m
