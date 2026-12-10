;;; 06 · The math equation
;;; Run with: sbcl --script exercises/06-math-equation.lisp
;;;
;;; The exercise that started the whole repo. Prefix notation makes the tree
;;; visible, so the parens are not a style choice, they are the structure.

;;; --- the big one ---------------------------------------------------------
;;;
;;;   (a+b)^2 * sqrt(c^2 + d^2)     log(g*h / (i+j))     |          l*m |
;;;   -------------------------  +  ----------------  -  | k  -  ------- |
;;;            e - f                                    |          n    |
;;;
;;; build it from the inside out:
;;;   (expt (+ a b) 2)
;;;   (sqrt (+ (expt c 2) (expt d 2)))
;;;   (/ (* <those two>) (- e f))
;;;   (log (/ (* g h) (+ i j)))
;;;   (abs (- k (/ (* l m) n)))
;;; and the top level is (- (+ fraction log) abs)

(defun math-equation (a b c d e f g h i j k l m n)
  (- (+ (/ (* (expt (+ a b) 2)
              (sqrt (+ (expt c 2) (expt d 2))))
           (- e f))
        (log (/ (* g h) (+ i j))))
     (abs (- k (/ (* l m) n)))))

;; Pick numbers that keep the domains legal:
;;   e - f must not be 0
;;   i + j must not be 0
;;   g * h / (i + j) must be > 0, because log wants a positive argument
;;   n must not be 0
(format t "math-equation   => ~a~%"
        (math-equation 1 2 3 4 10 1 2 3 4 5 7 2 3 2))

;;; --- the quadratic formula ----------------------------------------------
;;;
;;;   x = (-b +/- sqrt(b^2 - 4ac)) / 2a
;;;
;;; let computes the discriminant once; if guards the domain; list returns two
;;; values as one value.

(defun quadratic-roots (a b c)
  "Real roots of ax^2 + bx + c = 0, or NIL if there are none."
  (let ((discriminant (- (* b b) (* 4 a c))))
    (if (minusp discriminant)
        nil
        (list (/ (+ (- b) (sqrt discriminant)) (* 2 a))
              (/ (- (- b) (sqrt discriminant)) (* 2 a))))))

(format t "roots 1 -5 6    => ~a  (x^2 - 5x + 6 = 0)~%"
        (quadratic-roots 1 -5 6))
(format t "roots 1 0 1     => ~a  (x^2 + 1 = 0, no real roots)~%"
        (quadratic-roots 1 0 1))

;;; --- trace, by hand -----------------------------------------------------
;;; 1 -5 6:  discriminant = 25 - 24 = 1
;;;          (- b) = 5
;;;          (5 + 1) / 2 = 3
;;;          (5 - 1) / 2 = 2
;;; So the roots are 3 and 2. Check that the order matches the +/- sign.

;;; --- the same idea without expt -----------------------------------------
;;; (* x x) is often clearer than (expt x 2), and works for any numeric type.

(defun quadratic-roots-2 (a b c)
  (let ((disc (- (* b b) (* 4 a c))))
    (if (minusp disc)
        nil
        (let ((root (sqrt disc)))
          (list (/ (+ (- b) root) (* 2 a))
                (/ (- (- b) root) (* 2 a)))))))

(format t "roots (v2)      => ~a~%" (quadratic-roots-2 1 -5 6))
