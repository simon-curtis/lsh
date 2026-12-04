# quoted empty strings are kept, unquoted empty expansions vanish
e=
count() { echo "$#"; }
count $e
count "$e"
count '' "" $e""
count $e$e
count "$@"
count x"$@"
