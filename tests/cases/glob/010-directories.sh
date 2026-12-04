# patterns with slashes and the trailing slash
mkdir -p src/a src/b doc
touch src/a/1.c src/b/2.c src/top.c doc/r.md file
echo */
echo src/*/*.c
echo s*/t*
echo */*.md
echo */nothing
