# -p prints nothing when input is not a terminal, EOF gives status 1
read -r -p 'name? ' n <<< bob
echo "$n"
printf 'partial' | { read -r v; echo "$? $v"; }
read -r v < /dev/null; echo "$? [$v]"
