# =~ and BASH_REMATCH
v='release-1.22.333'
if [[ $v =~ ([0-9]+)\.([0-9]+)\.([0-9]+) ]]; then
  echo "${BASH_REMATCH[0]}"
  echo "${BASH_REMATCH[1]}/${BASH_REMATCH[2]}/${BASH_REMATCH[3]}"
  echo ${#BASH_REMATCH[@]}
fi
[[ $v =~ ^[0-9] ]]; echo $?
echo "[${BASH_REMATCH[*]}]"
