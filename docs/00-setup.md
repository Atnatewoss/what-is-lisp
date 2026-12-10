# 00 · Setup and running code

## Install SBCL

SBCL is **S**teel **B**ank **C**ommon **L**isp, a compiler and runtime. It is the
implementation used everywhere in this repo.

```sh
sudo apt install sbcl      # Debian/Ubuntu
brew install sbcl          # macOS
sbcl --version
```

Lisp needs an *implementation* the way JavaScript needs a runtime. Dialect first,
then the implementation. Libraries come later and are not required to run code.

There are two ways to run code, and the difference between them caused me most
of my early confusion.

## Way 1: the REPL

```sh
$ sbcl
This is SBCL 2.2.9, an implementation of ANSI Common Lisp.
* (+ 1 2)
3
* (defun square (x) (* x x))
SQUARE
* (square 5)
25
* (exit)
```

`*` is the prompt. Type a form, press Enter, it evaluates and **prints the
value**. That last part is a REPL feature, not something your code did.

Leaving it:

| You want to | Type |
| --- | --- |
| exit normally | `(exit)` or `(quit)` or `(sb-ext:exit)` |
| exit (terminal shortcut) | `Ctrl+D` |
| leave the debugger back to the REPL | `:q` or `:quit` |
| abort the current operation | `:a` |

If the prompt changes from `*` to something like `0]` you are inside the
debugger, because something signalled an error. `:q` gets you out.

Inside the REPL you can load a file and call its functions:

```lisp
* (load "exercises/01-functions.lisp")
* (add-nums 2 4)
6
```

### The REPL echoes, a script does not

This is the single most confusing thing for a beginner. Both of these are
correct code:

```lisp
(defun add-nums (a b) (+ a b))
(add-nums 2 4)
```

- **In the REPL** you see `6`, because the REPL prints the value of every form
  you type.
- **In a script** you see *nothing*, because a script evaluates your forms and
  discards the values. Nobody is echoing.

So "my program prints nothing" is almost never a bug in the function. Nothing
called `print`. The value was computed and thrown away.

Three ways to actually see a value:

```lisp
(print (+ 1 2))                          ; 3
(write-line "hello")                     ; hello
(format t "The sum is: ~a~%" (+ 1 2))    ; The sum is: 3
```

## Way 2: a script file

```sh
sbcl --script exercises/01-functions.lisp
```

Loads the file, runs the top-level forms in order, exits. No prompt, no echo.
This is the closest thing to `node file.js`.

Put printing in the file:

```lisp
(defun add-nums (a b) (+ a b))

(format t "The sum is: ~a~%" (add-nums 2 4))
```

### `format` in one table

The first argument `t` means "standard output". Anything after the string fills
in a directive.

| Directive | Means |
| --- | --- |
| `~a` | insert an argument, human-readable |
| `~s` | insert an argument, machine-readable (strings get quotes) |
| `~%` | newline |
| `~~` | a literal `~` |

```lisp
(format t "The sum is: ~a~%" 10)   ; The sum is: 10<newline>
(format t "The sum is: ~a" 10)     ; The sum is: 10   (no newline)
```

`~%` is `format`'s `\n`. Leave it out and your next output is glued onto the same
line. I printed `TTNIL` three times before I worked this out.

`print` is **not** `format`. `print` takes one value. It has no `~a` and no
template:

```lisp
(print "The sum is: ~a" sum)   ; error: print takes one argument
```

## Common errors, decoded

| Message | Cause |
| --- | --- |
| `illegal function call` / `The function COMMON-LISP-USER::1 is undefined` | you wrote `(1 2 3)` instead of `'(1 2 3)`; or you wrapped a value in extra parens |
| `The value 1 is not of type LIST` | `car`/`cdr` got a number, usually `(car (car lst))` where you meant `(car (cdr lst))` |
| `The function LST is undefined` | you wrote `(lst)` — a variable used as a function. Write `lst`. |
| `unmatched close parenthesis` at read time | parens are unbalanced; the reader stops before running anything |
| a `defparameter` warning | `defparameter` inside a function body; use `let` |

Errors in an *argument* happen before the outer function is called, so a broken
call site can hide a correct function body and vice versa. Read the message and
ask: which inner form produced this value, and what did the outer function want?

## Parentheses vs whitespace

```lisp
(defun square (x) (* x x))
```

```lisp
(defun square (x)
  (* x x))
```

These are the *same function*. Whitespace, newlines, and indentation mean nothing
to the reader. Parentheses mean everything. Format your code anyway, because it
is for the human, and unbalanced parens are the number one beginner error.

Conventional style:

```lisp
;; good: closing parens hug the last line
(defun add-num (a b)
  (+ a b))
```

```lisp
;; works, but fights the convention
(defun addNum (a b)
    (+ a b)
  )
```

Two conventions worth adopting early: **kebab-case** (`add-nums`, not `addNums`)
and no dangling close parens. Neither breaks anything, but Lisp symbols are
case-sensitive and `addNums` and `add-nums` are genuinely different names.
