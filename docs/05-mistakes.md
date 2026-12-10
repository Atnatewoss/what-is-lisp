# 05 · Every mistake I made, and why

This is the file I wish I had on day one. Each entry is a real bug from my own
code, with the cause and the fix.

## 1. Parens mean call: a value is not a function

The single most repeated bug. `(x ...)` is a function call. Writing a value
inside parens says "call this value", which usually fails because a string,
number, or variable's value is not a function.

Five sightings:

```lisp
(("can't get your license"))   ; trying to call a string
(("t"))                        ; trying to call a string
((nil))                        ; trying to call nil
((cons 1 '(2 4 5)))            ; trying to call the resulting list
((second_element))             ; trying to call a variable
```

Corrections:

```lisp
"can't get your license"
t
nil
(cons 1 '(2 4 5))
second_element
```

**Rule:** to return a value, write it bare. Only a call needs parens. And a call
needs exactly one pair, not two.

This is also why the `cond` lesson says results are bare:

```lisp
(cond ((< age 18) "too young")     ; ✓ bare
      ((< age 18) ("too young")))  ; ✗ calls the string
```

## 2. A string is an atom, not a list

"Everything is an atom or a list" never meant "strings are lists". A string is a
self-evaluating **atom**. So `"hello"` evaluates to itself with no problem. It is
only an error when you *wrap* it in parens, because parens turn it into a call.

## 3. Unquoted list literals

```lisp
(second-elt (1 2 3 4))    ; ✗ error: the function 1 is undefined
(second-elt '(1 2 3 4))   ; ✓
```

Without `'`, `(1 2 3 4)` is a call to the function `1`. Quote every list literal
you pass as an argument.

Related: **commas do not exist in Lisp**. `(1,2,3,4)` is not a list. Commas are
whitespace (they only have meaning inside backquote).

## 4. Parens around a whole body expression

```lisp
(defun double-list (lst)
  (
   (loop for x in lst collect (* x 2))))   ; ✗ extra parens = one call
```

The body became "call the result of the loop", and the loop returns `nil`. Fix:
delete the extra layer. The body of a function is a sequence of expressions, not
one expression in parens.

## 5. `(car (car lst))` when you meant `(car (cdr lst))`

```lisp
(car (car '(1 2 3 4)))   ; (car 1) -> error: 1 is not of type LIST
(car (cdr '(1 2 3 4)))   ; 2
```

To get element *n*: `cdr` down to it, then `car`. `car` twice just tries to take
the first of a non-list.

The error message told me exactly this: *"The value 1 is not of type LIST."*
Read error messages literally: which sub-expression produced the value, and what
did the outer function want?

## 6. A variable used as a function

```lisp
(car (car (lst)))   ; ✗ (lst) = call the function lst
(car (car lst))     ; ✓ lst = the variable's value
```

`x` = use the variable. `(x)` = call the function. There is no `zero-arg call`
shorthand for variables.

## 7. `defparameters` does not exist

```lisp
(defparameters sum (add-nums 2 4))   ; ✗ no such thing
(defparameter sum (add-nums 2 4))    ; ✓ singular
```

And it is top-level only. Inside a function it redefines a global on every call
and SBCL warns you. Use `let`.

## 8. `let` binding shape

```lisp
(let (x (car lst)) body)      ; ✗ parses as two separate bindings
(let ((x (car lst))) body)    ; ✓ one (name value) pair
```

One list for all bindings, one list per binding. Two opening parens for a single
binding is correct.

## 9. `print` is not `format`

```lisp
(print "The sum is: ~a" sum)     ; ✗ print takes one argument
(format t "The sum is: ~a~%" sum) ; ✓
```

`print` prints a raw value. Template substitution is `format`. And `~%` is the
newline; without it the next output is glued on (`TTNIL`).

## 10. "My script prints nothing"

Not a bug. `--script` does not echo return values. Only the REPL does. If nothing
in the file calls `print` or `format`, nothing prints. See
[00-setup.md](00-setup.md#the-repl-echoes-a-script-does-not).

## 11. `if` takes three forms, and has no `else` keyword

```lisp
(if test then ("t") else (nil))   ; ✗ four things, plus the word else
(if test t nil)                   ; ✓
```

`else` is just a stray symbol to Lisp. The third position *is* the else.

## 12. A predicate returning data instead of `t`/`nil`

```lisp
(if (cdr lst) (car (cdr lst)) 0)   ; ✗ returns the second element
(if (cdr lst) t nil)               ; ✓ returns t/nil
```

If the function is named `has-two-or-more?`, it should answer yes/no.

## 13. `do` computes and throws the result away

```lisp
(loop for x in lst do (* x 2))        ; NIL
(loop for x in lst collect (* x 2))   ; (2 4 6)
```

`do` is for side effects. `collect` builds the list.

## 14. Testing the element instead of testing existence

```lisp
(let ((second (car (cdr lst))))
  (if second second 0))       ; ✗ (a nil c) wrongly returns 0
```

```lisp
(if (cdr lst)
    (car (cdr lst))           ; ✓ returns nil, correctly, for (a nil c)
    0)
```

`nil` is both "no such element" and "the element is nil". Test the list's `cdr`
to ask "does a rest exist?".

## 15. Boundary holes in `cond`

```lisp
(cond ((< age 18) "too young")
      ((and (> age 18) (< age 75)) "right age")   ; 18 and 75 fall through!
      ((> age 75) "too old"))
```

Age 18 and age 75 match nothing and return `nil`. Either use `<=`/`>=`, or add a
`(t ...)` default. Always ask: what happens at the boundary values?

## 16. Syntax errors hide logic errors

A call-site error happens while evaluating the argument, *before* the function
body runs. So you can have a perfectly good function and a broken call, and the
traceback points at the call. Fix one layer at a time and re-run.

## 17. The AI's code can be wrong too

The quadratic-roots snippet I was first given negated the square root and then
subtracted instead of adding:

```lisp
(let ((sqrt-d (- (sqrt discriminant))))   ; negated
  (list (/ (+ (- b) sqrt-d) (* 2 a))
        (/ (- (- b) sqrt-d) (* 2 a))))
```

For `1 -5 6` it happens to print `(2.0 3.0)` instead of `(3.0 2.0)` — the double
negation cancels. It is still wrong, and it is wrong in a way that looks
plausible. Test every snippet, especially ones that "just work".
