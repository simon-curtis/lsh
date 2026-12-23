s() { return "$1"; }
f() { trap "echo t; return 3" USR1; s 5; kill -USR1 $$; echo no; }; f; echo $?
f() { trap "echo t; return" USR1; s 5; kill -USR1 $$; echo no; }; f; echo $?
f() { trap "echo t; s 4; return" USR1; kill -USR1 $$; echo no; }; f; echo $?
trap "echo t" USR1
kill -USR1 $$ && echo yes || echo no
kill -USR1 $$ && s 3 || echo no $?
{ kill -USR1 $$; echo in; } | cat
if kill -USR1 $$; then echo then; fi
while kill -USR1 $$; do echo body; break; done
! kill -USR1 $$; echo $?
for i in 1 2; do trap "echo t; break" USR1; kill -USR1 $$; echo no; done; echo $?
for i in 1 2; do trap "echo t; continue" USR1; kill -USR1 $$; echo no; done; echo $?
f() { trap "echo e; return 7" ERR; s 5; echo no; }; f; echo $?
f() { trap "echo e; return" ERR; s 5; echo no; }; f; echo $?
g() { s 6; return; }; h() { trap 'g; echo "in $?"' USR1; s 5; kill -USR1 $$; }; h; echo $?
f() { trap "s 4; return" USR1; s 5; kill -USR1 $$; echo no; }; f; echo $?
f() { trap "eval 's 4; return'" USR1; s 5; kill -USR1 $$; echo no; }; f; echo $?
f() { trap "s 4; return" ERR; s 5; echo no; }; f; echo $?
trap - RETURN; f() { trap 'g; echo $?; return' ERR; s 5; echo no; }; f; echo $?
