# tilde in default words, case patterns and tests
unset u
[ ${u:-~} = "$HOME" ] && echo default-word
echo "${u:-~}"
case $HOME/f in ~/*) echo case-match;; esac
[[ $HOME == ~ ]] && echo cond
cd ~ && [ "$PWD" -ef "$HOME" ] && echo cd-home
