# array slices and subscripts at the largest number neither overflow nor lose elements
top=9223372036854775807
list=(1 2 3)
echo "${list[@]:1:top}" "[${list[@]:top}]"
list[top]=z
echo "${#list[@]} ${!list[@]} ${list[-1]} ${list[@]: -1}"
list[-1]=y; echo "${list[top]}"
echo $((list[-1] = 6)) "${list[top]}"
unset 'list[-1]'; echo "${!list[@]}"
keyed=([top]=q [2]=r); echo "${!keyed[@]} ${keyed[-1]}"
