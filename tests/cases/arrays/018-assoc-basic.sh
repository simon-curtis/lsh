# declare -A with literal keys
declare -A m
m[apple]=red
m["big banana"]=yellow
k=cherry; m[$k]=dark
echo "${m[apple]} ${m[big banana]} ${m[cherry]} ${#m[@]}"
echo "[${m[none]}]"
printf '%s\n' "${!m[@]}" | sort
