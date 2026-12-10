# 03 · Conditionals

## `if` takes exactly three forms

```lisp
(if <test> <then-form> <else-form>)
```

Three positions, in order. **No keywords.** `test`, `then`, `else` are names for
the slots, not words you type. Lisp has no `then` and no `else`.

```lisp
(if (< n 0)      ; slot 1: test
    'negative    ; slot 2: used when the test is true
    'positive)   ; slot 3: used when the test is false
```

What is a **test**? Any expression. Its value is true unless it is `nil`.

Two consequences, both of which bit me:

- Writing a 4th form, or the word `else`, is an error. `if` wants three.
- The value of whichever branch ran is the value of the whole `if`. It is an
  expression, not a statement.

## What counts as true

**Only `nil` is false. Everything else is true.**

```lisp
(if 0 "true" "false")     ; "true"  -- 0 is TRUE in Lisp
(if "" "true" "false")    ; "true"  -- empty string is TRUE
(if '() "true" "false")   ; "false" -- but () IS nil, so this is false
(if nil "true" "false")   ; "false"
(if t "true" "false")     ; "true"
```

There are no JS-style falsy values. `nil` does double duty as *false* and as *the
empty list*, which is why `'()` is the one cluster of exceptions.

Comparisons already return `t` or `nil`, so they plug straight into `if`:

```lisp
(< 3 5)      ; T
(= 3 5)      ; NIL
```

## Nesting is legal but `cond` is better

```lisp
(if (< x 0)
    'negative
    (if (= x 0)
        'zero
        'positive))    ; works, reads badly
```

```lisp
(cond
  ((< x 0) 'negative)
  ((= x 0) 'zero)
  (t       'positive))  ; (t ...) is the default: t is always true
```

`cond` is a list of `(test result)` clauses, checked top to bottom. First true
test wins. The final `(t result)` clause is the idiomatic "else".

Each clause's result is written **bare**. `('negative)` would be a call.

Because earlier clauses already failed, later tests only need to cover what is
still possible:

```lisp
(cond ((< age 18)  "too young")
      ((<= age 75) "right age")   ; we already know age >= 18
      (t           "too old"))
```

## `when` and `unless`: one branch, no else

```lisp
(when (> n 0)
  (format t "positive~%"))

(unless (> n 0)
  (format t "not positive~%"))
```

`when` runs the body if the test is true and returns `nil` otherwise. `unless` is
the inverse. Use them when there is nothing to do in the other case, instead of
writing an `if` with a pointless `nil` branch.

## `and` / `or` / `not`

```lisp
(and (> n 0) (< n 10))     ; both true?
(or  (< n 0) (> n 100))    ; either true?
(not (= n 0))              ; negation
```

`and` returns the last true value, or `nil`. `or` returns the first true value, or
`nil`. Mostly you use them as tests, but that returning behaviour is useful:

```lisp
(and (cdr lst) t)      ; t if the list has a rest, else nil
```

## Predicates return `t` / `nil`

A predicate answers a yes/no question. Its then-branch should be `t`, not a data
element:

```lisp
(defun has-two-or-more (lst)
  (if (cdr lst)
      t       ; return true
      nil))   ; return false
```

Not `(car (cdr lst))` — that returns an element, which is a different question.

Because `if` returning `t`/`nil` based on truthiness is redundant, two shorter
versions are equivalent:

```lisp
(defun has-two-or-more (lst)
  (and (cdr lst) t))

(defun has-two-or-more (lst)
  (not (null (cdr lst))))
```

## `case`: dispatch on exact values

When you are branching on specific values rather than ranges, `case` is cleaner.
Note it *does* have a default keyword: `otherwise` (or `t`).

```lisp
(case n
  (0 'zero)
  (1 'one)
  (2 'two)
  (otherwise 'many))
```

`case` compares with `eql`. Use `cond` for ranges and predicates, `case` for
exact values.

## The truthiness trap in a predicate

`(car (cdr lst))` returns `nil` in **two different situations**:

1. There is no second element: `'(5)`.
2. There is a second element, and it is `nil`: `'(a nil c)`.

If you test the *element*, you cannot tell them apart:

```lisp
(let ((second (car (cdr lst))))
  (if second ...))     ; both cases look like "no second element"
```

If the distinction matters, test the *list's cdr* instead. That answers "does a
rest exist?":

```lisp
(if (cdr lst)
    (car (cdr lst))    ; a second element exists, even if it is nil
    0)
```

## Exercises

`exercises/03-conditionals.lisp`:

1. `sign` — `'negative`, `'zero`, or `'positive` with `cond`.
2. `classify` — `'negative`, `'zero`, `'small-positive`, `'big-positive`.
3. `get-license` — age-based strings, covering the boundaries (18 and 75).
4. `my-second-or-zero` — the precise version, testing `(cdr lst)`.
