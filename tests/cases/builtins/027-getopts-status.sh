# getopts returns 1 at the end and sets OPTIND
getopts ab o -a -b rest; echo $? $o $OPTIND
getopts ab o -a -b rest; echo $? $o $OPTIND
getopts ab o -a -b rest; echo $? $o $OPTIND
echo "$((OPTIND-1))"
