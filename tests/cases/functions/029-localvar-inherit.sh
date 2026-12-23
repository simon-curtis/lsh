# localvar_inherit, and `local -I`, start a local as a copy of the variable it hides.
value=outer
list=(a b c)
declare -A map=([key]=text)
declare -i number=5
declare -u upper=ab
declare -x exported=yes
target=aim
declare -n ref=target
check() {
    local value list map number upper exported ref none
    declare -p value list map number upper exported ref none
    value=in list[1]=z map[key]=new number+=2 upper=cd
    echo "$value ${list[*]} ${map[key]} $number $upper"
    nested
}
nested() { local value; echo "nested $value"; }
assigned() {
    local value+=new list+=(d) number=2+3 upper
    echo "$value ${list[*]} $number $upper"
    typeset -a value=(x)
    declare +i number
    declare -p value number
}
kinds() {
    local -A list
    echo $?
    local -a map
    echo $?
    local -a value
    declare -p list map value
}
global() { declare -g value; echo "$value"; }
check
shopt -s localvar_inherit
shopt localvar_inherit
check
assigned
kinds 2>/dev/null
global
value=given nested
value=given number=7 check
steps() {
    local value
    (($1 > 0)) || return
    value+=$1
    steps $(($1 - 1))
    echo "$value"
}
steps 3
(local_in_subshell() { local value; value+=1; echo "$value"; }; local_in_subshell)
shopt -u localvar_inherit
nested
flag() { local -I value list; local number; echo "$value ${list[*]} [$number]"; }
flag
typed() { declare -I number; declare -p number; }
typed
declare -p value list map number upper exported target
readonly fixed=1
frozen() { local fixed; echo "$? $fixed"; local fixed=2; echo "$? $fixed"; }
frozen 2>/dev/null
