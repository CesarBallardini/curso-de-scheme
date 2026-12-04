; fuentes: ML-1-ej5, TFP-ej-fib-ecuaciones
; Por casos: una ecuación con su condición para cada parte del dominio.
;
;   |x - y| = x - y   si x >= y
;   |x - y| = y - x   si x < y

; firma: numero numero -> numero
(define (diferencia-absoluta x y)
  (cond ((>= x y) (- x y))
        (else (- y x))))

(diferencia-absoluta 8 3)                      ; ⇒ 5
(diferencia-absoluta 3 8)                      ; ⇒ 5
(diferencia-absoluta 4 4)                      ; ⇒ 0
(diferencia-absoluta -2 3/2)                   ; ⇒ 7/2

; Con condiciones que se tocan: x = y cumple las dos, y las dos ecuaciones
; dan 0. El cond toma la primera que se cumple.
(define (diferencia-absoluta-con-dos-condiciones x y)
  (cond ((>= x y) (- x y))
        ((<= x y) (- y x))))

(diferencia-absoluta-con-dos-condiciones 4 4)  ; ⇒ 0
(diferencia-absoluta-con-dos-condiciones 3 8)  ; ⇒ 5

; Con dos casos, el if alcanza.
(define (diferencia-absoluta-con-if x y)
  (if (>= x y)
      (- x y)
      (- y x)))

(diferencia-absoluta-con-if 3 8)               ; ⇒ 5

; Por composición, con abs de R5RS: los casos quedan adentro de abs.
(define (diferencia-absoluta-con-abs x y)
  (abs (- x y)))

(diferencia-absoluta-con-abs 3 8)              ; ⇒ 5
(map (lambda (par) (= (diferencia-absoluta (car par) (cdr par))
                      (diferencia-absoluta-con-abs (car par) (cdr par))))
     '((8 . 3) (3 . 8) (4 . 4) (-2 . 3/2)))    ; ⇒ (#t #t #t #t)
