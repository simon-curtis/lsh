# a command piped into getline, read to its end and closed
awk 'BEGIN{"echo hello; echo world" | getline; print $0, NR}'
awk 'BEGIN{while (("printf \"1\\n2\\n3\\n\"" | getline n) > 0) s += n; print s}'
awk 'BEGIN{cmd = "echo once"; cmd | getline a; r = cmd | getline b; print a, r, "[" b "]"; close(cmd); cmd | getline c; print c}'
awk 'BEGIN{"echo a b c" | getline; print NF, $2}'
awk 'BEGIN{print close("never-opened")}'
awk 'BEGIN{c = "exit 3"; c | getline; print close(c)}'
