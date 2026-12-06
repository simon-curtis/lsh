if command -v cmd.exe >/dev/null 2>&1; then
  cmd //c echo hi | tr -d '\r'
  cmd //c echo /c/Windows | tr -d '\r'
  cmd //c echo x=/c/Windows | tr -d '\r'
  cmd //c echo /c/Windows:/c/Users | tr -d '\r'
  MSYS2_ARG_CONV_EXCL='/c/W' cmd //c echo /c/Windows | tr -d '\r'
  cmd //c echo -n | tr -d '\r'
  cmd //c echo -I/c/inc //server/share /a:/b | tr -d '\r'
else
  echo "no cmd"
fi
