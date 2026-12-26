<h1>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/lsh-wordmark-white.svg">
    <img src="assets/lsh-wordmark-black.svg" alt="lsh" width="160">
  </picture>
</h1>

lsh is a bash-compatible shell written in [Low](https://github.com/simon-curtis/lowlang). It runs natively on Linux and Windows, with nothing else installed. It runs the common tools listed below in process. A script that calls any other program, such as `base64`, `du`, `gzip` or `file`, needs that program installed.

## How lsh is fast

- **No fork.** Subshells, pipeline stages, command substitutions, process substitutions and coprocesses run on green threads in one process. Each has its own copy of the shell state and its own descriptor table. Windows has no `fork`, and emulating it costs milliseconds each time.
- **Tools in process.** These run as functions inside lsh, with no process started. A pipeline of them costs microseconds.
  - Files and directories: `basename`, `cat`, `chmod`, `cp`, `dirname`, `find`, `ln`, `ls`, `mkdir`, `mktemp`, `mv`, `readlink`, `realpath`, `rm`, `rmdir`, `touch`
  - Text: `awk` (also as `gawk`), `cmp`, `comm`, `cut`, `diff`, `expr`, `grep`, `head`, `nl`, `paste`, `rev`, `sed`, `sort`, `tac`, `tail`, `tee`, `tr`, `uniq`, `wc`
  - Hashes: `md5sum`, `sha1sum`, `sha224sum`, `sha256sum`, `sha384sum`, `sha512sum`
  - Environment and other: `date`, `env`, `pgrep`, `pkill`, `printenv`, `seq`, `sleep`, `uname`, `which`, `xargs`, `yes`
  - On Windows, also `clear`, `hostname`, `locale`, `od`, `ps`, `reset`, `stat`, `timeout` and `tput`, which Windows lacks or has as different programs. `tput` and `clear` write the sequences of `xterm-256color`, which Windows Terminal and the Windows console understand. `timeout` runs its command in a new lsh, in a job object it ends when time runs out.
- **Tools at their POSIX paths.** A script that runs `/usr/bin/sed` or `/bin/ls` on Windows gets the in-process tool, and `/bin/sh` and `/bin/bash` run lsh. On Windows the tools live in `/usr/bin` and `/bin`, which hold nothing on disk, and lsh puts `/usr/bin` at the front of `PATH`. A command is looked up through `PATH` in order, as on a POSIX system, so `type`, `command -v`, `hash` and `which` agree with what runs. `/usr/bin` also holds `echo`, `printf`, `test`, `[`, `true`, `false`, `pwd` and `kill`, which run as the builtins, so `exec echo` works, and `sh` and `bash`, which run lsh.
- **Parsed arithmetic is cached.** Each expression is parsed once and the tree is kept for later evaluations.

Any other command runs as a normal program, found through `PATH` and `PATHEXT`. An in-process tool given an option it lacks, such as `--help`, or asked for colour on a terminal, hands the command to the real program of that name. On Windows that program is an `.exe` or `.com` file on `PATH`, never one in the Windows directory, such as `sort.exe` or `find.exe`, which do something else. The tool also keeps a command there when an argument such as `/x/` could be a pattern or a path, since a Windows program gets paths in Windows form. Windows also has `expand`, `whoami`, `more`, `convert` and `tar` in its directory, so a script that runs those on Windows gets the Windows programs.

## Downloading

Each push to `main` that passes the tests on Linux and Windows is published as a [release](https://github.com/simon-curtis/lsh/releases). These links always give the newest one:

- [lsh-linux-amd64](https://github.com/simon-curtis/lsh/releases/latest/download/lsh-linux-amd64)
- [lsh-windows-amd64.exe](https://github.com/simon-curtis/lsh/releases/latest/download/lsh-windows-amd64.exe)
- [SHA256SUMS](https://github.com/simon-curtis/lsh/releases/latest/download/SHA256SUMS)

On Linux, make the file executable with `chmod +x`. Rename the file to `lsh`, or `lsh.exe` on Windows.

A release is tagged `v<major>.<minor>.<patch>`. The major and minor numbers come from `build.version` in `build.low`, and the workflow counts the patch number up. To start a new series, change `build.version` and the version in `src/lsh/main.low` and `tests/lsh/024-startup-refused.expect` together.

## Building

lsh builds with the `low` compiler, v0.3.211 or later.

```
low build src/lsh -o out/lsh
low build --target windows/amd64 src/lsh -o out/lsh.exe
```

`low install` at the repository root installs `lsh`, `lshtest` and `utilcheck`. On Windows it also places `bash.exe` beside `lsh.exe`, as a hard link to it, and `low upgrade` keeps the two the same.

## Using lsh on Windows

Start lsh as an interactive login shell so it reads `~/.bash_profile` and then `~/.lshrc`. As an interactive shell that is not a login shell, it reads `~/.lshrc`, or `~/.bashrc` where there is no `~/.lshrc`. `--norc` skips these files, and `--rcfile FILE` names another for a shell that is not a login shell. As in bash, options with two dashes come before those with one, as in `lsh --norc -i`. Windows has no `/etc` that only administrators can write, so lsh does not read `/etc/profile` or `/etc/bash.bashrc` there:

```
lsh --login -i
```

- **Windows Terminal:** add a profile whose command line is `C:\path\to\lsh.exe --login -i`.
- **VS Code:** add a `terminal.integrated.profiles.windows` entry with `"path": "C:\\path\\to\\lsh.exe"` and `"args": ["--login", "-i"]`.
- **A program that asks for the path of `bash.exe`:** give it the `bash.exe` that `low install` places, `%USERPROFILE%\.low\bin\bash.exe` unless `LOW_BIN` or `LOW_HOME` is set.

lsh spells Windows paths in shell form:

- `/c/...` is `C:\...`, for each drive letter.
- `/tmp` is `%TEMP%`, and `/dev/null` is `NUL`.
- `/dev/stdin`, `/dev/stdout`, `/dev/stderr` and `/dev/fd/N` are the command's own descriptors, in redirections, file tests and the tools lsh runs in process. `/dev/zero`, `/dev/random` and `/dev/urandom` are character devices that the tools read. `/dev` and `/dev/fd` list these.
- Any other absolute path is at the root of the current drive: the drive of the last directory `cd` reached that named one. After `cd /g/work`, `/usr/local/bin` is `G:\usr\local\bin`, and `cd /` goes to `G:\` with `PWD` set to `/`.

The target of a symbolic link or junction is shown and matched in the same form by every tool and test. A target under `%TEMP%` is under `/tmp`, and any other target that names a drive is `/c/...`, with or without a `\\?\` before the drive. A relative target has `/` between its names. `ln -s /usr/share link` on drive `G:` stores `G:\usr\share`, so `readlink link` prints `/g/usr/share`.

`HOME` comes from `USERPROFILE`, and `PATH` is `/usr/bin` followed by the Windows `PATH` in shell form. A Windows program gets `PATH` without `/usr/bin` and `/bin`, and `HOME` and `SHELL` in Windows form. Every program lsh starts, lsh included, gets `TEMP` and `TMP` in Windows form, since Windows reads them to find the temporary directory. An unset `LANG` becomes the user's Windows locale with UTF-8, such as `en_GB.UTF-8`.

A program that is not lsh gets its arguments in Windows form: `/c/x` becomes `C:/x`, a list such as `/c/a:/c/b` becomes `C:/a;C:/b`, and `//x` becomes `/x`, for switches such as `cmd //c`. `LSH_NO_PATHCONV` set to anything keeps every argument as it is. `LSH_ARG_CONV_EXCL` lists prefixes, separated by `;`, of arguments to keep, with `*` for all.

`/proc` on Windows holds `cpuinfo`, `meminfo`, `uptime`, `version`, `self/cmdline`, `self/environ` and `registry`. lsh writes each file under `%TEMP%\lsh-<pid>\proc` when it is opened, so redirects, file tests and the in-process tools read it. Programs lsh starts do not see it.

lsh keeps its own files on Windows, `/proc` and the files behind process substitution, in `%TEMP%\lsh-<pid>`. It removes the folder as it exits, and a shell that makes one first removes the folders of shells that have ended, as a killed shell's is left.

## What lsh supports

lsh aims to run what bash 5.3 runs, with the same output and error messages. Its tests are recorded from bash.

- **Language:** the whole bash grammar, including `[[ ]]`, `(( ))`, `case`, `select`, `coproc`, arrays and associative arrays, every parameter expansion, brace expansion, `extglob`, `globstar`, here-documents, process substitution, `${ command; }` and `${| command; }`, `$'...'` and named descriptors `{fd}>`.
- **Scripts on standard input:** read as it runs: a line at a time from a pipe, and from a file with the position moved to the line after the running command. Commands can read the lines after them, and a script can be piped to `lsh` while it is still being written.
- **Builtins:** every bash builtin.
- **Functions:** `declare -f` and `type` print a function's text as bash does. `export -f` passes it to child shells, lsh or bash, as `BASH_FUNC_name%%`.
- **Errors:** syntax errors and arithmetic errors use bash's words, with file and line. An arithmetic error in an expansion abandons the command line, as in bash.
- **Interactive use:**
  - Line editing with emacs keys: Ctrl+R search, the kill ring, undo, and Alt+. for the last argument.
  - Syntax colours on the line as it is typed: command names, keywords, quoted strings, options, operators and redirections, variables and comments.
  - Selection. Shift with Left, Right, Home or End selects text, and Ctrl with Left or Right moves by a word, with or without Shift. A typed character replaces the selection, and Backspace or Delete removes it. Ctrl+C copies it to the terminal's clipboard through OSC 52 and Ctrl+X cuts it; both put it in the kill buffer for Ctrl+Y. Ctrl+Backspace and Ctrl+Delete remove a word. Byte 8 counts as Ctrl+Backspace, so Ctrl+H removes a word, and so does the Backspace key of a terminal that sends `^H` for it.
  - History in `~/.bash_history`, with `HISTCONTROL`.
  - `!!` history expansion.
  - Prompt escapes in `PS1`, and `PROMPT_COMMAND`.
  - Its own prompt on a terminal. lsh starts with `PS1` set to `\u@\h \w\n> `, and while `PS1` keeps that value it draws its own prompt instead. The prompt shows `user@host`, the directory named from its git repository or `~`, and the branch. After the branch come `*` for changes, `+` for staged changes, `?` for untracked files, and `↑`/`↓` counts against the upstream. It also shows the time, the running jobs, how long a command of 2 seconds or more took, and a `>` that turns red after a failure. `git status` runs in the background, and the prompt is redrawn when it answers. Setting `PS1` gives bash's prompt. Where a startup file such as `/etc/bash.bashrc` sets `PS1`, `PS1='\u@\h \w\n> '` in `~/.lshrc` brings lsh's prompt back.
  - Suggestions while a line is typed. Up to fifty history lines that start with it are offered below it, five rows at a time, scrolling as Down and Up move through them. For `cd` and one operand, earlier `cd` lines whose operand contains it show too, rewritten relative to the current directory. Down and Up choose one, Enter runs it, Tab puts it on the line and Escape hides the list. Delete removes the history line it came from, in memory and in the history file. A typed `cd` shows the directory it goes to after the line.
  - On Windows, the console runs in UTF-8 while lsh reads commands.
  - `path [dir...]` lists `PATH` or appends existing directories to it once each.
  - `label [name [dir]]` and `unlabel name` name directories for the session: `~name` and `~name/path` expand to a label, and `cd name` changes to it when no directory has that name.
  - `handoff [command variable action...]` and `unhandoff command` let a program change the shell itself: `handoff git-wt WORKTRUNK_DIRECTIVE_CD_FILE cd` gives `git-wt` and `git wt` an empty file named by that variable, and runs `cd` with what the program writes there once it ends.
  - On Windows, `ls` with no options and at most one directory, written to a terminal, lists for a person: `.` and `..`, then directories, then files, hidden ones included, one to a line. Each line has the attributes as `d`, `a`, `r`, `h` and `s` for directory, archive, read-only, hidden and system, then the size in B, K, M, G or T, the modification time, and the name coloured by its kind and extension. With an option, more operands, a file operand, or output that is not a terminal, `ls` lists as GNU `ls` does.
  - `path`, `label`, `unlabel`, `handoff` and `unhandoff` are builtins only while the shell is interactive; a script or `-c` command sees ordinary command names.
  - Completion on Tab. One match goes on the line, and several first extend the word as far as they agree. Pressed again, Tab lists them below the line, ten at a time, with the first chosen and a count of `paths`, `commands` or `completions`. Down and Up choose one, Tab puts it on the line, Enter puts it on the line and runs it, and any other key closes the list.
  - Programmable completion: `complete`, `compgen` and `compopt`, enough for Git's completion script.
  - Job control. On Linux each pipeline at the prompt, or in a script after `set -m`, runs in its own process group with the terminal, so Ctrl+C and Ctrl+Z reach it. On Windows each program of a job runs in a job object of its own: Ctrl+Z at the console suspends the job at the prompt, and a background job ignores Ctrl+C. `jobs`, `fg`, `bg`, `kill %n`, `wait %n`, `disown` and `suspend` work as in bash, and the shell reports jobs that ended or stopped before the prompt and warns once on `exit` while jobs are stopped. On Linux, commands that lsh runs in process start their real programs at the prompt, so they can be stopped too. On Windows they stay in process for speed, so Ctrl+Z does not stop them.

## Differences from bash

- lsh refuses the startup options `-r`, `--restricted`, `-D`, `--dump-strings`, `--dump-po-strings` and `--pretty-print` with status 2, since it has no restricted shell and cannot print a script in place of running it. It accepts `--debugger` and `--noediting`, which do nothing.
- lsh keeps and reports the `set` options `emacs`, `interactive-comments`, `keyword`, `nolog`, `notify`, `privileged` and `vi`, but does not act on them.
- `set -o posix` makes `.` search only `PATH` for a name without a slash and end a script when the file is missing, keeps `set -e` on in command substitutions, expands aliases in scripts and makes `shift` report a count out of range. The other changes of bash's POSIX mode are not made.
- `kill -STOP $$` in a script also stops its background jobs that run inside the shell, so none of them can continue it.
- For a signal that dumps core, such as `ABRT`, `kill -ABRT $$` ends lsh with status 134 and not by the signal, since a core dump of a program built with Low takes many seconds.
- A script does not report a program that a signal ended, where bash prints a line such as `Terminated`.
- `rm -r` refuses the root directory under any name, with `--no-preserve-root` too.
- On Windows, file modes are what Windows reports, so `chmod` and `-x` tests do not follow POSIX permission bits. `umask` keeps and prints a mask, which starts as `0022`, and new files and the programs lsh starts do not follow it.
- On Windows, making a symbolic link needs developer mode or the right to create symbolic links. Where Windows refuses one, `ln -s`, `cp -s`, and `cp` and `mv` of a tree that holds links report an error, and a file already at that name stays.
- On Windows, a junction counts as a symbolic link: `rm` removes it and leaves the directory it leads to, and `rmdir` refuses it. So does a volume mounted in a directory, except that `ln -r`, `realpath` and `readlink -f` treat it as a directory, since its target is a device and not another path.
- Windows keeps links to directories apart from links to files. `ln -s` makes a link to a directory when its target is one, or when the target does not exist and its text ends in `/`, `.` or `..`. `cp` and `mv` keep the kind of the link they copy.
- On Windows, `ln -sr` stores an absolute path when the link and its target are on different drives, since no relative path leads from one drive to another.
- On Windows, `mv` changes the case of a name, as in `mv foo Foo`, for a file, a directory or a link, also with `-n` and `-u`, since it replaces nothing. In a directory that tells case apart, `foo` and `Foo` are two files as on Linux.
- `cp`, `mv` and `ln` carry out `-i`, `-n`, `-f`, `-b`, `--backup`, `-S` and, except for `ln`, `--update` themselves, with the prompts, answers and backup names of GNU. `cp` hands over `--parents` and `--attributes-only`, and `mv` hands over `--exchange`.
- `cp`, `mv` and `ln` keep a file in some cases where the GNU tools lose it. `cp --remove-destination` and `mv` to another file system open the source before they remove the destination. `ln -b` without `-f` does not replace a link it just made. `ln -si` does not replace a file with a link to itself. `cp -r` and `mv` refuse to put a directory into itself before they copy any of it.
- `cp` and `mv` to another file system do not copy a pipe, socket or device. They report it and leave the source. They do not keep extended attributes or access control lists.
- `rm -r link/`, where `link` is a symbolic link to a directory, reports `Not a directory` and removes nothing, where GNU `rm` empties the directory first.
- On Windows, `uname -s` reports `Windows_NT`, `-r` the Windows version such as `10.0`, `-v` the build and `-o` `MS/Windows`. `OSTYPE` is `windows` and `MACHTYPE` is `x86_64-pc-windows`.
- On Windows, `UID` and `EUID` are `-1`, text sorts by byte in every locale, and `[=e=]` in a pattern matches only `e`.
- `pgrep` and `pkill` never choose the shell they run in, so a pattern that matches the shell's own command line neither lists it nor signals it. Both carry out `-c`, `-f`, `-i`, `-n`, `-o`, `-x`, `-P`, `-p`, `-u` and `-U`. `pgrep` also carries out `-a`, `-d`, `-l` and `-v`, and `pkill` also `-signal`, `--signal` and `-e`.
- On Windows, `pgrep` and `pkill` match a program's name without `.exe`, ignoring case, and every process has the user id `-1`. `-P` and `ps` go by the parent id Windows records, and give a process the parent `-1` when that id now belongs to a process that started later. `pkill` suspends a process for `STOP` and `TSTP`, resumes it for `CONT`, and ends it for any other signal it has no trap for.
- On Windows, `kill` and `pkill` send `HUP`, `INT`, `QUIT`, `USR1`, `USR2`, `ALRM` and `TERM` to another lsh that has a trap for the signal, or for `EXIT` except with `QUIT`, and its traps run. A signal ends any other program at once. So does `kill` at the prompt for a job started there.
- On Windows, `ps` with no selecting option lists the shell and the processes it started, and theirs, where procps lists the processes of the terminal. It carries out `-A`, `-e`, `-a`, `-d`, `-N`, `-C`, `-p`, `-q`, `-s`, `-u`, `-U`, `--ppid`, `-f`, `-o`, `-h`, `-w`, `--sort` and `--no-headers`, and the BSD `a`, `x`, `u`, `p`, `q`, `U`, `o`, `k`, `h` and `w`, which may follow a `-` as in `-aux`. A user is the account name without its domain, matched ignoring case: the owner of a process Windows lets lsh open, and otherwise the account a Windows service runs as, such as `SYSTEM` or `LOCAL SERVICE`, for a process that runs services. Without administrator rights Windows names no owner for its own processes such as `csrss`, so those show `?`. As with `pgrep`, the user id `-1` matches every process. `TTY` is `?`, `UID` is `-1`, `SESS` is the Windows session, and `STAT` is `R` while a thread runs or is ready to, `T` when every thread is suspended, and `S` otherwise.
- On Windows, a pipe or socket reports as a pipe and a console or `NUL` as a character device, so `test -S` and `test -b` are never true.
- On Windows, `read -t` at the console counts the time to the first key press. From then on `read -t 0` reports input, and a read of a whole line waits for Enter however long that takes. With `-n`, `-N`, `-d` or `-e` each key counts.
- A character is what the first set of `LC_ALL`, `LC_CTYPE` and `LANG` makes it: UTF-8 when it names UTF-8, else one byte, as in bash and the GNU tools. `$'\u00e9'` always writes UTF-8, and `printf %q` and `${x@Q}` never escape accented letters.
- A regular expression that takes more than 200,000 steps, about one for each character it lists with its repeats written out, is refused with `Regular expression too big`. Groups may nest as deep as that allows, which is deeper than bash and the GNU tools take.
- `grep -P` has its own matcher for PCRE2's syntax, without script runs, `(?r)`, `(*NOTEMPTY)`, `(*LIMIT_MATCH=n)` and its relatives, and Unicode properties such as `\p{Emoji}` that are neither a category nor a script. `\p{Greek}` holds the characters whose own script is Greek, and not those that Greek shares with other scripts. A pattern that backtracks a lot may exceed the limit on a line slightly shorter or longer than GNU `grep`'s does.
- `grep` leaves out a line that is not valid UTF-8 in a UTF-8 locale and reports a binary file, as GNU `grep` does. After such a line, `-A` and `-C` of GNU `grep` may print earlier lines that no match is near, and lsh prints none. A code above U+10FFFF is not valid in lsh, where glibc accepts it.
- On Linux, text in a language locale such as `en_GB.UTF-8` sorts by glibc's rules. lsh matches GNU `sort` on ordinary names, but some strings dense with punctuation and `$` sort differently.
- On Windows, lsh watches the console for Ctrl+Z. A program that reads console input itself can take the key first, so it may not stop. `kill -STOP %n` stops it.
- On Windows, a job started in the background ignores Ctrl+C after `fg`, and `suspend` reports that it cannot suspend.
- A background job that runs inside the shell, such as a loop of builtins, has a made-up process id in `$!` and `jobs -l`. `kill` ends it at its next command, but it cannot be stopped. A `read` in it that would use the terminal waits until `fg`, where bash stops the job.
- A `CHLD` trap runs for a background job that ends but not for one that stops, where bash under `set -m` runs it for both. A trap that is one `( ... )` runs once for each child, where bash runs it again after every command that follows.
- A signal that `kill` sends to `$$` from a subshell ends the whole shell, at once while it waits and otherwise after the command it runs, so the rest of that subshell does not run, where bash's subshell process goes on.
- A signal that ends the shell also ends the shell scripts it runs inside its own process, after their `EXIT` traps, where bash's child process goes on.
- At the end of a script, lsh waits for the background jobs that run inside it, such as `{ sleep 1; echo late; } &`, and until each `>(...)` has read its input, where bash ends at once and leaves their processes behind. For such a job `$$` then names no process, so `kill $$` fails. lsh does not wait for a program that a job became, as `server &` or by `exec`, for a job that is only `sleep` or for one that waits for a key at the terminal, and an interactive shell does not wait for its jobs. While such a program runs, a `>(...)` has one second.
- `ulimit` and `times` report fixed values.
- `bind` accepts readline settings and ignores them.
- `read -e` has the keys of the prompt's editor and completes file names on Tab. `-E` does the same.
- `declare -f` cannot keep some spellings the parser does not record. Backquotes print as `$(...)`, and quoting such as `\x` against `'x'` is chosen per character.

## Tests

`lshtest` runs each `.sh` file in the test directories under a shell and compares its output and status with the `.expect` file beside it. The `.expect` files are recorded from bash. Where Windows gives a different answer, as for `uname`, a `.windows.expect` file beside it holds the Windows output, and `lshtest` uses it on Windows.

```
low build src/lshtest -o out/lshtest
out/lshtest --shell out/lsh tests/cases tests/holdout tests/lsh tests/utils
out/lshtest --shell /usr/bin/bash --record --filter NAME tests/cases
```

A test that relies on something a machine may lack declares it in the comments at the top of its script, such as `# needs: symlinks, file-modes`. `lshtest` tries each need once in a temporary directory, so what counts is what the machine and the account can do, not which system it is. It skips a test whose needs are not met, prints `SKIP` with the reason and counts it apart from the passes. `--record` refuses to record such a test, and a need `lshtest` does not know fails the test.

| Need | What the machine must do |
|---|---|
| `file-modes` | keep all the permission bits of a file |
| `symlinks` | let this account create symbolic links, as Windows does in developer mode |
| `symlink-parents` | resolve `..` after a symbolic link to the parent of the link's target |
| `case-names` | keep names that differ only by case apart |
| `special-names` | allow `*` and `\` in a file name |
| `signal-tools` | run `setsid` of util-linux and `env --ignore-signal`, which start a program with signals of its own |
| `terminal` | run `script` of util-linux, which gives a command a terminal of its own |

Declare a need only for what the test cannot check without it, and keep the rest in a test of its own that runs everywhere. Windows keeps a read-only flag, so modes `444` and `644` work there without `file-modes`.

- `tests/cases` covers the language and builtins.
- `tests/holdout` holds scripts written apart from the implementation.
- `tests/lsh` covers what only lsh does, with hand-written expectations that drive an interactive shell through standard input.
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
