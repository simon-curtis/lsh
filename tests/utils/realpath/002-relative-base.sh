mkdir -p a/b/c x
realpath --relative-to=x a/b/c
realpath --relative-to=a/b/c a
realpath --relative-base=a a/b/c a x | sed "s|$PWD|PWD|"
realpath -z a x | tr '\0' '\n' | sed "s|$PWD|PWD|"
realpath -q missing/x
echo "rc=$?"
