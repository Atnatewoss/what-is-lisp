;;; 03 · Conditionals
;;; Run with: sbcl --script exercises/03-conditionals.lisp

;;; --- 1. sign: cond with a default ---------------------------------------
;;; The final (t ...) clause is the idiomatic else. There is no `else` keyword.

(defun sign (n)
  (cond ((< n 0) 'negative)
        ((= n 0) 'zero)
        (t       'positive)))

(format t "sign -3 0 7    => ~a ~a ~a~%"
        (sign -3) (sign 0) (sign 7))

;;; --- 2. classify: more branches -----------------------------------------
;;; Later clauses only test what is still possible.

(defun classify (n)
  (cond ((not (numberp n)) 'not-a-number)
        ((< n 0)           'negative)
        ((= n 0)           'zero)
        ((< n 10)          'small-positive)
        (t                 'big-positive)))

(format t "classify        => ~a ~a ~a ~a ~a~%"
        (classify -5) (classify 0) (classify 3) (classify 99) (classify "x"))

;;; --- 3. get-license -----------------------------------------------------
;;; My attempt had three bugs:
;;;
;;;   (cond ((< age 18) ("can't get your license, too young!"))  ; string wrapped in parens
;;;         ((and (> age 18) (< age 75)) "...")                  ; 18 and 75 fall through
;;;         ((> age 75) "..."))                                  ; no default, and unclosed defun
;;;
;;; Fixed: bare strings, boundaries covered, a (t ...) default.

(defun get-license (age)
  (cond ((< age 18)  "can't get your license, too young!")
        ((<= age 75) "can get your license, you're at the right age!")
        (t           "can't get your license, you're too old")))

(format t "underage        => ~a~%" (get-license 6))
(format t "normal age      => ~a~%" (get-license 26))
(format t "overage         => ~a~%" (get-license 106))
;;; the boundaries, which my first version returned NIL for:
(format t "exactly 18      => ~a~%" (get-license 18))
(format t "exactly 75      => ~a~%" (get-license 75))

;;; --- 4. what counts as true ---------------------------------------------
;;; Only nil is false. 0 and "" are true. () IS nil, so it is false.
;;; Labelled so you can tell '() and nil apart in the output -- they are the
;;; same object.

(dolist (pair '((zero . 0) (empty-string . "") (empty-list . ()) (nil . nil) (t . t)))
  (format t "  (if ~a ...) => ~a~%"
          (car pair)
          (if (cdr pair) "true" "false")))

;;; --- 5. when / unless ---------------------------------------------------
;;; One branch, no else. Both return nil when the test fails.

(let ((n 5))
  (when (> n 0)
    (format t "when: positive~%"))
  (unless (> n 0)
    (format t "unless: this never prints~%")))

;;; --- 6. my-second-or-zero, the precise version ---------------------------
;;; Testing the element cannot distinguish "no second element" from "the
;;; second element is nil". Testing (cdr lst) can.

(defun my-second-or-zero (lst)
  (if (cdr lst)
      (car (cdr lst))
      0))

(format t "my-second-or-zero => ~a ~a ~a~%"
        (my-second-or-zero '(1 2 3 4))
        (my-second-or-zero '(5))
        (my-second-or-zero '()))

;;; --- 7. case: dispatch on exact values ----------------------------------
;;; case has a real default keyword: otherwise (or t).

(defun number-word (n)
  (case n
    (0 'zero)
    (1 'one)
    (2 'two)
    (otherwise 'many)))

(format t "case            => ~a ~a ~a~%"
        (number-word 1) (number-word 2) (number-word 42))
