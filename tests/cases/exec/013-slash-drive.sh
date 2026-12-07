# on Windows an absolute path that names no drive is at the root of the drive of the last directory that named one
if cd /c/Windows 2>/dev/null; then
  cd / && pwd
  test -d Windows && echo Windows is here
  cd /Windows && pwd
  test -d /System32 || echo no System32 at the root
  ls -d /Windows/System32
  cd /tmp && pwd
fi
echo done
