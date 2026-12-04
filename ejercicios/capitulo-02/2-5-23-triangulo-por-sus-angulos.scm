; fuentes: UCO-P2-E8
;;; propuesto
; tipo-por-angulos: recibe los tres vértices de un triángulo, como pares
; (x . y), y devuelve rectangulo, acutangulo, obtusangulo o degenerado (los
; tres puntos alineados). Sin ángulos ni trigonometría: con el lado mayor
; c, el triángulo es rectángulo si c² = a² + b², obtusángulo si c² es
; mayor y acutángulo si es menor (el teorema del coseno). Los puntos están
; alineados si (q - p) × (r - p) = 0, con el × del ejercicio 2-5-20.
; (tipo-por-angulos '(0 . 0) '(4 . 0) '(0 . 3)) ; ⇒ rectangulo

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (lado-al-cuadrado p q)
  ...)

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> booleano
(define (alineados? p q r)
  ...)

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> simbolo
(define (tipo-por-angulos p q r)
  ...)
;;; solucion
; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (lado-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> booleano
(define (alineados? p q r)
  (= (- (* (- (car q) (car p)) (- (cdr r) (cdr p)))
        (* (- (cdr q) (cdr p)) (- (car r) (car p))))
     0))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> simbolo
(define (tipo-por-angulos p q r)
  (let* ((a (lado-al-cuadrado p q))
         (b (lado-al-cuadrado q r))
         (c (lado-al-cuadrado r p))
         (mayor (max a b c))
         (otros (- (+ a b c) mayor)))
    (cond ((alineados? p q r) 'degenerado)
          ((= mayor otros) 'rectangulo)
          ((> mayor otros) 'obtusangulo)
          (else 'acutangulo))))
;;; pruebas
(probar "(tipo-por-angulos '(0 . 0) '(4 . 0) '(0 . 3))" (tipo-por-angulos '(0 . 0) '(4 . 0) '(0 . 3)) 'rectangulo)
(probar "rectángulo, con el ángulo recto en otro vértice" (tipo-por-angulos '(1 . 1) '(4 . 5) '(1 . 5)) 'rectangulo)
(probar "acutángulo" (tipo-por-angulos '(0 . 0) '(4 . 0) '(2 . 3)) 'acutangulo)
(probar "equilátero aproximado, acutángulo" (tipo-por-angulos '(0 . 0) '(2 . 0) '(1 . 17/10)) 'acutangulo)
(probar "obtusángulo" (tipo-por-angulos '(0 . 0) '(4 . 0) '(5 . 1)) 'obtusangulo)
(probar "degenerado" (tipo-por-angulos '(0 . 0) '(1 . 1) '(3 . 3)) 'degenerado)
(probar "degenerado, con dos puntos iguales" (tipo-por-angulos '(2 . 2) '(2 . 2) '(5 . 1)) 'degenerado)
(probar "(lado-al-cuadrado '(1 . 1) '(4 . 5))" (lado-al-cuadrado '(1 . 1) '(4 . 5)) 25)
(probar "(alineados? '(0 . 1) '(1 . 3) '(2 . 5))" (alineados? '(0 . 1) '(1 . 3) '(2 . 5)) #t)
