; fuentes: ML-6.94, ML-7.74, ML-7.75, DP-3.3-6
;;; propuesto
; Un plegado da solo el último valor de lo acumulado. Estas funciones
; dan todos los valores intermedios, y por eso tienen un elemento más
; que l.
; A. acumulados-izquierda: la lista inicial, (f inicial x1),
;    (f (f inicial x1) x2), ..., hasta el resultado de plegar-izquierda.
;    f recibe lo acumulado primero, como en plegar-izquierda.
; B. acumulados-derecha: la lista de los resultados de plegar-derecha
;    sobre l, sobre su cdr, sobre su cddr, ..., hasta inicial, que va
;    último. f recibe el elemento primero, como en plegar-derecha.
; C. Sin recursión, con A o con B: sumas-parciales (0, x1, x1+x2, ...),
;    productos-parciales (1, x1, x1·x2, ...) y sumas-desde-la-derecha
;    (la suma de todos, la de todos menos el primero, ..., 0).
; D. Sin recursión: puntajes-acumulados. Cada ronda de un juego de dos
;    personas es un par (a . b) con los puntos de cada una; el resultado
;    es la lista de los totales después de cada ronda, empezando por
;    (0 . 0).
; (acumulados-izquierda + 0 '(1 2 3 4))              ; ⇒ (0 1 3 6 10)
; (acumulados-derecha + 0 '(1 2 3))                  ; ⇒ (6 5 3 0)
; (productos-parciales '(2 3 4))                     ; ⇒ (1 2 6 24)
; (puntajes-acumulados '((3 . 1) (0 . 2)))           ; ⇒ ((0 . 0) (3 . 1) (3 . 3))

; firma: (b a -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-izquierda f inicial l)
  ...)

; firma: (a b -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-derecha f inicial l)
  ...)

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (sumas-parciales l)
  ...)

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (productos-parciales l)
  ...)

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (sumas-desde-la-derecha l)
  ...)

; firma: (lista-de (par-de numero numero)) -> (lista-no-vacia-de (par-de numero numero))
(define (puntajes-acumulados rondas)
  ...)
;;; solucion
; La recursión de plegar-izquierda, que además deja anotado cada valor
; de lo acumulado.
; firma: (b a -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-izquierda f inicial l)
  (if (null? l)
      (list inicial)
      (cons inicial (acumulados-izquierda f (f inicial (car l)) (cdr l)))))

; El primero de los acumulados del resto es el plegado del resto: f lo
; junta con el car.
; firma: (a b -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-derecha f inicial l)
  (if (null? l)
      (list inicial)
      (let ((del-resto (acumulados-derecha f inicial (cdr l))))
        (cons (f (car l) (car del-resto)) del-resto))))

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (sumas-parciales l)
  (acumulados-izquierda + 0 l))

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (productos-parciales l)
  (acumulados-izquierda * 1 l))

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (sumas-desde-la-derecha l)
  (acumulados-derecha + 0 l))

; Lo acumulado es el par de totales; cada ronda suma sus puntos.
; firma: (lista-de (par-de numero numero)) -> (lista-no-vacia-de (par-de numero numero))
(define (puntajes-acumulados rondas)
  (acumulados-izquierda (lambda (total ronda)
                          (cons (+ (car total) (car ronda))
                                (+ (cdr total) (cdr ronda))))
                        (cons 0 0)
                        rondas))
;;; alternativa con-plegados
; Las dos con un plegado cuyo resultado es la lista de acumulados. Por
; la derecha, el plegado ya da la lista en orden: f junta el elemento
; con el primero de los acumulados del resto. Por la izquierda, la
; lista sale al revés, con el último acumulado adelante.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (b a -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-izquierda f inicial l)
  (reverse (plegar-izquierda (lambda (hechos x) (cons (f (car hechos) x) hechos))
                             (list inicial)
                             l)))

; firma: (a b -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-derecha f inicial l)
  (plegar-derecha (lambda (x hechos) (cons (f x (car hechos)) hechos))
                  (list inicial)
                  l))

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (sumas-parciales l)
  (acumulados-izquierda + 0 l))

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (productos-parciales l)
  (acumulados-izquierda * 1 l))

; firma: (lista-de numero) -> (lista-no-vacia-de numero)
(define (sumas-desde-la-derecha l)
  (acumulados-derecha + 0 l))

; firma: (lista-de (par-de numero numero)) -> (lista-no-vacia-de (par-de numero numero))
(define (puntajes-acumulados rondas)
  (acumulados-izquierda (lambda (total ronda)
                          (cons (+ (car total) (car ronda))
                                (+ (cdr total) (cdr ronda))))
                        (cons 0 0)
                        rondas))
;;; pruebas
(probar "A: sumas" (acumulados-izquierda + 0 '(1 2 3 4)) '(0 1 3 6 10))
(probar "A: la vacía da solo inicial" (acumulados-izquierda + 0 '()) '(0))
(probar "A: la resta desde 10" (acumulados-izquierda - 10 '(1 2 3)) '(10 9 7 4))
(probar "A: el máximo hasta ahí" (acumulados-izquierda max 0 '(3 1 4 1 5)) '(0 3 3 4 4 5))
(probar "A: lo acumulado va primero"
        (acumulados-izquierda (lambda (hechos x) (cons x hechos)) '() '(a b c))
        '(() (a) (b a) (c b a)))
(probar "A: el último es el plegado" (car (reverse (acumulados-izquierda * 1 '(2 5 3)))) 30)

(probar "B: sumas desde la derecha" (acumulados-derecha + 0 '(1 2 3)) '(6 5 3 0))
(probar "B: la vacía da solo inicial" (acumulados-derecha * 1 '()) '(1))
(probar "B: la resta" (acumulados-derecha - 0 '(10 4 3)) '(9 1 3 0))
(probar "B: con cons, los sufijos" (acumulados-derecha cons '() '(a b c)) '((a b c) (b c) (c) ()))
(probar "B: el elemento va primero"
        (acumulados-derecha (lambda (x r) (list x r)) 'fin '(1 2))
        '((1 (2 fin)) (2 fin) fin))

(probar "C: sumas parciales" (sumas-parciales '(5 2 7)) '(0 5 7 14))
(probar "C: sumas parciales de la vacía" (sumas-parciales '()) '(0))
(probar "C: sumas parciales con negativos" (sumas-parciales '(3 -3 1/2)) '(0 3 0 1/2))
(probar "C: productos parciales" (productos-parciales '(2 3 4)) '(1 2 6 24))
(probar "C: productos parciales con un cero" (productos-parciales '(5 0 9)) '(1 5 0 0))
(probar "C: productos parciales de la vacía" (productos-parciales '()) '(1))
(probar "C: sumas desde la derecha" (sumas-desde-la-derecha '(5 2 7)) '(14 9 7 0))
(probar "C: sumas desde la derecha de la vacía" (sumas-desde-la-derecha '()) '(0))
(probar "C: sumas desde la derecha de uno" (sumas-desde-la-derecha '(8)) '(8 0))

(probar "D: tres rondas"
        (puntajes-acumulados '((3 . 1) (0 . 2) (2 . 2)))
        '((0 . 0) (3 . 1) (3 . 3) (5 . 5)))
(probar "D: sin rondas" (puntajes-acumulados '()) '((0 . 0)))
(probar "D: una ronda" (puntajes-acumulados '((1 . 0))) '((0 . 0) (1 . 0)))
(probar "D: el total final"
        (car (reverse (puntajes-acumulados '((2 . 0) (0 . 1) (1 . 1) (3 . 0)))))
        '(6 . 2))
