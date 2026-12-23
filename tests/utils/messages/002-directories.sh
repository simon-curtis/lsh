mkdir dir 'a b'
echo 1 > file
for tool in cat head 'head -c1' 'head -n-1' tail sort 'sort -c' tac nl md5sum 'cut -c1' paste uniq 'comm file' od 'cmp file' 'diff -' 'sed p' 'grep a'; do
    $tool dir < /dev/null 2>&1
    $tool 'a b' < /dev/null 2>&1
done
for tool in cat head tail sort tac nl md5sum 'cut -c1' paste uniq od 'sed p' 'grep a' 'tr a b' tee rev; do
    $tool < dir 2>&1
done
