# interpret a tiny assembly language with jumps and registers
cat > prog.asm <<'EOF'
# compute factorial and sum
set n 6
set acc 1
set sum 0
label loop
mul acc n
add sum n
dec n
jnz n loop
print acc
print sum
jmp end
print never
label end
halt
EOF

code=()
declare -A labels reg
while read -r op rest; do
    [[ -z $op || $op == '#'* ]] && continue
    [[ $op == label ]] && labels[$rest]=${#code[@]}
    code+=("$op $rest")
done < prog.asm

pc=0 steps=0
while (( pc < ${#code[@]} )); do
    read -r op x y <<< "${code[pc]}"
    (( pc++, steps++ ))
    case $op in
        set) reg[$x]=$y ;;
        add|mul)
            val=${reg[$y]:-$y}
            if [ $op = add ]; then reg[$x]=$(( reg[$x] + val ))
            else reg[$x]=$(( reg[$x] * val ))
            fi ;;
        dec) reg[$x]=$(( reg[$x] - 1 )) ;;
        jnz) (( reg[$x] != 0 )) && pc=${labels[$y]} ;;
        jmp) pc=${labels[$x]} ;;
        print) echo "$x = ${reg[$x]:-?}" ;;
        label) ;;
        halt) break ;;
        *) echo "bad op $op"; exit 1 ;;
    esac
    (( steps > 200 )) && { echo "runaway"; exit 2; }
done
echo "steps=$steps pc=$pc size=${#code[@]}"
