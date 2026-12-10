# 06 · The math equation exercise

This is what started the whole thing. Translating maths into prefix notation
forces you to see the tree, and that is the same tree you write for any Lisp
program.

## The equation

```text
(a+b)² · √(c² + d²)          ⎛ g·h ⎞
────────────────────  +  ln ⎜───────⎟  −  │k − l·m/n│
       e − f                 ⎝ i + j ⎠
```

Broken down, from the inside out:

1. `(a + b)²` — square of a sum
2. `√(c² + d²)` — square root of a sum of squares
3. multiply 1 and 2, divide by `(e − f)`
4. `ln(g·h / (i + j))` — natural log of a quotient
5. add 4 to 3
6. subtract `|k − l·m/n|`

## The tree

```text
                  -
                 / \
                +   abs
               / \     \
        ┌─────┘   \     -
        /          \   / \
       *          log k   /
      / \          |    / \
  expt   sqrt     /    l   n
  / \    /  \    / \
 +  2   +   2   *   +
/ \    / \      / \ / \
a b  expt expt  g h i j
     / \  / \
    c  2 d  2

and the fraction's denominator (e-f) hangs off the / at the top left
```

Every node is an operator and its children are its operands. Reading the tree
top-down *is* reading prefix notation.

## The solution

```lisp
(defun math-equation (a b c d e f g h i j k l m n)
  (- (+ (/ (* (expt (+ a b) 2)
              (sqrt (+ (expt c 2) (expt d 2))))
           (- e f))
        (log (/ (* g h) (+ i j))))
     (abs (- k (/ (* l m) n)))))
```

Read it the same way:

| Piece | Lisp | English |
| --- | --- | --- |
| `(a+b)²` | `(expt (+ a b) 2)` | expt of the sum, power 2 |
| `c²+d²` | `(+ (expt c 2) (expt d 2))` | sum of squares |
| `√(…)` | `(sqrt …)` | square root |
| fraction | `(/ (* … …) (- e f))` | product over the difference |
| log | `(log (/ (* g h) (+ i j)))` | natural log of the quotient |
| abs | `(abs (- k (/ (* l m) n)))` | absolute value of the difference |
| combine | `(- (+ fraction log) abs)` | add, then subtract |

Note the last line: the top-level is `-` with two arguments, `(+ …)` and
`(abs …)`. It is **not** `(+ … (- log abs))` or any other arrangement. Get the
tree right and the parens follow.

## Why prefix notation helps here

In infix, `(a+b)² · √(c²+d²) / (e−f) + ln(...) − |...|` needs a precedence table
and a stack of mental parentheses to read. In prefix, the structure is explicit:
the first thing after a `(` is the operator, everything else belongs to it. There
is nothing to remember about precedence because the nesting is visible.

The only skill is bracket matching. That is why indentation matters, for humans.

## Notes on the functions

- `expt` takes a base and a power: `(expt 2 3)` → `8`. `(* x x)` is also fine for
  squaring, and often clearer.
- `sqrt` of a non-perfect square returns a float: `(sqrt 2)` → `1.4142135`.
- `log` with one argument is the natural log. `(log x base)` is the second form.
- `abs` for absolute value.
- `+`, `-`, `*`, `/` with more than two arguments chain left to right, so
  `(- a b c)` is `a − b − c`. You rarely need this, but it is legal.

## The quadratic formula

The simpler one I asked for after the big equation looked ridiculous.

```text
        −b + √(b² − 4ac)
x  =  ────────────────────
              2a
```

```lisp
(defun quadratic-roots (a b c)
  "Real roots of ax^2 + bx + c = 0, or NIL if there are none."
  (let ((discriminant (- (* b b) (* 4 a c))))
    (if (minusp discriminant)
        nil
        (list (/ (+ (- b) (sqrt discriminant)) (* 2 a))
              (/ (- (- b) (sqrt discriminant)) (* 2 a))))))
```

```lisp
(quadratic-roots 1 -5 6)   ; (3.0 2.0)
(quadratic-roots 1 0 1)    ; NIL  -- discriminant is -4
```

Trace `1 -5 6`: discriminant is `25 − 24 = 1`, `(- b)` is `5`, so the roots are
`(5+1)/2 = 3` and `(5−1)/2 = 2`.

The roots come back as floats because `sqrt` returns a float even for perfect
squares. If you need exact rationals, use `(isqrt n)` for integer square roots.

Three things this exercise teaches:

1. **`let` for a shared sub-expression.** The discriminant is computed once, not
   four times.
2. **`if` guards the domain.** A negative discriminant has no real roots.
3. **`list` builds the result.** A function returns one value; to return two,
   return a list.

The version I was first shown negated the square root and then subtracted, which
happens to give the right numbers in the wrong order. See
[05-mistakes.md](05-mistakes.md#17-the-ais-code-can-be-wrong-too).

## Try it

`exercises/06-math-equation.lisp` has both functions, worked traces, and a few
test calls.

```sh
sbcl --script exercises/06-math-equation.lisp
```
