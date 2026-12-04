# indexed array slicing, deletion, appending and iteration
a=(zero one two three four five)
echo "${#a[@]} ${a[0]} ${a[-1]} ${#a[3]}"
echo "${a[@]:2:3}"
echo "${a[@]: -2}"
echo "${a[@]:4}"
unset 'a[1]' 'a[3]'
echo "count=${#a[@]} keys=${!a[@]}"
a+=(six seven)
echo "keys=${!a[*]}"
a[20]=twenty
echo "last=${a[-1]} at6=${a[6]} missing=[${a[1]}]"
a=("${a[@]}")
echo "compacted keys=${!a[@]}"
b=("${a[@]/#/pre-}")
echo "${b[@]:0:3}"
echo "${a[@]%e}"
echo "${a[@]//o/0}"
sorted=($(printf '%s\n' "${a[@]}" | sort))
echo "${sorted[@]}"
reversed=()
for ((i=${#a[@]}-1; i>=0; i--)); do reversed+=("${a[i]}"); done
echo "${reversed[*]}"
contains() {
    local needle=$1 x; shift
    for x; do [[ $x == "$needle" ]] && return; done
    return 1
}
contains four "${a[@]}" && echo has-four
contains one "${a[@]}" || echo no-one
c=([3]=c [1]=a [2]=b)
echo "${c[@]} / ${!c[@]}"
c+=(d)
declare -p c
s=scalar; s+=(more)
echo "${#s[@]} ${s[1]} $s"
