# cd NAME goes to the label when no directory of that name exists in the working directory or through CDPATH, and prints it
mkdir -p proj local/t other/t
printf '%s\n' 'label t proj' 'cd t; pwd' 'cd ~' 'cd local' 'cd t; pwd' 'cd ~' 'CDPATH=$HOME/other; cd t; pwd' 'CDPATH=' 'cd ~' 'cd ~t && pwd' 'cd ~' 'unlabel t' 'cd t 2>&1 | sed "s/^[^:]*: //"' 'label gone nowhere' 'cd gone 2>&1 | sed "s/^[^:]*: //"' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
