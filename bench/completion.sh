# loading git's completion script, which every Git Bash login does
for f in /mingw64/share/git/completion/git-completion.bash /usr/share/git/completion/git-completion.bash; do
  if [[ -f $f ]]; then
    . "$f"
    break
  fi
done
complete -p git
