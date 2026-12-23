printf 'a\na\nb\nc\nc\nc\nd' > f; printf 'a\nb' > g; printf 'x\nx' > h; : > e
for f in f g h e; do for o in -D -u -d -c -cd -cu -du -Du -dD --all-repeated=separate --all-repeated=prepend --group --group=prepend --group=append --group=both -cD -w0 ; do echo "== $o $f"; uniq $o $f; done; done
printf 'a\nb' | sed 2q; echo; printf 'a\nb' | sed -n 2q; echo; printf 'a\nb' | sed N; echo; printf 'a' | sed N;echo; printf 'a\nb' | sed -n '2{p;q}'; echo; printf 'a\nb'|sed n; echo;  printf 'a'|sed n; echo; printf 'a'|sed 'q;'; echo;printf a|sed '$!N;q'
