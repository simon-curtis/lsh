# A value given to one command hides the variable outside until the command ends or unsets it.
exec 2>/dev/null
value=1
f() { unset value; echo "${value-unset}"; unset value; echo "${value-unset}"; }
value=2 f
echo "${value-unset}"
value=1
g() { unset value; value=9; }
value=2 g
echo "$value"
value=1
h() { inner; echo "$value"; }
inner() { unset value; echo "$value"; }
value=2 h
k() { local value; unset value; echo "${value-unset}"; }
value=2 k
echo "$value"
value=2 eval 'unset value; echo $value; value=3'
echo "$value"
caller() { local value=5; value=2 callee; echo "$value"; }
callee() { unset value; echo "$value"; value=7; }
caller
echo "$value"
value=2 eval 'value=4 eval "echo \$value; value=5"; echo $value'
echo "$value"
global() { declare -g value=8; echo "$value"; }
value=2 global
echo "$value"
keep() { export value; readonly value; }
value=2 keep
echo "$value"
declare -p value
value=2 export value
declare -p value
unset value
value=ab
show() { echo "$value"; }
value+=c show
value=1 value+=2 show
declare -i number=4
count() { declare -p number; }
number+=3 count
number=2+3 count
declare -p number
list=(a b)
lists() { declare -p list; }
list=c lists
list+=c lists
lists
declare -n ref=target
target=t
refs() { echo "$ref $target"; }
ref=2 refs
echo "$ref $target"
readonly fixed=1
fixed=2 other=3 eval 'echo $fixed $other'
echo $?
fixed=2 env | grep -c '^fixed='
list[1]=2 lists
export value=1
value=2 env -u value printenv value
echo $?
names() { echo ${!given*}; set | grep '^given'; }
given_one=1 given_two=2 names
returned() { trap 'echo "$value"' RETURN; }
value=3 returned
