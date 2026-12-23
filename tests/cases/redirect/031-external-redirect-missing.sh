# a missing command gives 127 and a directory 126
no_such_command_zz 2>/dev/null; echo $?
mkdir d
./d 2>/dev/null; echo $?
./missing 2>/dev/null
