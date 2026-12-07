# lsh

lsh is a bash-compatible shell written in [Low](https://github.com/simon-curtis/lowlang). It runs natively on Linux and Windows, with nothing else installed. It runs the common tools listed below in process. A script that calls any other program, such as `base64`, `du`, `gzip` or `file`, needs that program installed.

## How lsh is fast

- **No fork.** Subshells, pipeline stages, command substitutions, process substitutions and coprocesses run on green threads in one process. Each has its own copy of the shell state and its own descriptor table. Windows has no `fork`, and emulating it costs milliseconds each time.
- **Tools in process.** These run as functions inside lsh, with no process started. A pipeline of them costs microseconds.
  - Files and directories: `basename`, `cat`, `chmod`, `cp`, `dirname`, `find`, `ln`, `ls`, `mkdir`, `mktemp`, `mv`, `readlink`, `realpath`, `rm`, `rmdir`, `touch`
  - Text: `awk` (also as `gawk`), `cmp`, `comm`, `cut`, `diff`, `expr`, `grep`, `head`, `nl`, `paste`, `rev`, `sed`, `sort`, `tac`, `tail`, `tee`, `tr`, `uniq`, `wc`
  - Hashes: `md5sum`, `sha1sum`, `sha224sum`, `sha256sum`, `sha384sum`, `sha512sum`
  - Environment and other: `date`, `env`, `printenv`, `seq`, `sleep`, `uname`, `which`, `xargs`, `yes`
  - On Windows, also `clear`, `hostname`, `locale`, `od`, `reset`, `stat`, `timeout` and `tput`, which Windows lacks or has as different programs. `tput` and `clear` write the sequences of `xterm-256color`, which Windows Terminal and the Windows console understand. `timeout` runs its command in a new lsh, in a job object it ends when time runs out.
- **Tools at their POSIX paths.** A script that runs `/usr/bin/sed` or `/bin/ls` on Windows gets the in-process tool, and `/bin/sh` and `/bin/bash` run lsh. On Windows the tools live in `/usr/bin` and `/bin`, which hold nothing on disk, and lsh puts `/usr/bin` at the front of `PATH`. A command is looked up through `PATH` in order, as on a POSIX system, so `type`, `command -v`, `hash` and `which` agree with what runs. `/usr/bin` also holds `echo`, `printf`, `test`, `[`, `true`, `false`, `pwd` and `kill`, which run as the builtins, so `exec echo` works, and `sh` and `bash`, which run lsh.
- **Parsed arithmetic is cached.** Each expression is parsed once and the tree is kept for later evaluations.

Any other command runs as a normal program, found through `PATH` and `PATHEXT`. An in-process tool given an option it lacks, such as `--help`, or asked for colour on a terminal, hands the command to the real program of that name. On Windows it never hands it to a program in the Windows directory, such as `sort.exe` or `find.exe`, which do something else. Windows also has `expand`, `whoami`, `more`, `convert` and `tar` in its directory, so a script that runs those on Windows gets the Windows programs.

## Building

lsh builds with the `low` compiler, v0.3.141 or later.

```
low build src/lsh -o out/lsh
low build --target windows/amd64 src/lsh -o out/lsh.exe
```

`low install` at the repository root installs `lsh`, `lshtest` and `utilcheck`.

## Using lsh on Windows

Start lsh as a login shell so it reads `~/.bash_profile`, or as an interactive shell so it reads `~/.bashrc`. Windows has no `/etc` that only administrators can write, so lsh does not read `/etc/profile` or `/etc/bash.bashrc` there:

```
lsh --login -i
```

- **Windows Terminal:** add a profile whose command line is `C:\path\to\lsh.exe --login -i`.
- **VS Code:** add a `terminal.integrated.profiles.windows` entry with `"path": "C:\\path\\to\\lsh.exe"` and `"args": ["--login", "-i"]`.

lsh spells Windows paths in shell form:

- `/c/...` is `C:\...`, for each drive letter.
- `/tmp` is `%TEMP%`, and `/dev/null` is `NUL`.
- `/dev/stdin`, `/dev/stdout`, `/dev/stderr` and `/dev/fd/N` are the command's own descriptors, in redirections, file tests and the tools lsh runs in process. `/dev/zero`, `/dev/random` and `/dev/urandom` are character devices that the tools read. `/dev` and `/dev/fd` list these.
- Any other absolute path is at the root of the current drive: the drive of the last directory `cd` reached that named one. After `cd /g/work`, `/usr/local/bin` is `G:\usr\local\bin`, and `cd /` goes to `G:\` with `PWD` set to `/`.

`HOME` comes from `USERPROFILE`, and `PATH` is `/usr/bin` followed by the Windows `PATH` in shell form. A Windows program gets `PATH` without `/usr/bin` and `/bin`, and `HOME` and `SHELL` in Windows form. Every program lsh starts, lsh included, gets `TEMP` and `TMP` in Windows form, since Windows reads them to find the temporary directory. An unset `LANG` becomes the user's Windows locale with UTF-8, such as `en_GB.UTF-8`.

A program that is not lsh gets its arguments in Windows form: `/c/x` becomes `C:/x`, a list such as `/c/a:/c/b` becomes `C:/a;C:/b`, and `//x` becomes `/x`, for switches such as `cmd //c`. `LSH_NO_PATHCONV` set to anything keeps every argument as it is. `LSH_ARG_CONV_EXCL` lists prefixes, separated by `;`, of arguments to keep, with `*` for all.

`/proc` on Windows holds `cpuinfo`, `meminfo`, `uptime`, `version`, `self/cmdline`, `self/environ` and `registry`. lsh writes each file under `%TEMP%\lsh-<pid>\proc` when it is opened, so redirects, file tests and the in-process tools read it. Programs lsh starts do not see it.

lsh keeps its own files on Windows, `/proc` and the files behind process substitution, in `%TEMP%\lsh-<pid>`. It removes the folder as it exits, and a shell that makes one first removes the folders of shells that have ended, as a killed shell's is left.

## What lsh supports

lsh aims to run what bash 5.3 runs, with the same output and error messages. Its tests are recorded from bash.

- **Language:** the whole bash grammar, including `[[ ]]`, `(( ))`, `case`, `select`, `coproc`, arrays and associative arrays, every parameter expansion, brace expansion, `extglob`, `globstar`, here-documents, process substitution, `$'...'` and named descriptors `{fd}>`.
- **Builtins:** every bash builtin.
- **Functions:** `declare -f` and `type` print a function's text as bash does. `export -f` passes it to child shells, lsh or bash, as `BASH_FUNC_name%%`.
- **Errors:** syntax errors and arithmetic errors use bash's words, with file and line. An arithmetic error in an expansion abandons the command line, as in bash.
- **Interactive use:**
  - Line editing with emacs keys: Ctrl+R search, the kill ring, undo, and Alt+. for the last argument.
  - History in `~/.bash_history`, with `HISTCONTROL`.
  - `!!` history expansion.
  - Prompt escapes in `PS1`, and `PROMPT_COMMAND`.
  - Programmable completion: `complete`, `compgen` and `compopt`, enough for Git's completion script.
  - Job control. On Linux each pipeline at the prompt runs in its own process group with the terminal, so Ctrl+C and Ctrl+Z reach it. On Windows each program of a job runs in a job object of its own: Ctrl+Z at the console suspends the job at the prompt, and a background job ignores Ctrl+C. `jobs`, `fg`, `bg`, `kill %n`, `wait %n`, `disown` and `suspend` work as in bash, and the shell reports ended jobs before the prompt and warns once on `exit` while jobs are stopped. On Linux, commands that lsh runs in process start their real programs at the prompt, so they can be stopped too. On Windows they stay in process for speed, so Ctrl+Z does not stop them.

## Differences from bash

- On Windows, file modes are what Windows reports, so `chmod` and `-x` tests do not follow POSIX permission bits. Symbolic links need Windows developer mode.
- On Windows, `uname -s` reports `Windows_NT`, `-r` the Windows version such as `10.0`, `-v` the build and `-o` `MS/Windows`. `OSTYPE` is `windows` and `MACHTYPE` is `x86_64-pc-windows`.
- On Windows, `UID` and `EUID` are `-1`, and text sorts by byte in every locale.
- On Windows, a pipe or socket reports as a pipe and a console or `NUL` as a character device, so `test -S` and `test -b` are never true.
- On Linux, text in a language locale such as `en_GB.UTF-8` sorts by glibc's rules. lsh matches GNU `sort` on ordinary names, but some strings dense with punctuation and `$` sort differently.
- On Windows, lsh watches the console for Ctrl+Z. A program that reads console input itself can take the key first, so it may not stop. `kill -STOP %n` stops it.
- On Windows, a job started in the background ignores Ctrl+C after `fg`, and `suspend` reports that it cannot suspend.
- A background job that runs inside the shell, such as a loop of builtins, has a made-up process id in `$!` and `jobs -l`. `kill` ends it at its next command, but it cannot be stopped.
- A signal that `kill` sends to `$$` from a subshell ends the whole shell at once, so the rest of that subshell does not run, where bash's subshell process goes on.
- `ulimit` and `times` report fixed values.
- `bind` accepts readline settings and ignores them.
- `declare -f` cannot keep some spellings the parser does not record. Backquotes print as `$(...)`, and quoting such as `\x` against `'x'` is chosen per character.

## Tests

`lshtest` runs each `.sh` file in the test directories under a shell and compares its output and status with the `.expect` file beside it. The `.expect` files are recorded from bash. Where Windows gives a different answer, as for `uname`, a `.windows.expect` file beside it holds the Windows output, and `lshtest` uses it on Windows.

```
low build src/lshtest -o out/lshtest
out/lshtest --shell out/lsh tests/cases tests/holdout
TMPDIR=/some/disk/dir out/lshtest --shell out/lsh tests/utils
out/lshtest --shell /usr/bin/bash --record --filter NAME tests/cases
```

- `tests/cases` covers the language and builtins.
- `tests/holdout` holds scripts written apart from the implementation.
- `tests/utils` covers the in-process tools against GNU coreutils.

`utilcheck NAME ARGS...` runs one in-process tool as its own program.

## Benchmarks

`bench/run.sh SHELL...` runs each script in `bench/` under each shell and prints the best of `RUNS` runs. Every script prints the same output under each shell.

On Windows 11, best of 5 runs:

| Benchmark | lsh |
|---|---|
| `arith-loop`: 200,000 arithmetic iterations | 200 ms |
| `strings`: 20,000 expansions and array appends | 159 ms |
| `subshells`: 1,000 command substitutions and subshells | 77 ms |
| `pipelines`: 300 four-stage pipelines and a sort | 79 ms |
| `files`: 200 files written, found, searched and copied | 925 ms |
| `completion`: running `git --exec-path` and loading git's completion script | 145 ms |
| `-c true` (average of 20) | 56 ms |
