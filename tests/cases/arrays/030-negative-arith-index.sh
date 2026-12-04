# a negative subscript counts from the end inside arithmetic too
a=(4 3 2)
echo $(( a[-1] )) $(( ${#a[@]} && a[-1] < 3 ))
(( a[-2] = 7 )); echo "${a[@]}"
f() { local -n t=$1; echo $(( t[-1] * 10 )); }
f a
