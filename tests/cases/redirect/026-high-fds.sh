# descriptors above 2 survive into child commands
exec 7>seven
echo builtin >&7
env basename dir/external >&7
seq 2 >&7
exec 7>&-
cat seven
