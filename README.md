# System Programming

A C project for system programming exercises and examples, organized by
chapter/topic. Lecture code that carries over between lectures is merged
into a single chapter folder.

## Project layout

```text
.
├── Makefile
├── src/
│   ├── main.c
│   ├── ch01_intro/          # Ch 1: Introduction & UNIX basics
│   ├── ch02_file_io/        # Ch 2: File I/O
│   ├── ch03_files_dirs/     # Ch 3: Files and directories
│   ├── ch04_system_data/    # Ch 4: File systems and system data
│   ├── ch05_process/        # Ch 5: Processes
│   ├── ch06_signals/        # Ch 6: Signals
│   ├── ch08_ipc/            # Ch 8: Interprocess communication
│   └── ch09_security/       # Ch 9: Encryption and defensive coding
├── tests/                   # GoogleTest tests
└── build/                   # Generated build files (not tracked)
```

There is no `ch07` folder: the development-tools lecture had no code.
`src/ch02_file_io/` also contains the `tcp.1`/`tcpm.1` man pages from the
lecture material.

## Build

Requirements: GNU Make, a C (`C17`) compiler, OpenSSL development
libraries (for `ch09-rand`), and GoogleTest with `pkg-config` for running
tests.

```sh
make            # Build the main program and all chapter examples
make test       # Build and run the GoogleTest suite
make ch01-hw    # Build one chapter 1 example
make ch02-fds   # Build one chapter 2 example
make ch05-argv  # Build one chapter 5 example
make clean      # Remove generated build files
```

A few examples are excluded from the default build (intentionally
erroneous code, or BSD/UFS-specific APIs that do not compile on Linux);
each chapter section below notes them. They can still be attempted on
demand with `make <target>`.

## Chapter 1 examples

Build a target with `make <target>`, then run its binary from
`build/bin/ch1_intro/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch01-hw` | `./build/bin/ch1_intro/hw` |
| `ch01-pid` | `./build/bin/ch1_intro/pid` |
| `ch01-simple-cat` | `./build/bin/ch1_intro/simple-cat < src/ch01_intro/hw.c` |
| `ch01-simple-cat2` | `./build/bin/ch1_intro/simple-cat2 < src/ch01_intro/hw.c` |
| `ch01-simple-ls` | `./build/bin/ch1_intro/simple-ls .` |
| `ch01-simple-ls-stat` | `./build/bin/ch1_intro/simple-ls-stat src/ch01_intro` |
| `ch01-simple-shell` | `printf 'date\n' \| ./build/bin/ch1_intro/simple-shell` (enters `date` at the prompt) |
| `ch01-simple-shell2` | `printf 'date\n' \| ./build/bin/ch1_intro/simple-shell2` (enters `date` at the prompt) |
| `ch01-welcome-fixed` | `./build/bin/ch1_intro/welcome-fixed` |

> `ch01-welcome` is excluded from the default build. Build it on demand with
> `make ch01-welcome`. Its source is intentionally erroneous, so compilation
> will fail by design.

## Chapter 2 examples — File I/O

Build a target with `make <target>`, then run its binary from
`build/bin/ch02_file_io/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch02-argv` | `./build/bin/ch02_file_io/argv a b c` |
| `ch02-close-stderr` | `./build/bin/ch02_file_io/close-stderr` |
| `ch02-fds` | `./build/bin/ch02_file_io/fds` |
| `ch02-hole` | `./build/bin/ch02_file_io/hole` |
| `ch02-lseek` | `./build/bin/ch02_file_io/lseek` |
| `ch02-lseek-to-end` | `./build/bin/ch02_file_io/lseek-to-end` |
| `ch02-openat` | `./build/bin/ch02_file_io/openat` |
| `ch02-openex` | `./build/bin/ch02_file_io/openex` |
| `ch02-openmax` | `./build/bin/ch02_file_io/openmax` |
| `ch02-redir` | `./build/bin/ch02_file_io/redir` |
| `ch02-rwex` | `./build/bin/ch02_file_io/rwex` |
| `ch02-sync-cat` | `./build/bin/ch02_file_io/sync-cat < src/ch02_file_io/fds.c` |

## Chapter 3 examples — Files and directories

Build a target with `make <target>`, then run its binary from
`build/bin/ch03_files_dirs/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch03-access` | `./build/bin/ch03_files_dirs/access src/ch03_files_dirs/access.c` |
| `ch03-cd` | `./build/bin/ch03_files_dirs/cd` |
| `ch03-chmod` | `./build/bin/ch03_files_dirs/chmod` |
| `ch03-chown` | `./build/bin/ch03_files_dirs/chown` |
| `ch03-lns` | `./build/bin/ch03_files_dirs/lns` |
| `ch03-myuids` | `./build/bin/ch03_files_dirs/myuids` |
| `ch03-rename` | `./build/bin/ch03_files_dirs/rename` |
| `ch03-setuid` | `./build/bin/ch03_files_dirs/setuid` |
| `ch03-simple-ls-stat` | `./build/bin/ch03_files_dirs/simple-ls-stat src/ch03_files_dirs` |
| `ch03-size` | `./build/bin/ch03_files_dirs/size` |
| `ch03-still-simple-ls` | `./build/bin/ch03_files_dirs/still-simple-ls .` |
| `ch03-umask` | `./build/bin/ch03_files_dirs/umask` |
| `ch03-wait-unlink` | `./build/bin/ch03_files_dirs/wait-unlink` |

