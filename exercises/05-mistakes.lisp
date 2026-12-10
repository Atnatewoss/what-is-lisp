;;; 05 · Break things on purpose
;;; Run with: sbcl --script exercises/05-mistakes.lisp
;;;
;;; Every broken form is commented out, because an uncaught error stops a
;;; script. The live demos at the bottom catch the error and print it, so you
;;; can see the real message next to the explanation.

;;; --- 1. parens mean call --------------------------------------------------
;;; A string, a number, nil, and a variable's value are not functions.

;; (("can't get your license"))   ; error: "..." is not a function
;; ((nil))                        ; error: NIL is not a function
;; ((cons 1 '(2 4 5)))            ; error: (1 2 4 5) is not a function
;; ((second_element))             ; error: the function SECOND_ELEMENT is undefined

;; correct:
(print "can't get your license")
(print nil)
(print (cons 1 '(2 4 5)))

;;; --- 2. unquoted list literals -------------------------------------------
;;; (1 2 3) in code position means "call the function 1".

;; (second-elt (1 2 3 4))         ; error: the function 1 is undefined
(print (list 1 2 3 4))           ; if you really want a list from values
;; (print '(1 2 3 4))            ; the usual way: quote the literal

;;; --- 3. car twice --------------------------------------------------------
;;; To get element n: cdr down to it, then car.

;; (car (car '(1 2 3 4)))         ; error: 1 is not of type LIST
(print (car (cdr '(1 2 3 4))))

;;; --- 4. a variable used as a function ------------------------------------

;; (let ((lst '(1 2 3))) (car (lst)))   ; error: the function LST is undefined

;;; --- 5. defparameters does not exist -------------------------------------

;; (defparameters sum 10)         ; error: undefined function DEFPARAMETERS

;;; --- 6. let binding shape -------------------------------------------------
;;; One list of bindings, one list per (name value) pair.

;; (let (x 10) x)                 ; error: bogus bindings, or x bound to nil
;; (let ((x 10) (y 20)) (+ x y))  ; correct

;;; --- 7. defparameter inside a function -----------------------------------
;;; SBCL warns: it redefines a global on every call.

;; (defun bad (lst)
;;   (defparameter tmp (car lst))   ; warning at compile time
;;   tmp)

;;; --- 8. print is not format ----------------------------------------------

;; (print "The sum is: ~a" 10)    ; error: print takes one argument
(format t "The sum is: ~a~%" 10)

;;; --- 9. conflation: "no second element" vs "second element is nil" -------

(defun naive-second (lst)
  (let ((second (car (cdr lst))))
    (if second second :no-second-element)))

(format t "naive  '(a nil c) => ~a  (wrong: there IS a second element)~%"
        (naive-second '(a nil c)))

(defun precise-second (lst)
  (if (cdr lst)
      (car (cdr lst))
      :no-second-element))

(format t "precise '(a nil c) => ~a~%" (precise-second '(a nil c)))

;;; --- 10. do throws the value away ----------------------------------------

(format t "do      => ~a~%" (loop for x in '(1 2 3) do (* x 2)))
(format t "collect => ~a~%" (loop for x in '(1 2 3) collect (* x 2)))

;;; --- 11. boundary holes in cond -----------------------------------------
;;; This version returns NIL for 18 and 75.

(defun holey (age)
  (cond ((< age 18)  "young")
        ((and (> age 18) (< age 75)) "middle")
        ((> age 75)  "old")))

(format t "holey 18 => ~a  (the boundary fell through)~%" (holey 18))

;;; --- live demos: catch the error and print it ----------------------------
;;; handler-case is the "try/catch" of Common Lisp. One line is enough here.

(defun show-error (label thunk)
  (format t "~a~%  => " label)
  (handler-case (format t "~s~%" (funcall thunk))
    (error (e) (format t "ERROR: ~a~%" e))))

(format t "~%--- caught at runtime ---~%")
;; A global, so SBCL cannot compile-time-prove the type and warn us.
(defparameter *not-a-list* "str")
(show-error "(car *not-a-list*)" (lambda () (car *not-a-list*)))
(show-error "(funcall nil)"      (lambda () (funcall nil)))
(show-error "(aref #(1 2) 9)"    (lambda () (aref #(1 2) 9)))
(show-error "(/ 1 0)"            (lambda () (/ 1 0)))
