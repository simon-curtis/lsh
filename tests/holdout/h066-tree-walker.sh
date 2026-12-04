# recursive directory walker that prints an indented tree
mkdir -p root/{src/{lib,bin},docs,empty}
touch root/src/lib/{a,b}.c root/src/bin/main.c root/docs/index.md root/README 'root/docs/user guide.md' root/.hidden

files=0 dirs=0
walk() {
    local dir=$1 indent=$2 entry
    for entry in "$dir"/*; do
        [ -e "$entry" ] || continue
        if [ -d "$entry" ]; then
            printf '%s%s/\n' "$indent" "${entry##*/}"
            ((dirs+=1))
            walk "$entry" "$indent  "
        else
            printf '%s%s\n' "$indent" "${entry##*/}"
            ((files+=1))
        fi
    done
}

walk root ''
echo "$dirs directories, $files files"
echo "--- with dotfiles"
shopt -s dotglob nullglob
files=0 dirs=0
walk root '' | grep -c .
shopt -u dotglob
echo "--- find"
find root -type d -empty | sort
find root -name '*.c' | sort | tr '\n' ' '; echo
find root -type f -name '* *'
find root -mindepth 1 -maxdepth 1 | sort
