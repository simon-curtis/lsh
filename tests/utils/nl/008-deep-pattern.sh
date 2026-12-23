# deeply nested groups choose the lines to number
printf 'a\nb\n' | nl -b "p$(printf '\\(%.0s' $(seq 5000))a$(printf '\\)%.0s' $(seq 5000))"
