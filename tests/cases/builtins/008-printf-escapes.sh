# escapes in the format and %% 
printf 'a\tb\\n\n'
printf '100%%\n'
printf '\101\x42\n'
printf 'q\"q\n'
printf -- '-dash\n'
printf '%s\n' 'a\tb'
