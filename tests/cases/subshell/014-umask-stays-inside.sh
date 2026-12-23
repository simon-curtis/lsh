umask 022
(umask 077; umask)
umask
umask 1 | umask
umask
echo "$(umask 2; umask)"
umask
{ umask 3; umask; } &
wait
umask
cat <(umask 4; umask)
umask
coproc { umask 5; umask; }
read -r mask <&"${COPROC[0]}"
wait
echo "$mask"
umask
echo 'umask; umask 6; umask' > script
chmod 700 script
./script
umask
set_mask() { umask 7; }
set_mask
umask
. ./script
eval 'umask 011'
umask
umask 012 > file
umask
command umask 013
umask
(umask 014; (umask 015; umask); umask)
umask
trap 'umask; umask 016; umask' EXIT
umask 017
