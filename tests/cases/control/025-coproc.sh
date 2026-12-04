# coproc runs a command with pipes to its input and output, named or as COPROC
coproc C { while read -r l; do echo "got $l"; done; }
echo hello >&"${C[1]}"
read -r r <&"${C[0]}"; echo "$r"
exec {C[1]}>&-
wait "$C_PID"; echo "waited $?"
coproc tr a-z A-Z <<< "upper me"
read -r u <&"${COPROC[0]}"; echo "$u"
wait
coproc NAMED (echo named)
read -r n <&"${NAMED[0]}"; echo "$n"
