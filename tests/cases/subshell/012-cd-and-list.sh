# the (cd dir && cmd) build-script idiom
mkdir -p proj/src
touch proj/src/m.c
(cd proj/src && ls) 
(cd nowhere 2>/dev/null && echo no) || echo "failed $?"
ls
