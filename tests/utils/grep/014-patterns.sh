printf 'one\ntwo\nthree\n' > f
printf 'one\nthree\n' > pats
grep -f pats f
grep -e one -e two f
grep "$(printf 'one\ntwo')" f
grep '' f | wc -l
grep -v -f pats f
grep -e '' -c f
