# nocaseglob and nocasematch
touch Make.TXT other.txt
shopt -s nocaseglob
echo *.txt
shopt -u nocaseglob
echo *.txt
shopt -s nocasematch
case ABC in abc) echo case-insensitive;; esac
[[ Foo == f* ]] && echo bracket-too
