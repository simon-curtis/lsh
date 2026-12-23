LC_ALL=C.UTF-8
x=aéîöb
echo ${#x} ${x:1:-1} ${x: -2:1} ${x:2} "[${x:5}]" "[${x:6}]"
y=éàé
echo ${y%?} ${y##?} ${y##é} ${y#*à} ${y%à*} ${y/à/-} ${y//é} ${y/#é/<&>} ${y/%é/<&>} ${y//[é]/e} ${y//[[:alpha:]]/L}
z="été ça"
echo ${z^} ${z^^} ${z^^[é]} ${z~} ${z^^[!é]}
echo ${z@U} ${z@u}
Z="ÉTÉ ÇA"
echo ${Z,} ${Z,,} ${Z@L} ${Z~~}
declare -u up=éa
up+=ç
declare -l low=ÉA
echo $up $low
a=(éa bà)
echo ${a[@]^} ${a[@]^^} ${a[@]#?} ${a[@]/[éà]/_} ${a[0]:0:1}
w=日本語
echo ${w:1:1} ${w%語} ${w/本/-}
shopt -s extglob
e=ééàà
echo ${e##+(é)} ${e%%+(à)} ${e/+(é|à)/Z} ${e//@(é|à)/Z}
printf '%d %d\n' "'é" "'日"
LC_ALL=C
echo ${#x} ${#w} ${z^^} ${Z@L}
printf '%d\n' "'é"
