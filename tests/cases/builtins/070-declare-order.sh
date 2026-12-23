x=1
declare x=2 y=$x; echo "$y"
declare a=(1 2) b=${a[1]}; echo "$b"
declare c=1 d=(${c-unset}); declare -p d
declare i=5 e[$((1 + 1))]=x; declare -p e
declare n=1 n+=2; echo "$n"
declare -i sum=1 sum+=2; echo "$sum"
outer=old
shadow() { local outer=new copy=$outer list=(${outer}); echo "$copy ${list[0]}"; }
shadow
again() { local x=$x; echo "$x"; local x; echo "$x"; }
again
fails() { local x=$(exit 3) y=$?; echo "$y $?"; }
fails
given="p=1 q=2"; declare $given; echo "$p"
words="s=1 2"; declare "$words" 't=$x'; echo "$s|$t"
