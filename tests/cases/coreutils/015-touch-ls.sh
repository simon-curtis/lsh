# touch and ls -1 -a -R
mkdir d
touch d/b d/a d/.h
ls d
ls -1 d
ls -a d
ls -R .
ls missing 2>/dev/null; echo $?
