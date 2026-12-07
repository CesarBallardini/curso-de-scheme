; fuentes: TSPL-3.4-ej2, TSPL-3.4-ej3, TSPL-3.4.1
;;; propuesto
; Cada función recibe, además de sus datos, lo que hay que hacer con el
; resultado: un procedimiento al que se le entregan los valores.
;
; A. car-y-cdr: el valor de aplicar receptor al car y al cdr de p.
; (car-y-cdr '(a b c) list) ; ⇒ (a (b c))
;
; B. division-entera: si y no es 0, el valor de aplicar exito al cociente
;    y al resto de dividir x por y; si y es 0, el de aplicar fracaso a x.
; (division-entera 17 5 list (lambda (x) 'no)) ; ⇒ (3 2)
;
; C. reciproco: si n no es 0, el valor de aplicar exito a 1/n; si es 0,
;    el de aplicar fracaso, sin argumentos.
; (reciproco 4 list (lambda () 'no)) ; ⇒ (1/4)

; firma: (par-de a b) (a b -> c) -> c
(define (car-y-cdr p receptor)
  ...)

; firma: entero entero (entero entero -> a) (entero -> a) -> a
(define (division-entera x y exito fracaso)
  ...)

; firma: numero (numero -> a) (-> a) -> a
(define (reciproco n exito fracaso)
  ...)
;;; solucion
; firma: (par-de a b) (a b -> c) -> c
(define (car-y-cdr p receptor)
  (receptor (car p) (cdr p)))

; firma: entero entero (entero entero -> a) (entero -> a) -> a
(define (division-entera x y exito fracaso)
  (if (= y 0)
      (fracaso x)
      (exito (quotient x y) (remainder x y))))

; firma: numero (numero -> a) (-> a) -> a
(define (reciproco n exito fracaso)
  (if (= n 0)
      (fracaso)
      (exito (/ 1 n))))
;;; alternativa con-let
; firma: (par-de a b) (a b -> c) -> c
(define (car-y-cdr p receptor)
  (receptor (car p) (cdr p)))

; El resto, a partir del cociente: lo que le falta a q * y para llegar a x.
; firma: entero entero (entero entero -> a) (entero -> a) -> a
(define (division-entera x y exito fracaso)
  (if (= y 0)
      (fracaso x)
      (let ((q (quotient x y)))
        (exito q (- x (* q y))))))

; firma: numero (numero -> a) (-> a) -> a
(define (reciproco n exito fracaso)
  (cond ((= n 0) (fracaso))
        (else (exito (/ 1 n)))))
;;; pruebas
(probar "A: con list" (car-y-cdr '(a b c) list) '(a (b c)))
(probar "A: con cons, el par otra vez" (car-y-cdr '(a b c) cons) '(a b c))
(probar "A: con una lambda que da vuelta" (car-y-cdr '(a b c) (lambda (x y) (list y x))) '((b c) a))
(probar "A: con memv" (car-y-cdr '(a b c a d) memv) '(a d))
(probar "A: un par con punto y +" (car-y-cdr '(4 . 5) +) 9)
(probar "B: con list" (division-entera 17 5 list (lambda (x) 'no)) '(3 2))
(probar "B: exacta" (division-entera 12 4 list (lambda (x) 'no)) '(3 0))
(probar "B: el éxito decide qué hacer" (division-entera 17 5 (lambda (q r) (+ (* q 5) r)) (lambda (x) 'no)) 17)
(probar "B: un dividendo negativo" (division-entera -7 2 list (lambda (x) 'no)) '(-3 -1))
(probar "B: por cero, fracaso con el dividendo" (division-entera 9 0 list (lambda (x) (list 'sin-cociente x))) '(sin-cociente 9))
(probar-error "B: fracaso recibe un argumento" (division-entera 9 0 list (lambda () 'no)))
(probar "B: con divisor no nulo, fracaso no se llama" (division-entera 9 2 list (lambda (x) (car '()))) '(4 1))
(probar "C: el recíproco de 4" (reciproco 4 (lambda (r) r) (lambda () 'sin-reciproco)) 1/4)
(probar "C: el de un racional" (reciproco -2/3 list (lambda () 'sin-reciproco)) '(-3/2))
(probar "C: el de 0" (reciproco 0 (lambda (r) r) (lambda () 'sin-reciproco)) 'sin-reciproco)
(probar "C: con 0, exito no se llama" (reciproco 0 (lambda (r) (car '())) (lambda () 'nada)) 'nada)
(probar "C: el éxito puede seguir con otro recíproco"
        (reciproco 5 (lambda (r) (reciproco r (lambda (s) s) (lambda () 0))) (lambda () 0))
        5)
