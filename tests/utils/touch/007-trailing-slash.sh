echo kept > file
mkdir dir
attempt() {
    "$@" > /dev/null 2>&1 < file && echo "$1 made it" || echo "$1 refused"
    [ -e new ] && echo "$1 left a file" && rm -r new
}
into() { echo text > "$1"; }
add() { echo text >> "$1"; }
attempt touch new/
attempt touch file/
attempt into new/
attempt into file/
attempt add new/
attempt add file/
attempt tee new/
attempt tee -a file/
attempt cp file new/
attempt cp -T file new/
attempt ln file new/
attempt mv file new/
attempt mv file file/
attempt sort -o new/ file
attempt sort -o file/ file
attempt uniq file new/
attempt sed 'w new/' file
attempt sed -i 's/kept/lost/' file/
attempt awk '{ print > "new/" }' file
attempt awk '{ print >> "file/" }' file
attempt cat file/
attempt touch dir/
attempt cp file dir/
rm file/ 2> /dev/null || echo rm refused
cat file dir/file
echo *
