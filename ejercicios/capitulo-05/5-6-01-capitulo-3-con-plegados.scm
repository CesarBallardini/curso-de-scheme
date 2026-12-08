; fuentes: UA-P05-E4, C311-a1-20, HtDP2e-ej-273, ML-6.97, CHI-EJ-2.11, COMP210-S03-Lab08, WFM-ej-duplicar-a-map
;;; propuesto
; plegar-derecha y plegar-izquierda ya están escritas. Ninguna de las
; cuatro funciones se llama a sí misma: cada una es un solo plegado.
; A. largo: la cantidad de elementos de l.
; B. maximo: el mayor número de una lista no vacía.
; C. reversa: los elementos de l en el orden inverso.
; D. mapeo: la lista de los valores de f en cada elemento de l, en el
;    mismo orden.
; (largo '(sol luna mar))                      ; ⇒ 3
; (maximo '(4 11 7))                           ; ⇒ 11
; (reversa '(1 2 3))                           ; ⇒ (3 2 1)
; (mapeo (lambda (x) (* x 10)) '(1 2 3))       ; ⇒ (10 20 30)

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

; firma: (lista-de a) -> natural
(define (largo l)
  ...)

; firma: (lista-de numero) -> numero
(define (maximo l)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  ...)

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  ...)
;;; solucion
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

; Cada elemento suma 1 a lo que dio el resto; el elemento no se mira.
; firma: (lista-de a) -> natural
(define (largo l)
  (plegar-derecha (lambda (x n) (+ n 1)) 0 l))

; El primero es el valor de partida, y max lo compara con cada uno de
; los demás.
; firma: (lista-de numero) -> numero
(define (maximo l)
  (plegar-izquierda max (car l) (cdr l)))

; Cada elemento va adelante de los ya pasados, como en invertida-sobre.
; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (plegar-izquierda (lambda (hechos x) (cons x hechos)) '() l))

; Cada elemento, transformado, va adelante de lo que dio el resto.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (plegar-derecha (lambda (x resto) (cons (f x) resto)) '() l))
;;; alternativa con-recursion
; Las cuatro como en los capítulos 3 y 5.1, con su propia recursión:
; la versión sin orden superior del Formato 9, que pasa las mismas
; pruebas.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l hechos)
  (if (null? l)
      hechos
      (invertida-sobre (cdr l) (cons (car l) hechos))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (invertida-sobre l '()))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l)) (mapeo f (cdr l)))))
;;; alternativa otra-direccion
; Cada una con el otro plegado. largo y maximo dan lo mismo, porque
; sumar 1 y max no dependen del orden. reversa por la derecha pone cada
; elemento al final, con append: hace mucho más trabajo. mapeo por la
; izquierda arma la lista al revés, y hay que darla vuelta al final.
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

; firma: (lista-de a) -> natural
(define (largo l)
  (plegar-izquierda (lambda (n x) (+ n 1)) 0 l))

; firma: (lista-de numero) -> numero
(define (maximo l)
  (plegar-derecha max (car l) (cdr l)))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (plegar-derecha (lambda (x invertido) (append invertido (list x))) '() l))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (reverse (plegar-izquierda (lambda (hechos x) (cons (f x) hechos)) '() l)))
;;; pruebas
(probar "A: la lista vacía" (largo '()) 0)
(probar "A: tres símbolos" (largo '(sol luna mar)) 3)
(probar "A: las sublistas cuentan como un elemento" (largo '((1 2) () (3 4 5))) 3)
(probar "A: un solo elemento" (largo '(#f)) 1)
(probar "B: el mayor en el medio" (maximo '(4 11 7)) 11)
(probar "B: el mayor primero" (maximo '(9 2 5)) 9)
(probar "B: el mayor último" (maximo '(1 2 30)) 30)
(probar "B: un solo elemento" (maximo '(-5)) -5)
(probar "B: todos negativos" (maximo '(-8 -3 -12)) -3)
(probar "B: racionales" (maximo '(1/3 1/2 1/4)) 1/2)
(probar "C: la lista vacía" (reversa '()) '())
(probar "C: tres números" (reversa '(1 2 3)) '(3 2 1))
(probar "C: las sublistas no se dan vuelta" (reversa '((1 2) 3 (4))) '((4) 3 (1 2)))
(probar "C: un solo elemento" (reversa '(a)) '(a))
(probar "D: la lista vacía" (mapeo abs '()) '())
(probar "D: un procedimiento primitivo" (mapeo abs '(-3 4 -5)) '(3 4 5))
(probar "D: una lambda" (mapeo (lambda (x) (* x 10)) '(1 2 3)) '(10 20 30))
(probar "D: el orden se conserva" (mapeo (lambda (x) (- x 1)) '(9 1 5)) '(8 0 4))
(probar "D: de listas a números" (mapeo length '((a b) () (c d e))) '(2 0 3))
(probar "D: lo mismo que map" (mapeo even? '(1 2 3 4)) (map even? '(1 2 3 4)))
;;; contexto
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
;;; predecir
(plegar-derecha - 0 '(8 5 1))                  ; ⇒ 4
; 8 − (5 − (1 − 0)) = 8 − 4: las restas se anidan hacia la derecha.
(plegar-izquierda - 0 '(8 5 1))                ; ⇒ -14
; ((0 − 8) − 5) − 1: el 0 de partida queda adelante de todo.
(plegar-izquierda - 8 '(5 1))                  ; ⇒ 2
; (8 − 5) − 1: con el primero como valor de partida, se le restan los demás.
(plegar-derecha + 0 '(8 5 1))                  ; ⇒ 14
; La suma es asociativa y 0 es su neutro: las dos direcciones dan lo mismo.
(plegar-izquierda + 0 '(8 5 1))                ; ⇒ 14
; La misma suma, hecha de izquierda a derecha.
