printf 'a1b22c333\nnone\n' > f
grep -o '[0-9]\+' f
grep -on '[0-9]*' f
grep -ob 'b' f
echo 'aaa' | grep -o '^a'
echo 'abcabc' | grep -o 'b'
