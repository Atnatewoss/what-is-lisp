# 04 · Loops

Three tools. `dotimes` and `dolist` are simple and return `nil`. `loop` is the
general one and is what real code uses.

## `dotimes`: run N times

The `for (i = 0; i < n; i++)` equivalent.

```lisp
(dotimes (i 5)
  (format t "i = ~a~%" i))     ; i = 0 ... i = 4
```

`i` starts at 0 and runs 5 times (0 through 4). Returns `nil`.

Optional return value as a third element in the binding:

```lisp
(dotimes (i 5 'done) ...)      ; returns 'done instead of nil
```

## `dolist`: for each element

The `for (x of list)` equivalent.

```lisp
(dolist (x '(1 2 3 4))
  (format t "x = ~a~%" x))
```

`x` takes each element in turn. Also returns `nil` by default; a third form is the
return value.

## `loop`: the general tool

```lisp
(loop for i from 0 below 5 do (format t "~a " i))   ; 0 1 2 3 4
(loop for i from 0 to 5 do (format t "~a " i))      ; 0 1 2 3 4 5
(loop for x in '(1 2 3) do (format t "~a " x))
```

`below` is exclusive, `to` is inclusive.

## `do` discards, `collect` returns

This is the one that cost me an hour. `do` means "evaluate for the side effect and
throw the value away". So this computes 2, 4, 6 and returns `nil`:

```lisp
(loop for x in '(1 2 3) do (* x 2))        ; NIL
```

To build and return a list, use `collect`:

```lisp
(loop for x in '(1 2 3) collect (* x 2))   ; (2 4 6)
```

| Keyword | Meaning | Returns |
| --- | --- | --- |
| `do` | run for a side effect (print, mutate) | `nil` |
| `collect` | gather each value | the list |
| `sum` | add each value | the number |
| `count` | count the matches | the number |

## Filters and conditions

```lisp
(loop for n in '(1 2 3 4 5 6)
      when (evenp n) collect n)      ; (2 4 6)

(loop for n in '(1 2 3 4 5) sum n)   ; 15

(loop for i from 1 to 5 collect (* i i))   ; (1 4 9 16 25)
```

## The mental model

Loops **do not** return the last body value the way a function returns its last
expression. A loop returns its accumulator (`collect`/`sum`/`count`) or `nil`.
Coming from a language where the loop's last assignment survives, this is the
gotcha: a bare `do` loop hands you nothing.

## Exercises

`exercises/04-loops.lisp`:

1. `double-list` — double every element, return the list.
2. `squares` — `(1 4 9 16 25)` from `1` to `5`.
3. `evens` — filter a list down to even numbers.
4. `sum-list` — add every element.
5. `count-big` — count how many elements are over 100.
