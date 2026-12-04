# select files with find tests and act on them
mkdir -p proj/{src,build,node_modules/pkg,.cache}
touch proj/src/{app,util}.js proj/src/app.test.js proj/build/app.js \
      proj/node_modules/pkg/index.js proj/.cache/tmp.js proj/notes.TXT
printf 'content\n' > proj/src/data.json
: > proj/src/empty.json

echo "# all js outside node_modules"
find proj -name node_modules -prune -o -name '*.js' -print | sort
echo "# tests or json"
find proj \( -name '*.test.js' -o -name '*.json' \) -type f | sort
echo "# non-empty"
find proj -type f -size +0 | sort
echo "# case-insensitive"
find proj -iname '*.txt'
echo "# not under build or hidden"
find proj -type f ! -path '*/build/*' ! -path '*/.*' ! -path '*node_modules*' | sort
echo "# exec"
find proj/src -name '*.json' -exec basename {} .json \; | sort
find proj/src -name 'a*' -exec basename -a {} + | sort
echo "# delete"
find proj -name '*.test.js' -delete
find proj/build -type f -exec rm {} \; && rmdir proj/build && echo build removed
find proj -type d | sort
find proj -name nothing; echo "status=$?"
find missing-dir 2>/dev/null; echo "status=$?"
