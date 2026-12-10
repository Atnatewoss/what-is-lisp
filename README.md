# What is Lisp?

My working notes for learning **Common Lisp** with SBCL. It started as a
question ("what even is Lisp?") and turned into a notebook: short lessons, runnable
exercises, and a catalogue of the mistakes I actually made.

> **Read order:** `docs/00-setup.md` → `docs/01-functions.md` → `docs/02-lists.md`
> → `docs/03-conditionals.md` → `docs/04-loops.md` → `docs/05-mistakes.md` →
> `docs/06-math-exercise.md` → `docs/07-next-steps.md`.

## Why I'm learning it

A while back I watched [an interview](https://www.youtube.com/watch?v=gjZXFhABLXE)
where Ahmad Mesto, a developer at SingularityNET, talked about **MeTTa**. The way
he described it stuck with me: a language built on s-expressions, where code and
data are the same thing, and where recursion is the normal way to think rather
than a special technique. I had no idea what any of that meant at the time, but I
wanted to.

Then I found out that Lisp has been doing exactly that since 1958. MeTTa is a
Lisp-flavoured language, so the ideas he was describing were not new at all, they
were the oldest ideas in the family. That is what moved Lisp from "interesting
curiosity" to "I should actually learn this".

Later, and unconnected to that, there's this YouTuber I watch, jvscholz, in the
education/productivity space. His dotfiles are pinned at the top of his profile
and they are in Emacs Lisp. And when I found the repo I was also watching his
videos and so decided to give it a shot, not for any specific reason, but just to
understand niche programming things.

![jvscholz's GitHub profile, with dotfiles pinned](assets/jvscholz-github.png)

## What's in here

| Path | What it is |
| --- | --- |
| `docs/00-setup.md` | Install SBCL, REPL vs script, printing, how to exit |
| `docs/01-functions.md` | `defun`, parameters, the last expression is the return, `let` |
| `docs/02-lists.md` | Atoms vs lists, cons/car/cdr, dotted pairs, vectors |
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

## The three ideas that unlock Lisp

1. **Everything is an atom or a list.** A list in code position means "call the
   first element with the rest as arguments". That's the whole syntax.
2. **Only `nil` is false.** `0`, `""`, and `()` look falsy from JS but are true.
   (`()` *is* `nil`, so it is the exception that proves the rule.)
3. **Code is data.** `'(+ 1 2)` is a list of three things. `(+ 1 2)` is the same
   list, evaluated. The quote is the only difference.

## Background

Lisp is a family of programming languages known for fully parenthesized prefix
notation, where code is written as s-expressions like `(f arg1 arg2 arg3)`. It was
created in 1958 by John McCarthy, is the second-oldest high-level programming
language still in common use (after Fortran), and was founded on the mathematical
theory of recursive functions.

An s-expression is a notation for nested lists (tree-structured data). This tree
is the expression `(* 2 (+ 3 4))`:

```text
        *
       / \
      2   +
         / \
        3   4
```

Prefix notation makes the tree explicit: the operator comes first, then its
subtrees. There is no precedence table to memorise, because the parentheses
*are* the precedence.

## Dialects: which one?

"Lisp" is a language family, not one language, the way "JavaScript" can mean the
core language while React and Vue are built on it. Pick a dialect first.

- λ **Lisp**: the family of related languages. (No official logo; λ is the
  traditional shorthand.)
- <img src="https://cdn.simpleicons.org/commonlisp/9CA3AF" width="16" height="16" alt=""> **[Common Lisp](https://common-lisp.net/)**: a specific, standardized, general-purpose Lisp with many built-in features and an object system. **This repo uses Common Lisp.**
- λ **[Scheme](https://www.scheme.org/)**: a distinct, smaller Lisp dialect;
  minimalist, emphasizing simplicity and tail-call optimization.
- <img src="https://cdn.simpleicons.org/clojure/5881D8" width="16" height="16" alt=""> **[Clojure](https://clojure.org/)**: a Lisp dialect that runs on the Java Virtual Machine.
- <img src="https://cdn.simpleicons.org/gnuemacs/7F5AB6" width="16" height="16" alt=""> **[Emacs Lisp](https://www.gnu.org/software/emacs/)**: the language used to extend and customize the Emacs editor. It resembles Common Lisp but differs in important ways, including default dynamic scoping.

## Alternatives

Many languages support functional programming styles as alternatives to Lisp:

- <img src="https://cdn.simpleicons.org/haskell/8D7EC4" width="16" height="16" alt=""> [Haskell](https://www.haskell.org/)
- <img src="https://cdn.simpleicons.org/erlang/B3123C" width="16" height="16" alt=""> [Erlang](https://www.erlang.org/)
- <img src="https://cdn.simpleicons.org/scala/DC322F" width="16" height="16" alt=""> [Scala](https://scala-lang.org/)
- <img src="https://cdn.simpleicons.org/ocaml/EC6813" width="16" height="16" alt=""> [OCaml](https://ocaml.org/)
- <img src="https://cdn.simpleicons.org/fsharp/378BBA" width="16" height="16" alt=""> [F#](https://fsharp.org/)
- <img src="https://cdn.simpleicons.org/elm/1293D8" width="16" height="16" alt=""> [Elm](https://elm-lang.org/)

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
