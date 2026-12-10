;;; 01 · Functions
;;; Run with: sbcl --script exercises/01-functions.lisp
;;;
;;; My attempts are kept as comments; the working versions follow them.

;;; --- 1. add-three --------------------------------------------------------
;;; first attempt: (defun add-three (n) (+ n 3)) -- correct on the first go

(defun add-three (n)
  (+ n 3))

(format t "add-three 7     => ~a~%" (add-three 7))

;;; --- 2. add-nums ---------------------------------------------------------
;;; My original version was correct, just styled oddly:
;;;
;;;   (defun addNums (num1 num2)
;;;       (+ num1 num2)
;;;     )
;;;
;;; Nothing wrong with it. The only nits were the dangling paren and camelCase.
;;; Lisp convention is kebab-case and lowercase -- and `addNums` and `add-nums`
;;; are genuinely different symbols in Lisp, unlike JS identifiers.

(defun add-nums (num1 num2)
  (+ num1 num2))

(format t "add-nums 2 4    => ~a~%" (add-nums 2 4))

;;; --- 3. greet ------------------------------------------------------------
;;; Only the last body form is the return value. The print before it runs for
;;; its side effect and its value is discarded.

(defun greet (who)
  (format t "starting...~%")           ; side effect
  (format t "Hello, ~a~%" who)         ; side effect
  'greeted)                            ; this is what the function returns

(format t "greet returns   => ~a~%" (greet "Atnatewos"))

;;; --- 4. no return keyword -----------------------------------------------
;;; Three forms in the body, only the last is returned.

(defun demo (x)
  (+ x 1)      ; computed, discarded
  (* x 2)      ; computed, discarded
  (+ x 10))    ; returned

(format t "demo 5          => ~a~% (the earlier forms are thrown away)~%"
        (demo 5))

;;; --- 5. let vs defparameter ---------------------------------------------
;;; My swap-first-two used defparameter inside the function body, which SBCL
;;; warns about: it redefines a global every call. `let` makes them local.
;;
;;;   (defun swap-first-two (lst)
;;;     (defparameter first-num (car lst))       ; <- warning
;;;     (defparameter second-num (car (cdr lst)))
;;;     (cons second-num (cons first-num (cdr (cdr lst)))))

(defun swap-first-two (lst)
  (let ((first-num  (car lst))
        (second-num (cadr lst)))
    (cons second-num (cons first-num (cddr lst)))))

(format t "swap-first-two  => ~a~%" (swap-first-two '(1 2 3 4)))

;;; --- 6. the same thing with no temporaries at all ------------------------
;;; let is the default for named temps, but sometimes inlining is clearer.
;;; cddr = (cdr (cdr x)), cadr = (car (cdr x)).

(defun swap-first-two-inline (lst)
  (cons (cadr lst)
        (cons (car lst) (cddr lst))))

(format t "inline version  => ~a~%" (swap-first-two-inline '(1 2 3 4)))
