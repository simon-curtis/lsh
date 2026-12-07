# an interactive shell has the builtins, and a script or -c command it runs does not; the children get PATH=/usr/bin so Windows' label.exe stays out of reach
printf '%s\n' 'type -t path label unlabel handoff unhandoff' 'command -v path label unlabel handoff unhandoff' 'builtin label q /z; label' 'enable -a | grep -c "^enable \(path\|label\|unlabel\|handoff\|unhandoff\)$"' 'help -d path label | wc -l | tr -d " "' 'help handoff | head -n 1' | "$BASH" -i 2>/dev/null
printf 'type -t path label unlabel handoff unhandoff | wc -l | tr -d " "\ntype path >/dev/null 2>&1; echo "status=$?"\n' > s.sh
printf '%s\n' 'PATH=/usr/bin "$BASH" ./s.sh' 'PATH=/usr/bin "$BASH" -c "label x /y 2>/dev/null; echo status=\$?"' | "$BASH" -i 2>/dev/null
