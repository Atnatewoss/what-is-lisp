# 07 · Next steps: from exercises to programs

The basics are done. Here is the honest path from "I can write a function" to "I
have a program", and what is still missing in between.

## What you can already do

`defun`, `let`, `if`/`cond`, `cons`/`car`/`cdr`, `dotimes`/`dolist`/`loop`,
`format`, and reading the debugger. That is enough for a command-line tool.

## What you cannot do yet (and will hit immediately)

| Thing | Why you need it | What it is |
| --- | --- | --- |
| `defmacro` | stop repeating yourself | code that writes code; `loop` is a macro |
| `handler-case` | do not crash on bad input | try/catch; used once in `exercises/05-mistakes.lisp` |
| `CLOS` | group data with behaviour | `defclass`, `defgeneric`, `defmethod` |
| `package` | avoid name collisions | `defpackage` / `in-package`, the `:use` list |
| ASDF / Quicklisp | install libraries | project definition + package manager |
| `save-lisp-and-die` | ship a binary | dump the running image as an executable |

Learn them when the project needs them, not before. A CLI tool needs only
`handler-case` and `save-lisp-and-die`.

## Build a command-line tool

```lisp
(defun main ()
  (format t "Hello from a compiled Lisp binary!~%"))

(sb-ext:save-lisp-and-die "hello-lisp" :executable t :toplevel #'main)
```

Run that in a **REPL**, not with `--script`, because `save-lisp-and-die` replaces
the running process with the binary. You get a `hello-lisp` file you can run
directly.

Two real gotchas:

- `:toplevel` wants a function *object*, so `#'main`, not `main`.
- Arguments arrive in `sb-ext:*posix-argv*`, including the program name at
  position 0. Reading stdin works normally with `(read-line *standard-input*)`.

Don't hand-roll an argument parser. Use [Clingon](https://github.com/digikar99/clingon)
once you need `--help` and flags.

## Build a web app

```lisp
(ql:quickload :hunchentoot)
(hunchentoot:start (make-instance 'hunchentoot:easy-acceptor :port 4242))
```

Visit `http://127.0.0.1:4242/`. Handlers are functions that return HTML strings or
redirect. That requires Quicklisp installed first: see
[the Quicklisp start page](https://www.quicklisp.org/beta/) for the current
install steps rather than copying a command from an old tutorial.

## A reality check on scale

Common Lisp does scale: SBCL has shipped 270k-line scientific applications using
CLOS and macros. But none of that is why you learn it. The reason to keep going
is that code-as-data means the language can be extended to fit the problem
instead of the other way round. `loop` is the proof, and you have been using it.

## Suggested first projects, in order

1. **A pure function with tests.** `sum-numbers-in-string`, or the quadratic
   solver with a `handler-case` for a zero `a`. No I/O.
2. **A CLI tool.** Read a file, transform it, print a summary. Add `--help` with
   Clingon. Compile with `save-lisp-and-die`.
3. **Something with state.** A to-do list on disk (read, parse, append, rewrite).
   This forces you through `with-open-file`, `read`, and `handler-case`.
4. **A web page.** Hunchentoot "hello world", then a form that POSTs.

## The habit that matters

Every bug in [05-mistakes.md](05-mistakes.md) came from one of three things: a
stray paren meaning "call", a value used unquoted, or expecting a loop to return
its last value. When something breaks, check those three first, then read the
error message literally. It usually names the exact sub-expression.
