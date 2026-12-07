# What is Lisp?

Lisp is a family of programming languages known for fully parenthesized prefix
notation, where code is written as s-expressions (see [S-expressions](#s-expressions)
below) like `(f arg1 arg2 arg3)`. It was created in 1958 by John McCarthy and
became especially popular for AI research.

Lisp (historically LISP, an abbreviation of "list processing") is a family of
programming languages with a long history and distinctive, fully parenthesized
prefix notation. Originally specified in the late 1950s, it is the second-oldest
high-level programming language still in common use, after Fortran.

LISP was founded on the mathematical theory of recursive functions (in which a
function appears in its own definition). It is a functional programming language
designed for easy manipulation of data strings, and as one of the oldest
programming languages still in use, it offers several different dialects.

## Why I'm learning it

There's this YouTuber I watch, jvscholz, in the education/productivity space. I
found his repo and saw his dotfiles pinned at the top of his profile, and they
are in Emacs Lisp. And when i found the repo i was also watching his videos
on and so decided to give it a shot, not for any specific reason, but just to understand
niche programming things. (There's a screenshot of his GitHub profile in this
repo.)

![jvscholz's GitHub profile, with dotfiles pinned](assets/jvscholz-github.png)

## S-expressions

S-expressions are a notation for nested lists used to represent both code and
data in programming, popularized by the Lisp language, where they use
parentheses to denote tree structures with atoms and lists.

An S-expression (or symbolic expression, abbreviated as sexpr or sexp) is an
expression in a like-named notation for nested list (tree-structured) data.
S-expressions were invented for, and popularized by, the Lisp programming
language.

A tree representing the S-expression `(* 2 (+ 3 4))`:

```text
        *
       / \
      2   +
         / \
        3   4
```

## Dialects: which one?

Lisp is a language family, not one single language. So yes, you can write code
in Lisp, but you'll need to choose a specific dialect, much as "JavaScript" can
mean the core language while React and Vue are libraries or frameworks built
around it.

- λ **Lisp**: the family of related languages. (No official logo; λ is the
  traditional shorthand.)
- <img src="https://cdn.simpleicons.org/commonlisp/9CA3AF" width="16" height="16" alt=""> **[Common Lisp](https://common-lisp.net/)**: a specific, standardized, general-purpose Lisp language with many built-in features and an object system.
- λ **[Scheme](https://www.scheme.org/)**: a distinct, smaller Lisp dialect;
  minimalist, emphasizing simplicity and tail-call optimization. (No logo of its
  own either.)
- <img src="https://cdn.simpleicons.org/clojure/5881D8" width="16" height="16" alt=""> **[Clojure](https://clojure.org/)**: a Lisp dialect that runs on the Java Virtual Machine.
- <img src="https://cdn.simpleicons.org/gnuemacs/7F5AB6" width="16" height="16" alt=""> **[Emacs Lisp](https://www.gnu.org/software/emacs/)**: the language used to extend and customize the Emacs editor. It resembles Common Lisp but differs in important ways, including its history and default dynamic scoping.

A useful way to think about it: "Lisp" is more like saying "the Lisp family"
than naming one exact language. The dialects share ideas, including a
distinctive parenthesized style, but differ in features and how they're used.
If you're starting, pick a dialect first; Common Lisp, Scheme, and Clojure are
reasonable options to explore.

## Writing and running it

Lisp is organized around expressions and functions. Every Lisp procedure is a
function, and when called, it returns a data object as its value. It is also
commonly referred to as "functions" even though they may have side effects.

You'll need an implementation, the software that runs or compiles the dialect,
just as you install a JavaScript runtime or use a browser. Libraries and
frameworks can then provide additional tools, but they're not required to make
Lisp code.

Lisp code is written as parenthesized expressions, typically lists in which the
first item is a function or operator and the rest are its arguments, such as
`(+ 1 2)`. It is often developed interactively in a REPL, which reads, evaluates
and prints each expression; like other languages, Lisp can also be saved in
files, compiled, and run as a program.

*So I think it works 1) in the terminal, and 2) as a script in a file that gets
compiled and run.*

## Alternatives

Many languages support functional programming styles as alternatives to Lisp,
including:

- <img src="https://cdn.simpleicons.org/haskell/8D7EC4" width="16" height="16" alt=""> [Haskell](https://www.haskell.org/)
- <img src="https://cdn.simpleicons.org/erlang/B3123C" width="16" height="16" alt=""> [Erlang](https://www.erlang.org/)
- <img src="https://cdn.simpleicons.org/clojure/5881D8" width="16" height="16" alt=""> [Clojure](https://clojure.org/)
- <img src="https://cdn.simpleicons.org/scala/DC322F" width="16" height="16" alt=""> [Scala](https://scala-lang.org/)
- <img src="https://cdn.simpleicons.org/ocaml/EC6813" width="16" height="16" alt=""> [OCaml](https://ocaml.org/)
- <img src="https://cdn.simpleicons.org/fsharp/378BBA" width="16" height="16" alt=""> [F#](https://fsharp.org/)
- <img src="https://cdn.simpleicons.org/elm/1293D8" width="16" height="16" alt=""> [Elm](https://elm-lang.org/)

## Resources

- [Getting Started with Lisp](https://lisp-lang.org/learn/getting-started/)
- [Lisp: Implementation, History, and Lineage](https://languagelineage.org/language/lisp)
- [The Roots of Lisp, by Paul Graham](http://paulgraham.com/rootsoflisp.html)

## Next steps

- [ ] Install an implementation (SBCL for Common Lisp, or Guile for Scheme)
- [ ] Evaluate `(+ 1 2)` in a REPL
- [ ] Read chapter 1 of *Practical Common Lisp*
