printf 'a\nb\n' | xargs -I{} echo pre-{}-post
printf '  a x\n\nb\n' | xargs -I % echo [%] %
printf 'a\nb\n' | xargs -i echo x{}
