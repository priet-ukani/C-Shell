# C Shell

A Unix-style command-line shell written in C, implementing process execution, job control, pipelines, I/O redirection, history, and a set of custom built-ins.

<p align="center">
  <img src="https://img.shields.io/badge/Language-C-00599C?logo=c&logoColor=white" alt="C"/>
  <img src="https://img.shields.io/badge/Platform-POSIX-informational" alt="POSIX"/>
  <img src="https://img.shields.io/badge/Build-Make-427819" alt="Make"/>
  <img src="https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white" alt="CI"/>
</p>

## Features

- **Command execution:** launch external programs through execvp in foreground or background.
- **Command chaining:** execute multiple commands separated by semicolons and background operators.
- **Pipelines:** connect commands with one or more pipe operators.
- **I/O redirection:** support input, output, and append redirection.
- **Job control:** inspect jobs, move them between foreground/background, and handle child-process state changes.
- **Navigation:** warp/cd-style shortcuts, home expansion, and previous-directory navigation.
- **File utilities:** peek for directory listing and seek for recursive file/directory search.
- **Process inspection:** proclore reports process details.
- **History:** pastevents stores and replays recent commands.
- **Terminal utilities:** neonate, ping, and iMan-style command lookup.

## Repository layout

~~~text
.
├── src/
│   ├── main.c                 # Shell lifecycle and prompt loop
│   ├── execute.c              # Command parsing, process launch and dispatch
│   ├── pipe.c                 # Pipeline execution helpers
│   ├── redirect.c             # I/O redirection
│   ├── fg_bg.c                # Foreground/background job control
│   ├── activities.c           # Active process listing
│   ├── warp.c                 # Directory navigation
│   ├── peek.c                 # Directory listing
│   ├── seek.c                 # Recursive search
│   ├── pastevents.c           # Command history
│   ├── proclore.c             # Process information
│   ├── neonate.c              # Periodic process monitor
│   ├── ping.c                 # Signal utility
│   ├── iman.c                 # Online manual lookup
│   └── *.h                    # Module interfaces and shared declarations
├── .github/workflows/ci.yml
├── makefile
└── start.sh
~~~

## Requirements

- Linux or another POSIX-like environment.
- GCC or Clang.
- GNU Make.
- Standard POSIX process, signal, pipe, and terminal APIs.

## Build and run

~~~bash
git clone https://github.com/priet-ukani/C-Shell.git
cd C-Shell
make
./src/priet_shell
~~~

Or use the convenience script:

~~~bash
chmod +x start.sh
./start.sh
~~~

Clean generated executables:

~~~bash
make clean
~~~

## Example commands

~~~bash
warp ~
peek -la
seek . README.md
proclore
activities
sleep 10 &
echo hello | wc -c
cat < input.txt
echo hello > output.txt
echo again >> output.txt
pastevents
~~~

The exact syntax for custom built-ins is shown by the original help/comments in their respective source modules and in the command reference further below in this README's history.

## Engineering notes

This project is a learning shell, not a fully POSIX-compatible shell. Its parser intentionally supports a limited command grammar and does not provide full shell quoting, escaping, variable expansion, globbing, subshells, or complete terminal job-control semantics. Treat command parsing and memory ownership as active improvement areas.

Current implementation assumptions include a fixed maximum command-buffer size and a local history file. Signal behavior while neonate is running and commands containing complex quoting or shell metacharacters are known areas for further testing.

## Quality checks

GitHub Actions compiles all source modules on each push and pull request. The workflow currently provides a build smoke test; runtime behavior should additionally be checked interactively on a POSIX terminal.

~~~bash
make clean
make check
~~~

## Roadmap

- [ ] Replace fixed-size parsing buffers with dynamically sized token structures.
- [ ] Implement quote-aware and escape-aware parsing.
- [ ] Fix argument ownership and free parser allocations on every path.
- [ ] Add process-group-based foreground/background job control.
- [ ] Handle EINTR and partial I/O consistently.
- [ ] Add integration tests for pipelines, redirection, signals, and child reaping.
- [ ] Add a built-in help command and consistent error codes.

## License

MIT. See [LICENSE](LICENSE).
