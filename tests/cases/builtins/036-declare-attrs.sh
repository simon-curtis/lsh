# declare -i -l -u
declare -i n=2*3; echo $n
declare -l low=MiXeD; echo $low; low=AGAIN; echo $low
declare -u up=MiXeD; echo $up; up+=more; echo $up
declare +u up; up=raw; echo $up
