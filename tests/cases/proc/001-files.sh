[ -d /proc ] && echo dir
[ -r /proc/meminfo ] && [ -f /proc/meminfo ] && echo readable
grep -c '^MemTotal:' /proc/meminfo
read -r first _ < /proc/meminfo; echo "$first"
x=$(< /proc/uptime); [[ $x =~ ^[0-9]+\.[0-9]+\ [0-9]+\.[0-9]+$ ]] && echo uptime
head -c 9 /proc/meminfo; echo
n=$(grep -c '^processor' /proc/cpuinfo); [ "$n" -ge 1 ] && echo processors
grep -m1 '^model name' /proc/cpuinfo | grep -c ': .'
awk '/^MemTotal:/ { print ($2 > 0) ? "total" : "zero", $3 }' /proc/meminfo
ls /proc | grep -c '^meminfo$'
(cd /proc && [ -f uptime ] && echo cd)
for f in /proc/cpu*; do echo "${f##*/}"; done
[ -e /proc/no-such-file ] || echo missing
cat /proc/no-such-file 2>/dev/null || echo "rc=$?"
