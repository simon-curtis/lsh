# ~name and ~name/rest expand to the label where tilde expansion applies
mkdir -p proj/sub
printf '%s\n' 'label p proj' 'echo ~p ~p/sub' "echo '~p' \"~p\" x~p ~p~p ~pp" 'v=~p/sub:~p; echo $v' 'export w=a:~p; echo $w' 'echo ~p/sub/' '(echo ~p)' 'echo $(echo ~p)' 'echo ~nolabel' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
