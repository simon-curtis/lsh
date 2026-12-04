# $# follows set --
echo $#
set -- x 'y z' ''
echo $#
set --
echo $#
set -- -n -e
echo $# "$1" "$2"
