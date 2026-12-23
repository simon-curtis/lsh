# needs: terminal
# Ctrl+C and Ctrl+Z reach the job that a script with set -m runs, and the script gets the terminal back
press() {
    { until grep -q ready log 2> /dev/null; do sleep 0.02; done; sleep 0.3; printf "$1"; sleep 1.5; } |
        script -qec "env --default-signal=INT,TSTP $BASH -c '$2'" /dev/null | tee log | tr -d '\r' | sed 's/\^[CZ]//g; s/ready//; s/^[^ ]*sh: //'
    rm log
}
: > log
press '\003' 'set -m; echo ready; /usr/bin/sleep 5; echo no'
press '\032' 'set -m; echo ready; /usr/bin/sleep 5; echo "stopped $?"; kill %1; wait %1; read -t 0.1 word; echo "read $?"'
press 'word\n' 'set -m; echo ready; /usr/bin/true; read word; echo "got $word"'
press '\003' 'trap "" INT; echo ready; /usr/bin/sleep 1; echo "slept $?"'
