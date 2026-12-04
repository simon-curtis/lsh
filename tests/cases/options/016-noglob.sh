# set -o noglob
touch n1 n2
set -o noglob
echo n*
set +o noglob
echo n*
