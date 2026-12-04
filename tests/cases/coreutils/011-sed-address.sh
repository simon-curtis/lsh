# sed -n with line and regex addresses, d and p, repeated -e
printf 'one\ntwo\nthree\nfour\n' > f
sed -n '2p' f; echo --
sed -n '$p' f; echo --
sed -n '/^t/p' f; echo --
sed '1d' f; echo --
sed '/o/d' f; echo --
sed -n -e '2p' -e '3p' f; echo --
sed '$s/four/4/' f
