list=(5 6)
list+=([0]+=x [1]=y); declare -p list
list=([0]=q [0]+=z [3]+=w); declare -p list
declare -i sums=([0]=1 [0]+=2 [2]+=3+4)
sums[0]+=5; sums[-1]+=1; sums[4]+=2; sums+=(4 5+5); declare -p sums
declare -Ai counts
counts[k]=1+1; counts[k]+=3; declare -p counts
counts=([k]+=4); declare -p counts
counts+=([k]+=1); declare -p counts
declare -A words=([a]=1)
words=([a]+=2 [a]+=3); declare -p words
words+=([a]+=4); declare -p words
declare -Ai pairs=(k 2*3); declare -p pairs
declare -u upper=(ab); upper[0]+=cd; declare -p upper
shown() { local list=([1]=a [1]+="b c"); echo "${list[1]}"; }
declare -f shown; shown
