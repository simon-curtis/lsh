# a tool that lacks an option hands the command, with its input unread, to a real program, and never to lsh by another name or a script or program that may call the tool again
if [[ $OSTYPE == windows && $1 != local ]]; then
    cp "$BASH" lsh.exe
    exec ./lsh.exe "$0" local
fi
folder=$PWD
mkdir real linked
if [[ $OSTYPE == windows ]]; then
    cp /c/Windows/System32/cmd.exe real/sort.exe
    cp /c/Windows/System32/cmd.exe real/grep.exe
    ln lsh.exe linked/sort.exe
    printf '#!/bin/sh\nsort "$@"\n' > linked/grep
    system=/c/Windows/System32:/c/WINDOWS/SysWOW64
else
    printf '#!/bin/sh\nread -r word\n[ "$word" = exit ] || echo unrecognized option\n' > real/sort
    cp real/sort real/grep
    chmod +x real/*
    system=/nonexistent
fi
attempt() {
    case $(echo exit | "$@" 2>&1) in
    *'unrecognized option'*) echo "$1: kept" ;;
    *) echo "$1: handed over" ;;
    esac
}
PATH=/usr/bin:$folder/real
[[ $OSTYPE == windows ]] || PATH=$folder/real
attempt sort --bogus
attempt grep --bogus
attempt command sort --bogus
PATH=$system:$folder/linked
[[ $OSTYPE == windows ]] && PATH=/usr/bin:$PATH
attempt sort --bogus
attempt grep --bogus
