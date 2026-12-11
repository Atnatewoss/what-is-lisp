# Learning Common Lisp

Notes and runnable exercises from learning Common Lisp with SBCL, including the
mistakes, since that is the part most notes leave out.

> **Read order:** `docs/00-setup.md` → `docs/01-functions.md` → `docs/02-lists.md`
> → `docs/03-conditionals.md` → `docs/04-loops.md` → `docs/05-mistakes.md` →
> `docs/06-math-exercise.md` → `docs/07-next-steps.md`.

## Why this exists

I'm learning Common Lisp to understand s-expressions and code-as-data properly,
and because a lot of the config I use is written in older languages that I would
rather read than copy.

The longer story is in [why I'm learning a 68-year-old
language](https://atnatewos.dev/blogs/why-im-learning-lisp).

## What's in here

| Path | What it is |
| --- | --- |
| `docs/00-setup.md` | Install SBCL, REPL vs script, printing, how to exit |
| `docs/01-functions.md` | `defun`, parameters, the last expression is the return, `let` |
| `docs/02-lists.md` | Atoms and conses, no list type, car/cdr, dotted pairs, vectors |
| `docs/03-conditionals.md` | `if`, `cond`, `when`, what counts as true |
| `docs/04-loops.md` | `dotimes`, `dolist`, `loop`, `do` vs `collect` |
| `docs/05-mistakes.md` | Every bug I hit, with the cause and the fix |
| `docs/06-math-exercise.md` | The equation exercise that started all of this |
| `docs/07-next-steps.md` | From exercises to a CLI tool or web app, and what's still missing |
| `exercises/*.lisp` | Runnable files, graded from hello-world to the math equation |

## Running anything

```sh
sbcl                                   # open the REPL, type (exit) to leave
sbcl --script exercises/01-functions.lisp   # run a file, then exit

# run every exercise
for f in exercises/*.lisp; do echo "=== $f"; sbcl --script "$f"; done
```

`--script` does **not** echo return values. If you want to see something, your
code has to print it. This confused me for a long time; see
[00-setup.md](docs/00-setup.md#the-repl-echoes-a-script-does-not).

## Three things to know first

1. **There is no list type.** A list is a chain of cons pairs ending in `nil`.
   When a list sits in code position, the first element is the function and the
   rest are arguments. That's the whole syntax.
2. **Only `nil` is false.** `0` and `""` are true, and `()` is `nil`, so it is
   false too.
3. **Code is data.** `'(+ 1 2)` is a list of three things. `(+ 1 2)` is the same
   list, evaluated. The quote is the only difference.

## Resources

- [Getting Started with Lisp](https://lisp-lang.org/learn/getting-started/)
- [Practical Common Lisp](https://gigamonkeys.com/book/) (free online)
- [Lisp: Implementation, History, and Lineage](https://languagelineage.org/language/lisp)
- [The Roots of Lisp, by Paul Graham](http://paulgraham.com/rootsoflisp.html)

## Next steps

- [x] Install an implementation (SBCL)
- [x] Evaluate `(+ 1 2)` in a REPL
- [x] Functions, lists, conditionals, loops
- [ ] Write the big equation from `docs/06-math-exercise.md` without help
- [ ] Read chapter 1 of *Practical Common Lisp*
- [ ] Write a "sum every number in a file" command-line tool
- [ ] Serve a "hello world" page with Hunchentoot

Still to learn before building real things: `defmacro` (where code-as-data pays
off), `CLOS` (the object system), `handler-case` (error handling),
`asdf`/Quicklisp (packaging and libraries), and `sb-ext:save-lisp-and-die` (compile
to a standalone binary).
