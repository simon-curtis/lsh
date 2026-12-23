LC_ALL=C.UTF-8
read -n 2 a <<< éàü; echo $a
read -N 3 a <<< éàü; echo $a
read -n 5 a <<< éà; echo $a
{ read -n1 a; read -n1 b; read rest; echo "$a,$b,$rest"; } <<< 日本éà
IFS=é
x=aébécéàé
set -- $x
echo $# "$*"
printf '[%s]' $x; echo
read a b c <<< xéyézéw; echo "$a|$b|$c"
read a b <<< xéyé; echo "$a|$b"
read -a list <<< xéyéézé; echo ${#list[@]}
LC_ALL=C
unset IFS
read -n 2 a <<< éàü; echo $a
