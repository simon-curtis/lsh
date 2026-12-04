# ! negates a pipeline
! true | false; echo $?
! false | true; echo $?
! ! false; echo $?
if ! printf 'x\n' | grep -q y; then echo absent; fi
! true
