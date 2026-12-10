;;; 00 · Hello, Lisp
;;; Run with: sbcl --script exercises/00-hello.lisp
;;;
;;; The very first file. Everything here was in s-expression/main.lisp and it
;;; did not run. The fixes are marked FIX.

;;; --- expressions are lists ------------------------------------------------

(+ 2 3)                       ; a form. In a script, this value is discarded.

(print (+ 2 3))               ; 5 -- print is what makes it visible
(prin1 "no line text")        ; prin1 prints machine-readable, no newline
(terpri)                      ; just a newline

;;; --- globals and locals ---------------------------------------------------

(defparameter name "Atnatewos")   ; global, by convention *earmuffs*
(format t "This is ~a. Say hello to him.~%" name)

;; FIX: (let local_name "locallae") was missing the binding list.
;; let wants a list of (name value) pairs.
(let ((local-name "locallae"))
  (print local-name))             ; local-name only exists inside the let

;;; --- what actually printed -----------------------------------------------

(format t "~%Two things to notice:~%")
(format t "1. The REPL echoes every form. A script does not.~%")
(format t "2. ~~a inserts a value; ~~% ends the line.~~%~%")
