# an integer variable evaluates what is assigned to it
declare -i n
n=3+4; echo $n
n+=5; echo $n
n='n*2'; echo $n
n=word; echo $n
s=1; s+=2; echo $s
