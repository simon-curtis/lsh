run() {
    "$BASH" -c "$1" 2>&1 | cat
    echo "status ${PIPESTATUS[0]}"
}
run '{ sleep 0.1; echo late; } & echo script; exit 3'
run '( ( sleep 0.1; echo nested ) & ); echo script'
run '{ sleep 0.1; echo outer; { sleep 0.1; echo inner; } & } & echo script'
run '{ sleep 0.1; echo disowned; } & disown; echo script'
run '{ sleep 0.1; kill $$ 2>/dev/null; echo "kill $?"; } & echo script'
run 'while kill -0 $$ 2>/dev/null; do sleep 0.02; done & echo script'
run '{ sleep 9; echo killed; } & kill $!; echo script'
run 'exec > >(cat; echo end); { sleep 0.1; echo late; } & echo script'
run 'exec 3> >({ sleep 0.1; echo inside; } &)'
run 'trap "echo exit" EXIT; { sleep 0.1; echo late; } & echo script'
run 'coproc { cat; echo ended >&2; }; echo script'
run 'sleep 9 >/dev/null 2>&1 & echo script'
