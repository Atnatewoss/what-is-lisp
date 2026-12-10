;;; 04 · Loops
;;; Run with: sbcl --script exercises/04-loops.lisp

;;; --- the three tools, side by side ---------------------------------------

(format t "~%dotimes (counted, returns nil):~%")
(dotimes (i 5)
  (format t "  i = ~a~%" i))

(format t "~%dolist (for each, returns nil):~%")
(dolist (x '(1 2 3))
  (format t "  x = ~a~%" x))

(format t "~%loop (the general one):~%")
(loop for i from 0 below 5 do (format t "  ~a" i))
(terpri)

;;; --- do discards, collect returns ----------------------------------------
;;; My first double-list used `do` and extra parens around the whole body:
;;;
;;;   (defun double-list (lst)
;;;     (
;;;      (loop for x in lst do (* x 2))))
;;;
;;; Two bugs. The `(` after the body made it "call the result of the loop",
;;; and `do` throws the value away. collect is the fix.

(defun double-list (lst)
  (loop for x in lst collect (* x 2)))

(format t "~%double-list     => ~a~%" (double-list '(1 2 3)))

(format t "do   returns    => ~a~%" (loop for x in '(1 2 3) do (* x 2)))
(format t "collect returns => ~a~%" (loop for x in '(1 2 3) collect (* x 2)))

;;; --- 1. squares ---------------------------------------------------------

(defun squares (n)
  (loop for i from 1 to n collect (* i i)))

(format t "squares 5       => ~a~%" (squares 5))

;;; --- 2. evens -----------------------------------------------------------
;;; when ... collect is a filter.

(defun evens (lst)
  (loop for n in lst when (evenp n) collect n))

(format t "evens           => ~a~%" (evens '(1 2 3 4 5 6)))

;;; --- 3. sum-list --------------------------------------------------------

(defun sum-list (lst)
  (loop for n in lst sum n))

(format t "sum-list        => ~a~%" (sum-list '(1 2 3 4 5)))

;;; --- 4. count-big -------------------------------------------------------

(defun count-big (lst)
  (loop for n in lst count (> n 100)))

(format t "count-big       => ~a~%" (count-big '(50 200 150 20 400)))

;;; --- 5. loops are not return-last-value ---------------------------------
;;; A function returns its last expression. A loop returns its accumulator or
;;; nil. These two look similar and behave differently.

(defun last-value (x)
  (loop for i from 1 to 3 do (+ x i)))   ; returns NIL, not a number

(format t "loop as last body form => ~a~%" (last-value 10))
