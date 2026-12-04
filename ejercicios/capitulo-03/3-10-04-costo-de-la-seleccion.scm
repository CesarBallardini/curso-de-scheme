; fuentes: Q1-13, Q1-14, Q1-15, Q1-16, Q1-17, Q1-18, FA02-Q1-17
;;; propuesto
; minimo, sin-primero y ordenada-por-seleccion, del ejercicio 3-6-24, ya
; están escritas. Una comparación es cada llamada a min o a equal?.
; comparaciones-de-minimo: cuántas veces llama a min (minimo l).
; comparaciones-de-sin-primero: cuántas veces llama a equal?
; (sin-primero x l).
; comparaciones-de-ordenada-por-seleccion: cuántas comparaciones hace
; (ordenada-por-seleccion l), sumando las de sus partes. Puede llamar a
; minimo y a sin-primero para saber qué lista ordena después.
; Cada cuenta tiene los mismos casos que la función que cuenta.
; (comparaciones-de-minimo '(4 1 3 1)) ; ⇒ 3
; (comparaciones-de-sin-primero 3 '(4 1 3 1)) ; ⇒ 3

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-seleccion l)
  (if (null? l)
      '()
      (let ((m (minimo l)))
        (cons m (ordenada-por-seleccion (sin-primero m l))))))

; firma: (lista-no-vacia-de numero) -> natural
(define (comparaciones-de-minimo l)
  ...)

; firma: a (lista-de a) -> natural
(define (comparaciones-de-sin-primero x l)
  ...)

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-seleccion l)
  ...)
;;; solucion
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-seleccion l)
  (if (null? l)
      '()
      (let ((m (minimo l)))
        (cons m (ordenada-por-seleccion (sin-primero m l))))))

; Un elemento solo no se compara; los demás, un min más las del resto:
; n - 1 con una lista de n.
; firma: (lista-no-vacia-de numero) -> natural
(define (comparaciones-de-minimo l)
  (if (null? (cdr l))
      0
      (+ 1 (comparaciones-de-minimo (cdr l)))))

; La vacía no compara; si el primero es x, una comparación y se detiene;
; si no, una más las del resto. Si x está en la posición k, k.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-sin-primero x l)
  (cond ((null? l) 0)
        ((equal? (car l) x) 1)
        (else (+ 1 (comparaciones-de-sin-primero x (cdr l))))))

; Buscar el mínimo, quitarlo, y ordenar lo que queda.
; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-seleccion l)
  (if (null? l)
      0
      (let ((m (minimo l)))
        (+ (comparaciones-de-minimo l)
           (comparaciones-de-sin-primero m l)
           (comparaciones-de-ordenada-por-seleccion (sin-primero m l))))))
;;; alternativa minimo-de-cola
; minimo con un acumulador, el menor hasta ahora: hace los mismos n - 1
; min, pero no deja ninguno pendiente.
; firma: numero (lista-de numero) -> numero
(define (minimo-desde menor l)
  (if (null? l)
      menor
      (minimo-desde (min menor (car l)) (cdr l))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (minimo-desde (car l) (cdr l)))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-seleccion l)
  (if (null? l)
      '()
      (let ((m (minimo l)))
        (cons m (ordenada-por-seleccion (sin-primero m l))))))

; La cuenta de minimo-desde: un min por cada elemento de l.
; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-minimo-desde menor l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-minimo-desde (min menor (car l)) (cdr l)))))

; firma: (lista-no-vacia-de numero) -> natural
(define (comparaciones-de-minimo l)
  (comparaciones-de-minimo-desde (car l) (cdr l)))

