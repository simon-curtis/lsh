# declare -p shows the attributes in bash's order, and a name reference as itself.
declare -ixu both=5
declare -p both
echo "${both@a}"
declare -rxl fixed=AB
declare -p fixed
declare -n ref=target
declare -p ref
target=1
declare -p ref target
declare -n
declare -n empty
declare -p empty
plain=5
declare -A plain
declare -p plain
list=(1)
declare -A list 2>&1 | sed 's/.*line [0-9]*: //'
declare -p list
typeset -p missing 2>&1 | sed 's/.*line [0-9]*: //'
declare fixed=2 2>&1 | sed 's/.*line [0-9]*: //'
