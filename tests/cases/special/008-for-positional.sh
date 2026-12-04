# for without in iterates over "$@"
set -- 'a b' c
for x; do echo "<$x>"; done
for y
do
  echo "[$y]"
done
set --
for z; do echo never; done
echo $?