; firma: a (lista-de a) -> natural
(define (comparaciones-de-sin-primero x l)
  (cond ((null? l) 0)
        ((equal? (car l) x) 1)
        (else (+ 1 (comparaciones-de-sin-primero x (cdr l))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-seleccion l)
  (if (null? l)
      0
      (let ((m (minimo l)))
        (+ (comparaciones-de-minimo l)
           (comparaciones-de-sin-primero m l)
           (comparaciones-de-ordenada-por-seleccion (sin-primero m l))))))
;;; pruebas
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define (triangular n)
  (/ (* n (+ n 1)) 2))

(probar "minimo de un elemento" (comparaciones-de-minimo '(7)) 0)
(probar "minimo de cuatro" (comparaciones-de-minimo '(4 1 3 1)) 3)
(probar "minimo: n - 1 con cualquier orden"
        (map comparaciones-de-minimo
             (list (intervalo 1 10) (reverse (intervalo 1 10)) '(5 9 1 7 3 8 2 10 4 6)))
        '(9 9 9))
(probar "sin-primero, la vacía" (comparaciones-de-sin-primero 3 '()) 0)
(probar "sin-primero, el primero" (comparaciones-de-sin-primero 4 '(4 1 3 1)) 1)
(probar "sin-primero, el tercero" (comparaciones-de-sin-primero 3 '(4 1 3 1)) 3)
(probar "sin-primero, se detiene en el primer 1" (comparaciones-de-sin-primero 1 '(4 1 3 1)) 2)
(probar "sin-primero, uno que no está" (comparaciones-de-sin-primero 9 '(4 1 3 1)) 4)
(probar "ordenar la vacía" (comparaciones-de-ordenada-por-seleccion '()) 0)
(probar "ordenar uno" (comparaciones-de-ordenada-por-seleccion '(5)) 1)
(probar "ordenar con repetidos" (comparaciones-de-ordenada-por-seleccion '(4 1 3 1)) 14)
(probar "ya ordenada: n(n - 1)/2 de min y n de equal?"
        (map (lambda (n) (comparaciones-de-ordenada-por-seleccion (intervalo 1 n)))
             '(1 2 5 10 30))
        (map triangular '(1 2 5 10 30)))
(probar "al revés: n(n - 1)/2 de min y n(n + 1)/2 de equal?"
        (map (lambda (n) (comparaciones-de-ordenada-por-seleccion (reverse (intervalo 1 n))))
             '(1 2 5 10 30))
        (map (lambda (n) (* n n)) '(1 2 5 10 30)))
(probar "mezclada"
        (comparaciones-de-ordenada-por-seleccion '(5 9 1 7 3 8 2 10 4 6))
        76)
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"El tiempo de (minimo l), en comparaciones, según el largo de l." ; ⇒ lineal
; n − 1 llamadas a min, con cualquier orden.
"El espacio de (minimo l): cuántos min quedan pendientes a la vez." ; ⇒ lineal
; Cada llamada espera el mínimo del resto para compararlo con su car: n − 1 min pendientes.
"El espacio de un minimo iterativo, que lleva el menor hasta ahora en un acumulador." ; ⇒ constante
; El min se hace antes de llamar, en el argumento: no queda nada pendiente. Es la alternativa minimo-de-cola.
"El tiempo de (sin-primero x l), en comparaciones, en el peor caso." ; ⇒ lineal
; Si x es el último, o no está, compara con cada elemento.
"El espacio de (sin-primero x l): cuántos cons quedan pendientes a la vez, en el peor caso." ; ⇒ lineal
; Cada elemento anterior a x espera, con su cons, el resto sin x.
"El tiempo de (ordenada-por-seleccion l), en comparaciones." ; ⇒ cuadrático
; Buscar el mínimo de n, de n − 1, ..., de 1 elementos: n(n − 1)/2 min, con cualquier orden, más entre n y n(n + 1)/2 equal?.
"El espacio de (ordenada-por-seleccion l): cuántas operaciones quedan pendientes a la vez." ; ⇒ lineal
; Con k elementos ordenados quedan k cons pendientes, y minimo deja a lo sumo n − k min sobre los que faltan: a lo sumo n en total.
