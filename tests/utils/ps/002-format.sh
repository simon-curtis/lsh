case $OSTYPE in
windows) name=ping ;;
*) name=sleep ;;
esac
alive() {
    pgrep -c -P $$ -x "$name"
}
start() {
    before=$(alive)
    case $name in
    ping) /c/windows/system32/ping.exe -n "$1" 127.0.0.1 >/dev/null & ;;
    *) /usr/bin/sleep "$1" & ;;
    esac
    until [ "$(alive)" -gt "$before" ]; do sleep 0.01; done
}
start 300
pid=$(pgrep -P $$ -x "$name")
ps -p $pid | head -1 | tr -s " "
ps -f -p $pid | head -1 | tr -s " "
ps u -p $pid | head -1 | tr -s " "
ps $pid | head -1 | tr -s " "
ps -p $pid -o comm,args,user,tty,time,etime,stime | head -1
ps -p $pid -o pid,ppid,comm | head -1 | tr -s " "
ps -p $pid -o pid,stat=STATE,nlwp,rss,vsz,%cpu,%mem,c,etimes,cputimes,start,lstart,sess,tname,uid | head -1 | tr -s " "
ps -p $pid -o pid=X,comm=Y | head -1 | tr -s " "
ps -p $pid -o 'pid ppid' | head -1 | tr -s " "
ps -p $pid -o pid:3,comm:2,ppid | head -1
ps -p $pid -o pid= -o comm=CMD | head -1 | tr -s " "
ps -p $pid -o pid --no-headers | grep -c "^ *$pid\$"
ps -p $pid -o pid= | grep -c "^ *$pid\$"
ps -p $pid -o comm:2=,pid= | grep -c "^[a-zA-Z][a-zA-Z] *$pid\$"
ps -p $pid -o time= | grep -c '^00:00:00$'
ps -p $pid -o bsdtime= | grep -c '^  0:00$'
ps -p $pid -o etime= | grep -c '^ *[0-9][0-9]:[0-9][0-9]$'
ps -p $pid -o stime= | grep -c '^[0-9][0-9]:[0-9][0-9]$'
ps -p $pid -o lstart= | grep -c '^[A-Z][a-z][a-z] [A-Z][a-z][a-z] [ 0-9][0-9] [0-9][0-9]:[0-9][0-9]:[0-9][0-9] [0-9]\{4\}$'
ps -p $pid -o stat= | grep -c '^[RST]'
ps -p $pid -o tty= | grep -c '^?'
[ "$(ps -p $pid -o user=)" = "$(ps -p $$ -o user=)" ]
echo "same user as the shell: $?"
pkill -P $$ -x "$name"
wait
