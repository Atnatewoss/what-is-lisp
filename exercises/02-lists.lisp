;;; 02 · Lists, conses, and vectors
;;; Run with: sbcl --script exercises/02-lists.lisp
;;;
;;; The exercises that finally made cons click. My attempts are in comments.

;;; --- the prediction quiz -------------------------------------------------
;;; Answer first, then check with the prints at the bottom.
;;;
;;;   (cons 'a 'b)        ; (A . B)   cdr is an atom -> dotted
;;;   (cons 'a '(b))      ; (A B)     cdr is a list -> flat
;;;   (cons 'a nil)       ; (A)       cdr is the empty list -> flat, nil vanishes
;;;   (car '(a . b))      ; A         left slot
;;;   (cdr '(a . b))      ; B         right slot
;;;   (cdr '(5))          ; NIL       (5) is (5 . nil)
;;;   (car nil)           ; NIL       safe, no error

;;; --- 1. warm up: pure car/cdr -------------------------------------------
;;; second element = car of cdr
;;
;;; My first attempts, in order, all wrong:
;;;
;;;   (car '(car '(list)))       quoted the code, so it returned the symbol CAR
;;;   (car (car (lst)))          (lst) calls a function named lst; also car twice
;;;   (car (car lst))            runs, but (car 1) -> 1 is not of type LIST
;;;
;;; The error message "The value 1 is not of type LIST" was telling me the
;;; inner car returned a number that the outer car then choked on.

(defun second-elt (lst)
  (car (cdr lst)))

(defun third-elt (lst)
  ;; cdr down to it, then car: (1 2 3 4) -> (2 3 4) -> (3 4) -> 3
  (car (cdr (cdr lst))))

(format t "second-elt      => ~a~%" (second-elt '(1 2 3 4)))
(format t "third-elt       => ~a~%" (third-elt  '(1 2 3 4)))

;;; --- 2. prepend-all: put an element on the front twice -------------------
;;; (7 1 2 3 4) -> (7 7 1 2 3 4). My first version was right.

(defun prepend-all (elt lst)
  (cons elt (cons elt lst)))

(format t "prepend-all     => ~a~%" (prepend-all 7 '(1 2 3 4)))

;;; --- 3. swap-first-two ---------------------------------------------------
;;; See exercises/01-functions.lisp for the let-vs-defparameter version.
;;; Rebuilt from pieces: second, then first, then the rest.

(defun swap-first-two (lst)
  (let ((first-num  (car lst))
        (second-num (cadr lst)))
    (cons second-num (cons first-num (cddr lst)))))

(format t "swap-first-two  => ~a~%" (swap-first-two '(1 2 3 4)))

;;; --- 4. has-two-or-more: a predicate ------------------------------------
;;; My attempt used four slots in an if, the word `else`, and ("t") for the
;;; value -- three separate bugs, all covered in 05-mistakes.md.
;;
;;;   (if (cdr lst)
;;;       (car (cdr lst))     ; returned an element instead of t
;;;       ("t")               ; parens around a string = a call
;;;       else (nil))         ; four forms, and `else` is not a keyword

(defun has-two-or-more (lst)
  (if (cdr lst)
      t
      nil))

;;; Equivalent, and shorter: a non-nil value is already true.
;;;
;;;   (and (cdr lst) t)
;;;   (not (null (cdr lst)))

(format t "has-two-or-more => ~a ~a ~a~%"
        (has-two-or-more '(a b))
        (has-two-or-more '(a))
        (has-two-or-more '()))

;;; --- 5. first-is-nil ----------------------------------------------------

(defun first-is-nil (lst)
  (null (car lst)))

(format t "first-is-nil    => ~a ~a~%"
        (first-is-nil '(nil 2))
        (first-is-nil '(1 2)))

;;; --- 6. my-second-or-zero ------------------------------------------------
;;; My attempt:
;;;
;;;   (let (second_element (car (cdr lst)))    ; two bindings, not one pair
;;;     (if second_element (second_element) 0)) ; (second_element) is a call
;;
;;; And even with the parens fixed, testing the *element* cannot tell
;;; "no second element" from "the second element is nil". Testing (cdr lst)
;;; answers "does a rest exist?" instead.

(defun my-second-or-zero (lst)
  (if (cdr lst)
      (car (cdr lst))
      0))

(format t "my-second-or-zero => ~a ~a ~a~%"
        (my-second-or-zero '(1 2 3 4))
        (my-second-or-zero '(5))
        (my-second-or-zero '()))

;;; The subtlety, demonstrated: (a nil c) HAS a second element, and it is nil.
(format t "second of (a nil c) => ~a~%" (my-second-or-zero '(a nil c)))

;;; --- vectors -------------------------------------------------------------
;;; 1-D, fixed size, O(1) access. Strings are vectors of characters underneath.

(defparameter v (vector 10 20 30))

(format t "vector access   => ~a (aref is O(1), nth on a list is O(n))~%"
        (aref v 1))

(setf (aref v 1) 99)
(format t "after setf      => ~a~%" v)

;; lists, vectors and strings are all "sequences"
(format t "elt works on both => ~a ~a~%"
        (elt '(a b c) 1)
        (elt #(a b c) 1))
