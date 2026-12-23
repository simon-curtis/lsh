# the files a shell reads as it starts
mkdir other
echo 'echo wrong file' > other/custom
PATH=$PWD/other:$PATH
echo 'echo bashrc' > .bashrc
echo 'echo custom "$0"' > custom
echo 'echo profile' > .bash_profile
echo 'exit 3' > ends
echo '(exit 4)' > fails
input() { echo "== $*"; echo 'echo input' | "$BASH" "$@" 2> /dev/null; }
input -i
input --norc -i
input --rcfile custom -i | sed 's/custom .*/custom/'
input --init-file custom -i | sed 's/custom .*/custom/'
input --rcfile '' -i
input --rcfile missing -i
input --rcfile custom --norc -i
input --login --noprofile -i
input --login
echo 'echo "status $?"' | "$BASH" --rcfile fails -i 2> /dev/null
echo 'echo alive' | "$BASH" --rcfile ends -i 2> /dev/null; echo "ended $?"
export BASH_ENV=custom
"$BASH" -c 'echo command' name
"$BASH" -lc 'echo command' name
BASH_ENV=fails "$BASH" -c 'echo "status $?"'
BASH_ENV=ends "$BASH" -c 'echo alive'; echo "ended $?"
BASH_ENV=ends "$BASH" missing; echo "ended $?"
unset BASH_ENV
"$BASH" --norc -i +H -c 'shopt -o histexpand history' 2> /dev/null
"$BASH" --norc -i +o history -c 'shopt -o histexpand history' 2> /dev/null
"$BASH" --norc -i +O expand_aliases -c 'shopt expand_aliases' 2> /dev/null
"$BASH" --norc -ic 'shopt expand_aliases' 2> /dev/null
