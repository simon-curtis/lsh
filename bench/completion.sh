# loading git's completion script, from the git that PATH finds
core=$(git --exec-path)
root=${core%/libexec/git-core}
root=${root%/lib/git-core}
. "$root/share/git/completion/git-completion.bash"
complete -p git
