shopt -p extglob; echo "$?"
shopt -s extglob
shopt -p extglob nullglob; echo "$?"
shopt extglob nullglob; echo "$?"
shopt -s
shopt -sp | head -3
shopt -u | head -3
shopt -p | wc -l
shopt -qs; echo "$?"
shopt -o errexit nounset; echo "$?"
shopt -po errexit
shopt -so
shopt -uo -p | head -3
shopt -s -o nounset
shopt -qo nounset; echo "$?"
{
    shopt -su extglob; echo "$?"
    shopt missing; echo "$?"
    shopt -s missing; echo "$?"
    shopt -o missing; echo "$?"
    shopt -so missing; echo "$?"
    shopt -z; echo "$?"
} 2>&1 | sed 's/.*line [0-9]*: //'
