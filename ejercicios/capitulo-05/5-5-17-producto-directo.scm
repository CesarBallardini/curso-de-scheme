; fuentes: ML-6.68, ML-6.69, ML-6.70, ML-6.71
;;; propuesto
; componer y construccion, de la sección 5.5, ya están escritas. Un par,
; aquí, es una lista de dos elementos, como los resultados de una
; construcción de dos funciones.
; A. producto-directo: recibe dos funciones f y g, y devuelve la función
;    que lleva la lista (x y) a la lista (f(x) g(y)). Con construccion,
;    componer, car y cadr, sin lambda.
; B. par-diagonal: la lista de dos elementos iguales a x.
; C. construccion-de-dos: la construcción de dos funciones, escrita con
;    producto-directo y par-diagonal, sin lambda.
; ((producto-directo abs -) '(-3 4))       ; ⇒ (3 -4)
; (par-diagonal 5)                         ; ⇒ (5 5)
; ((construccion-de-dos abs -) -3)         ; ⇒ (3 3)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a -> c) (b -> d) -> ((lista a b) -> (lista c d))
(define (producto-directo f g)
  ...)

; firma: a -> (lista a a)
(define (par-diagonal x)
  ...)

; firma: (a -> b) (a -> c) -> (a -> (lista b c))
(define (construccion-de-dos f g)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; La construcción de dos funciones del par: f después de car, y g
; después de cadr.
; firma: (a -> c) (b -> d) -> ((lista a b) -> (lista c d))
(define (producto-directo f g)
  (construccion (componer f car) (componer g cadr)))

; firma: a -> (lista a a)
(define (par-diagonal x)
  (list x x))

; Primero x se duplica, y después cada copia va a una función.
; firma: (a -> b) (a -> c) -> (a -> (lista b c))
(define (construccion-de-dos f g)
  (componer (producto-directo f g) par-diagonal))
;;; alternativa nombrando-el-par
; producto-directo nombra el par que recibe y arma la lista con list.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a -> c) (b -> d) -> ((lista a b) -> (lista c d))
(define (producto-directo f g)
  (lambda (par)
    (list (f (car par)) (g (cadr par)))))

; firma: a -> (lista a a)
(define (par-diagonal x)
  (list x x))

; firma: (a -> b) (a -> c) -> (a -> (lista b c))
(define (construccion-de-dos f g)
  (lambda (x) ((producto-directo f g) (par-diagonal x))))
;;; pruebas
(probar "A: el ejemplo" ((producto-directo abs -) '(-3 4)) '(3 -4))
(probar "A: listas en el par" ((producto-directo car length) '((a b) (c d e))) '(a 3))
(probar "A: tipos distintos"
        ((producto-directo (lambda (n) (+ n 1)) (lambda (s) (string-append s "!"))) '(1 "hola"))
        '(2 "hola!"))
(probar "A: dos productos a la vez"
        (let ((p (producto-directo abs abs)) (q (producto-directo - -)))
          (list (p '(-1 2)) (q '(-1 2))))
        '((1 2) (1 -2)))
(probar "A: dos productos compuestos"
        ((componer (producto-directo (lambda (n) (+ n 1)) (lambda (n) (+ n 1)))
                   (producto-directo (lambda (n) (* n n)) -))
         '(3 4))
        '(10 -3))
(probar-error "A: dos argumentos sueltos en lugar de un par" ((producto-directo abs -) 3 4))

(probar "B: un número" (par-diagonal 5) '(5 5))
(probar "B: una lista" (par-diagonal '(a)) '((a) (a)))
(probar "B: una cadena" (par-diagonal "sol") '("sol" "sol"))

(probar "C: el ejemplo" ((construccion-de-dos abs -) -3) '(3 3))
(probar "C: selectores" ((construccion-de-dos car cdr) '(a b)) '(a (b)))
(probar "C: igual a la construcción"
        ((construccion-de-dos length reverse) '(1 2 3))
        ((construccion length reverse) '(1 2 3)))
(probar "C: dos a la vez"
        (let ((f (construccion-de-dos abs -)) (g (construccion-de-dos - abs)))
          (list (f 7) (g 7)))
        '((7 -7) (-7 7)))
