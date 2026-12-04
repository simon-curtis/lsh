# set -- $(...) splits output into parameters
set -- $(printf 'v 1 2 3\n')
echo "name=$1 major=$2 minor=$3 patch=$4"
ver=10.20.30; IFS=.; set -- $ver; unset IFS
echo $(($1+$2+$3))
