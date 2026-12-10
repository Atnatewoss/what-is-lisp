# 02 · Lists, conses, and vectors

Everything in Lisp is either an **atom** or a **list**. That is the whole data
model.

- **Atoms**: numbers (`5`, `1/3`, `3.14`), symbols (`foo`, `+`, `t`, `nil`),
  strings (`"hi"`), characters (`#\a`).
- **Lists**: parenthesized sequences, `(1 2 3)`, `(+ 1 2)`.

A string is an atom, not a list. That matters, and it is the source of one of my
best bugs (see [05-mistakes.md](05-mistakes.md#1-parens-mean-call-a-value-is-not-a-function)).

## Quote: code vs data

```lisp
(+ 1 2)     ; a list in code position -> call + with 1 and 2 -> 3
'(+ 1 2)    ; the literal list of three things: +, 1, 2
'(1 2 3)    ; a literal list of three numbers
'foo        ; the symbol foo, not the value of a variable
'( )        ; the empty list, which is nil
```

`'` is shorthand for `(quote ...)`. It means "don't evaluate this, hand it over as
data". Without it, `(1 2 3)` is "call the function `1`" and blows up. Quote list
literals you pass around.

## cons is a pair, not a list

`cons` means *construct*. It takes two things and builds a pair:

```lisp
(cons 1 2)     ; => (1 . 2)
```

That is a **dotted pair**: `car` = 1, `cdr` = 2. Not a two-element list. A pair.

| Operation | Meaning | Example |
| --- | --- | --- |
| `cons` | build a pair from two things | `(cons 1 2)` → `(1 . 2)` |
| `car` | the left slot | `(car '(1 2 3))` → `1` |
| `cdr` | the right slot | `(cdr '(1 2 3))` → `(2 3)` |

`car` and `cdr` just read the two halves. They do not care whether it is a list or
a dotted pair.

## There is no list type

This is the mental model that unlocked it for me: **a list is not an object. It is
a chain of conses ending in `nil`.**

```text
(1 2 3)  ==  (1 . (2 . (3 . nil)))  ==  [1|→]→[2|→]→[3|nil]
```

Forward-only. Each `cdr` points at the next pair. There are no back-pointers, so
you can walk forward but never backward.

Because of that:

- **Prepend** (`cons` onto the front) is O(1). Make one new pair, point it at the
  old list. The old list is untouched.
- **Append** (join to the end) is O(n). You must walk to the last pair first.
- **Random access** (`nth`) is O(n). No index maths, you walk the chain.
- **`reverse`** is O(n) and builds a whole new list, because you cannot go back.

This is why idiomatic Lisp builds lists by `cons`-ing onto the front and reversing
at the end, rather than appending in a loop.

## The dot rule

The `.` is the printed separator between car and cdr. It is always conceptually
there. The printer just hides it when the cdr is a list.

```lisp
(cons 1 2)          ; (1 . 2)        cdr is a number -> dot shown
(cons 1 '(2 3))     ; (1 2 3)        cdr is a list   -> flat
(cons 1 nil)        ; (1)            cdr is nil      -> flat, nil vanishes
(cons 1 '(2 . 3))   ; (1 2 . 3)      cdr is improper -> dot shown where it stops
```

So the one question is: **is the second argument a list?**

- `'b` is an atom → `(cons 'a 'b)` → `(a . b)`
- `'(b)` is a list → `(cons 'a '(b))` → `(a b)`
- `nil` is the empty list → `(cons 'a nil)` → `(a)`

There is no "first it is dotted, then it combines" step. `cons` does one thing.
The dot is notation, not an operation.

## Dotted vs proper

- **Proper list**: the chain ends in `nil`. This is what people mean by "list".
- **Improper list / dotted pair**: the chain ends in something that is not `nil`.

Every proper list is a chain of conses. Some conses are not proper lists.

## car/cdr of nil, and walking

```lisp
(car nil)   ; NIL -- safe, no error
(cdr nil)   ; NIL
```

So "walk until nil" terminates cleanly:

```lisp
(cdr '(1 2 3))                  ; (2 3)
(cdr (cdr '(1 2 3)))            ; (3)
(cdr (cdr (cdr '(1 2 3))))      ; NIL -- end
```

This manual walk *is* the loop that `dolist` and `loop` automate.

## Composed accessors

The `c...r` names compose, read right to left, inside-out like `f(g(x))`:

| Name | Expands to | Means |
| --- | --- | --- |
| `cadr` | `(car (cdr x))` | second element |
| `cddr` | `(cdr (cdr x))` | drop the first two |
| `caddr` | `(car (cdr (cdr x)))` | third element |
| `caar` | `(car (car x))` | first of the first (needs nesting) |
| `cdar` | `(cdr (car x))` | rest of the first (needs nesting) |

`caar` failing on `'(1 2 3)` is not a bug: `(car '(1 2 3))` is `1`, and `(car 1)`
is a type error. It needs `'((a b) c)`.

Prefer `first`, `second`, `third`, `rest` when you are not working a specific
car/cdr shape.

## The functions worth knowing

```lisp
(length '(1 2 3))       ; 3
(append '(1 2) '(3 4))  ; (1 2 3 4)     join two lists, O(n)
(reverse '(1 2 3))      ; (3 2 1)       builds a new list
(nth 1 '(a b c))        ; B             0-indexed, O(n)
(first '(a b c))        ; A             = car
(rest '(a b c))         ; (B C)         = cdr
(member 2 '(1 2 3))     ; (2 3)         the tail from the match, or nil
(member 9 '(1 2 3))     ; NIL
```

`member` returns the *tail*, not `t`, because a non-empty list is truthy and the
tail is more useful. In a condition, `(if (member x lst) ...)` just works.

`nth` out of range returns `nil`, no error.

## Vectors

A vector is a fixed-size, indexed array with O(1) access. Written `#(...)`.

```lisp
#(10 20 30)
(vector 1 2 3)
(make-array 3 :initial-element 0)   ; #(0 0 0)

(aref #(10 20 30) 0)   ; 10
```

| | List | Vector |
| --- | --- | --- |
| Literal | `'(1 2 3)` | `#(1 2 3)` |
| Access | `car`/`cdr`/`nth` (O(n)) | `aref` (O(1)) |
| Grow | cheap to prepend | fixed size |
| Feels like | linked list | JS array |

Strings are vectors of characters underneath. Use lists by default; reach for
vectors when you need fast indexing or a fixed size.

## "Sequence"

The umbrella term for lists, vectors, and strings. Functions like `length`,
`reverse`, `elt`, `map`, `find`, and `position` accept any sequence:

```lisp
(elt '(a b c) 1)   ; B
(elt #(a b c) 1)   ; B
```

`loop` calls these "sequences" too.

## Exercises

`exercises/02-lists.lisp`:

1. `second-elt` and `third-elt` — using only `car`/`cdr` at first.
2. `prepend-all` — put an element on the front twice.
3. `swap-first-two` — swap the first two elements.
4. `has-two-or-more` — `t` if the list has at least two elements.
5. `first-is-nil` — `t` if the first element is `nil`.
6. `my-second-or-zero` — second element, or `0`.

Then predict these before running:

```lisp
(cons 'a 'b)
(cons 'a '(b))
(cons 'a nil)
(car '(a . b))
(cdr '(5))
(car nil)
```
