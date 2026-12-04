# ${x@U} ${x@u} ${x@L}
x='mIxed case'
echo "${x@U}"
echo "${x@u}"
echo "${x@L}"
a=(ab Cd)
echo "${a[@]@U}"
