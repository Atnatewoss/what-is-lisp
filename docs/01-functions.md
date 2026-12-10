# 01 · Functions

## The shape

```lisp
(defun name (parameters)
  body)
```

`defun` = "define function". Then the name, then a parenthesized parameter list,
then the body.

```lisp
(defun square (x)
  (* x x))

(square 5)   ; => 25
```

## There is no `return`

This is the idea that surprises everyone. A Lisp function returns **the value of
its last expression**. No keyword.

```lisp
(defun add-nums (a b)
  (+ a b))        ; last expression, so this is the return value
```

If the body has several forms, the earlier ones run and their values are thrown
away. Only the last one is returned:

```lisp
(defun demo (x)
  (+ x 1)     ; computed, discarded
  (* x 2)     ; computed, discarded
  (+ x 10))   ; returned

(demo 5)   ; => 15
```

So "the value was lost" is never true. The value was always there. It just was
not displayed. See [00-setup.md](00-setup.md#the-repl-echoes-a-script-does-not).

## Calling is the same shape as everything else

```lisp
(+ 3 4)       ; + is a function
(square 5)    ; square is a function I defined
```

Identical syntax. The first element of the list is the function, the rest are the
arguments. `+` is not special syntax; it is a function like any other, and you
could pass it around.

That means **a function is an operator**. Lisp has no separate `a + b` operator
syntax to translate. There is only `(function arg ...)`.

Consequences you hit immediately:

```lisp
(add-nums 2 4)        ; call the function add-nums with 2 and 4
add-nums              ; the function itself, not a call
(add-nums)            ; call it with no arguments -> error, it wants 2
```

## `let`: local variables

`defparameter` is for globals, at the top level of a file:

```lisp
(defparameter *answer* 42)   ; global, lives forever, earmuffs by convention
```

For values used only inside a function, use `let`:

```lisp
(defun swap-first-two (lst)
  (let ((first-num  (car lst))
        (second-num (cadr lst)))
    (cons second-num (cons first-num (cddr lst)))))
```

The shape is the part that trips people up. `let` takes a **list of
`(name value)` pairs**, then a body:

```text
(let  (  (a 1)  (b 2)  )   body )
       └──┬──┘ └──┬──┘
        pair    pair
      └──────┬──────┘
        list of pairs
```

Each binding is its own list, and the whole set is wrapped in one more list.
Compare:

```lisp
(defparameter x 10)               ; flat: name then value, global
(let ((x 10)) (* x 2))            ; pair inside a list, local
```

`let` is a **special form**, like `if`, `cond`, and `defun`. It does not evaluate
its arguments as calls. It reads each `(name value)` and binds `name` to the
*result* of `value`. The name is taken literally, never evaluated.

Breaking it:

```lisp
(let (x (car lst)) body)     ; ✗ reads as two bindings: x-with-no-value, and a nonsense one
(let ((x (car lst))) body)   ; ✓ one pair
```

And `defparameter` inside a function body is the misuse SBCL warns about: every
call redefines a global. Use `let`.

## Naming and style

```lisp
;; idiomatic
(defun add-nums (a b)
  (+ a b))
```

- **kebab-case**, lowercase: `add-nums`, not `addNums` or `AddNums`.
- Close parens on the last line, not dangling.
- Global variables get earmuffs: `*standard-output*`, `*my-var*`.
- Comment the *why*. Inline `; (2 3 4) -> cdr` notes are good when you are
  working out a shape.

## Exercises

`exercises/01-functions.lisp`:

1. `add-three` — one number, returns it plus 3.
2. `add-nums` — two numbers, returns the sum.
3. `greet` — one name, prints `Hello, <name>` and returns `nil`.
4. `quadratic-roots` — see [06-math-exercise.md](06-math-exercise.md).

Run it:

```sh
sbcl --script exercises/01-functions.lisp
```
