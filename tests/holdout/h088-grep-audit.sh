# audit source files with various grep flags
mkdir -p src/deep
printf 'import os\nimport sys\n# TODO: one\nprint("a.b")\n' > src/a.py
printf 'import re\n# todo: two\n# TODO: three\nvalue = axb\n' > src/b.py
printf 'nothing here\n' > src/deep/c.txt

echo "files with TODO: $(grep -rl 'TODO' src | sort | tr '\n' ' ')"
echo "files without: $(grep -riL 'todo' src | sort)"
grep -rin 'todo' src | sort
grep -rh '^import' src | sort | uniq
grep -c import src/a.py src/b.py src/deep/c.txt
echo "total: $(cat src/*.py | grep -c '^import')"
grep -F 'a.b' src/*.py
grep 'a.b' src/*.py
grep -w 'one' src/a.py
grep -v '^#' src/b.py
grep -o 'import [a-z]*' src/a.py | cut -d' ' -f2
grep -q sys src/a.py && echo "sys used"
grep -q sys src/b.py || echo "sys not in b (status $?)"
grep x no-such-file 2>/dev/null; echo "missing file status $?"
grep -s x no-such-file; echo "silent status $?"
grep -E '^(import|value) ' src/b.py
grep -x 'import os' src/a.py
grep -n -A1 'TODO: one' src/a.py
grep -m1 -r --include='*.py' import src | sort
printf 'abc123def45\n' | grep -oE '[0-9]+' | paste -sd+ -
