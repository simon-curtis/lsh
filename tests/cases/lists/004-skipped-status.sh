# skipped commands keep the previous status
(exit 3) && echo no || echo "st=$?"
(exit 4) && : && :
echo $?
! (exit 2) || echo no
echo $?
