# brace expansion and globbing against created files
mkdir -p g/{one,two}
touch g/{one,two}/file{1..3}.{log,txt} g/readme g/.dot
cd g || exit
echo */*.log
echo one/file?.txt
echo two/file[12].log
echo two/file[!12].log
echo */file1.*
echo *
echo .d*
echo */
echo nomatch*.zip
echo "*" '*' \*
shopt -s extglob
echo one/!(*.log)
echo one/file@(1|3).txt
echo one/file+([0-9]).log
shopt -s globstar
echo **/file3.txt
shopt -s nocaseglob
echo README*
shopt -u nocaseglob
shopt -s nullglob
files=(one/*.zip one/*.log)
echo ${#files[@]}
rm one/*.log
echo one/*
x=file{1,2}
echo "$x"
n=3
echo {1..$n}
echo {08..11} {-2..2} {z..w} a{,b}c {{1,2},x}
