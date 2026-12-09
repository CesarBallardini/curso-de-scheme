; fuentes: CA-7.40, CA-5.23, ML-6.81, UCO13-P3-E12
;;; propuesto
; Las cuatro partes devuelven funciones. cuadrado y sucesor ya están
; escritas.
; A. suma-de-funciones: recibe una lista de funciones de números y
;    devuelve la función que en x vale la suma de sus valores en x.
; B. promediadas: recibe dos funciones de números f y g, y devuelve la
;    función que en x vale el promedio de f(x) y g(x).
; C. elevada: recibe una operación de dos argumentos op y devuelve la
;    función que recibe dos funciones f y g, y da la función que en x
;    vale (op (f x) (g x)).
; D. cociente-de y producto-de, las del ejemplo
;    5-5-a-nivel-de-funciones, definidas con elevada y sin lambda.
; ((suma-de-funciones (list abs - cuadrado)) -3)   ; ⇒ 15
; ((promediadas cuadrado sucesor) 3)               ; ⇒ 13/2
; (((elevada max) cuadrado sucesor) 3)             ; ⇒ 9
; ((cociente-de cuadrado sucesor) 3)               ; ⇒ 9/4

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  ...)

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (promediadas f g)
  ...)

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  ...)

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define cociente-de
  ...)

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define producto-de
  ...)
;;; solucion
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; Los valores de todas en x, sumados.
; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (lambda (x) (apply + (map (lambda (f) (f x)) fs))))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (promediadas f g)
  (lambda (x) (/ (+ (f x) (g x)) 2)))

; Dos lambdas, una por cada espera: primero las dos funciones, después
; el argumento.
; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define cociente-de (elevada /))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define producto-de (elevada *))
;;; alternativa desde-elevada
; Las cuatro salen de elevada. La suma de una lista de funciones suma la
; primera con la suma de las demás, y la de ninguna vale 0 en todas
; partes. El promedio es la suma elevada, dividida por 2 después.
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (if (null? fs)
      (lambda (x) 0)
      ((elevada +) (car fs) (suma-de-funciones (cdr fs)))))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (promediadas f g)
  (componer (seccion-derecha / 2) ((elevada +) f g)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define cociente-de (elevada /))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define producto-de (elevada *))
;;; pruebas
(probar "A: tres funciones" ((suma-de-funciones (list abs - cuadrado)) -3) 15)
(probar "A: una sola" ((suma-de-funciones (list sucesor)) 9) 10)
(probar "A: ninguna vale 0" ((suma-de-funciones '()) 7) 0)
(probar "A: sobre listas" ((suma-de-funciones (list length length car)) '(5 1)) 9)
(probar "A: dos a la vez"
        (let ((f (suma-de-funciones (list abs -))) (g (suma-de-funciones (list cuadrado cuadrado))))
          (list (f -2) (g -2)))
        '(4 8))

(probar "B: el ejemplo" ((promediadas cuadrado sucesor) 3) 13/2)
(probar "B: se anulan" ((promediadas abs -) 5) 0)
(probar "B: sobre una lista" ((promediadas car cadr) '(3 4)) 7/2)
(probar "B: dos a la vez"
        (let ((f (promediadas abs -)) (g (promediadas cuadrado (lambda (x) 0))))
          (list (f -6) (g -6)))
        '(6 18))

(probar "C: el máximo" (((elevada max) cuadrado sucesor) 3) 9)
(probar "C: la suma" (((elevada +) abs -) -4) 8)
(probar "C: la resta" (((elevada -) cuadrado sucesor) 4) 11)
(probar "C: no solo números" (((elevada list) car cdr) '(1 2)) '(1 (2)))
(probar "C: dos operaciones a la vez"
        (let ((sumada (elevada +)) (restada (elevada -)))
          (list ((sumada abs -) -2) ((restada abs -) -2)))
        '(4 0))
(probar "C: dos funciones de la misma operación a la vez"
        (let ((f ((elevada *) abs sucesor)) (g ((elevada *) sucesor sucesor)))
          (list (f 2) (g 2)))
        '(6 9))

(probar "D: el cociente" ((cociente-de cuadrado sucesor) 3) 9/4)
(probar "D: el promedio del ejemplo"
        ((cociente-de (lambda (l) (apply + l)) length) '(4 8 9))
        7)
(probar "D: el producto" ((producto-de - sucesor) 3) -12)
(probar "D: el producto sobre listas" ((producto-de car cadr) '(3 5)) 15)
(probar-error "D: dividir por cero" ((cociente-de abs cuadrado) 0))
