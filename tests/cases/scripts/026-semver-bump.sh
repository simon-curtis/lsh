# bumping a version stored in a file
echo 'version = "1.4.9"' > pkg.toml
bump() {
  local v major minor patch
  v=$(sed -n 's/^version = "\(.*\)"$/\1/p' pkg.toml)
  IFS=. read -r major minor patch <<< "$v"
  case $1 in
    major) major=$((major+1)) minor=0 patch=0 ;;
    minor) minor=$((minor+1)) patch=0 ;;
    patch) ((patch++)) ;;
    *) echo "bad part $1"; return 1 ;;
  esac
  sed "s/^version = .*/version = \"$major.$minor.$patch\"/" pkg.toml > pkg.new
  mv pkg.new pkg.toml
  echo "v$major.$minor.$patch"
}
bump patch; bump minor; bump patch; bump major
bump huge
cat pkg.toml
