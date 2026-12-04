# shift drops leading positional parameters
set -- 1 2 3 4 5
shift; echo "$@"
shift 2; echo "$@" $#
shift 0; echo $#
shift 5; echo status=$? "$@"
shift 2; echo status=$? $#
shift; echo status=$?
