# tilde expands after = and : in assignments
p=~/bin:~/lib
[ "$p" = "$HOME/bin:$HOME/lib" ] && echo both
export q=~
[ "$q" = "$HOME" ] && echo exported
f() { local r=~/z; [ "$r" = "$HOME/z" ] && echo local; }
f
s="~"; echo $s
