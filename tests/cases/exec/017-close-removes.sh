echo old > read
exec 3< read
exec 3<&-
rm read
[ -e read ] || echo read gone
exec 3> write
exec 3> other
rm write
[ -e write ] || echo write gone
exec 3>&-
rm other
[ -e other ] || echo other gone