> `ch03-direntsize` is excluded from the default build: it includes the
> UFS header `<ufs/ufs/dir.h>`, which is not available on Linux.

## Chapter 4 examples — File systems and system data

Build a target with `make <target>`, then run its binary from
`build/bin/ch04_system_data/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch04-sizeof` | `./build/bin/ch04_system_data/sizeof` |
| `ch04-time` | `./build/bin/ch04_system_data/time` |

> `ch04-getpw` and `ch04-groups` are excluded from the default build:
> they use the BSD `getprogname()`/`setprogname()` functions, which glibc
> does not provide.

## Chapter 5 examples

Build a target with `make <target>`, then run its binary from
`build/bin/ch05_process/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch05-hw` | `./build/bin/ch05_process/hw` |
| `ch05-argv` | `./build/bin/ch05_process/argv *.c` (shows how the shell expands arguments) |
| `ch05-entry` | `./build/bin/ch05_process/entry` |
| `ch05-exit-handlers` | `./build/bin/ch05_process/exit-handlers` |
| `ch05-forkflush` | `./build/bin/ch05_process/forkflush` or `./build/bin/ch05_process/forkflush \| cat` |
| `ch05-memory-layout` | `./build/bin/ch05_process/memory-layout` |
| `ch05-zombies` | `./build/bin/ch05_process/zombies` |

`exit-handlers` also demonstrates the effect of calling `exit()` or `_exit()`
with one or two command-line arguments. `zombies` creates short-lived child
processes, displays each child's state (`Z` indicates a zombie), and takes
about 20 seconds to finish.

## Chapter 6 examples — Signals

Build a target with `make <target>`, then run its binary from
`build/bin/ch06_signals/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch06-eintr` | `./build/bin/ch06_signals/eintr` |
| `ch06-pending` | `./build/bin/ch06_signals/pending` |
| `ch06-reentrant` | `./build/bin/ch06_signals/reentrant` |
| `ch06-sigusr` | `./build/bin/ch06_signals/sigusr` |

## Chapter 8 examples — Interprocess communication

Build a target with `make <target>`, then run its binary from
`build/bin/ch08_ipc/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch08-dgramread` | `./build/bin/ch08_ipc/dgramread` |
| `ch08-dgramsend` | `./build/bin/ch08_ipc/dgramsend` |
| `ch08-memory-layout` | `./build/bin/ch08_ipc/memory-layout` |
| `ch08-msgrecv` | `./build/bin/ch08_ipc/msgrecv` |
| `ch08-msgsend` | `./build/bin/ch08_ipc/msgsend` |
| `ch08-pipe1` | `./build/bin/ch08_ipc/pipe1` |
| `ch08-pipe2` | `./build/bin/ch08_ipc/pipe2` |
| `ch08-popen` | `./build/bin/ch08_ipc/popen` |
| `ch08-semdemo` | `./build/bin/ch08_ipc/semdemo` |
| `ch08-shmdemo` | `./build/bin/ch08_ipc/shmdemo` |
| `ch08-socketpair` | `./build/bin/ch08_ipc/socketpair` |
| `ch08-strchkread` | `./build/bin/ch08_ipc/strchkread` |
| `ch08-streamread` | `./build/bin/ch08_ipc/streamread` |
| `ch08-streamwrite` | `./build/bin/ch08_ipc/streamwrite` |
| `ch08-udgramread` | `./build/bin/ch08_ipc/udgramread` |
| `ch08-udgramsend` | `./build/bin/ch08_ipc/udgramsend` |

Socket examples come in pairs: start the reader/server first, then the
sender/client in another terminal.

## Chapter 9 examples — Encryption and defensive coding

Build a target with `make <target>`, then run its binary from
`build/bin/ch09_security/`. Examples:

| Make target | Run command / example |
|---|---|
| `ch09-prng` | `./build/bin/ch09_security/prng` |
| `ch09-rand` | `./build/bin/ch09_security/rand` |

> `ch09-const` is excluded from the default build: like `ch01-welcome`,
> it is intentionally erroneous (assigning through a `const` pointer) and
> compilation fails by design. `ch09-getpass` is excluded because it uses
> the BSD `setprogname()`. `rand` links against OpenSSL (`-lcrypto`).

To compile the currently open C file in VS Code, run the
**Compile current C file (Debug)** task. From a terminal, use
`make debug-current DEBUG_SOURCE=path/to/file.c`.

## Attribution and licensing

The chapter examples are lecture code from CSCI 7645, based on Jan
Schaumann's *Advanced Programming in the UNIX Environment* course material
(public domain; see the header in each such file) and BSD-licensed code
from the University of California (see the copyright and license notice in
each such file, e.g. `getpw.c`, `groups.c`, and the socket examples).
Files without a license header are course-provided examples kept for study.
