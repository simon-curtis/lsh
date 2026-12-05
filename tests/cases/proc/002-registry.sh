if [ -d /proc/registry ]; then
  build=$(tr -d '\0' < '/proc/registry/HKEY_LOCAL_MACHINE/SOFTWARE/Microsoft/Windows NT/CurrentVersion/CurrentBuild')
  [[ $build =~ ^[0-9]+$ ]] && echo build
  tail -c 1 '/proc/registry/HKEY_LOCAL_MACHINE/SOFTWARE/Microsoft/Windows NT/CurrentVersion/CurrentBuild' | od -An -c | tr -d ' '
  wc -c < /proc/registry/HKEY_LOCAL_MACHINE/HARDWARE/DESCRIPTION/System/CentralProcessor/0/~MHz
  [ -f /proc/registry/HKEY_CLASSES_ROOT/.txt/@ ] && echo default
  ls /proc/registry/hkey_local_machine/hardware/description/system/centralprocessor/0 | grep -c '^ProcessorNameString$'
  ls /proc/registry | grep -c '^HKEY_LOCAL_MACHINE$'
  [ -e /proc/registry/HKEY_LOCAL_MACHINE/no-such-key ] || echo missing
else
  echo "no registry"
fi
