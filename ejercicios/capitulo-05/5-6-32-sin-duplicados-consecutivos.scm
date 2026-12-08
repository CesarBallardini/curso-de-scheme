; fuentes: CS3-fa04-mt2-P1b, DP-7.1-4
;;; propuesto
; plegar-derecha y plegar-izquierda ya están escritas. Ninguna de las
; dos funciones se llama a sí misma: cada una es un solo plegado.
; A. sin-repetidos-consecutivos, la del ejercicio 3-5-02: la lista l
;    con cada tramo de elementos iguales consecutivos reducido a uno
;    solo, con plegar-derecha.
; B. ordenada?, la del ejercicio 3-6-04: si cada número de la lista es
;    menor o igual que el siguiente.
; (sin-repetidos-consecutivos '(a a b c c a))    ; ⇒ (a b c a)
; (ordenada? '(1 2 2 5))                         ; ⇒ #t
; (ordenada? '(3 1 2))                           ; ⇒ #f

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

; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  ...)

; firma: (lista-de numero) -> booleano
(define (ordenada? l)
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

; El resultado del resto ya no tiene repetidos consecutivos: x se
; compara con su primero, si hay uno.
; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (plegar-derecha (lambda (x sin-repetidos)
                    (if (and (pair? sin-repetidos) (equal? x (car sin-repetidos)))
                        sin-repetidos
                        (cons x sin-repetidos)))
                  '()
                  l))

; Lo acumulado es un par: si lo visto hasta ahí está en orden, y el
; último visto, para compararlo con el siguiente. El primero de la lista
; es el primer anterior.
; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (or (null? l)
      (car (plegar-izquierda (lambda (estado x)
                               (cons (and (car estado) (<= (cdr estado) x)) x))
                             (cons #t (car l))
                             (cdr l)))))
;;; alternativa otra-direccion
; A por la izquierda: lo acumulado sale al revés, y x se compara con
; el último que se guardó. B por la derecha: el resultado del resto es
; la vacía, si no hay resto, o la lista (en-orden? primero-del-resto).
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

; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (reverse (plegar-izquierda (lambda (hechos x)
                               (if (and (pair? hechos) (equal? x (car hechos)))
                                   hechos
                                   (cons x hechos)))
                             '()
                             l)))

; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (let ((del-todo (plegar-derecha (lambda (x del-resto)
                                    (if (null? del-resto)
                                        (list #t x)
                                        (list (and (car del-resto) (<= x (cadr del-resto)))
                                              x)))
                                  '()
                                  l)))
    (or (null? del-todo) (car del-todo))))
;;; alternativa con-recursion
; Las de los ejercicios 3-5-02 y 3-6-04, con su propia recursión.
; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (if (null? l)
      '()
      (let ((del-resto (sin-repetidos-consecutivos (cdr l))))
        (if (and (pair? del-resto) (equal? (car l) (car del-resto)))
            del-resto
            (cons (car l) del-resto)))))

; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        (else (and (<= (car l) (car (cdr l)))
                   (ordenada? (cdr l))))))
;;; pruebas
(probar "A: tramos" (sin-repetidos-consecutivos '(a a b c c a)) '(a b c a))
(probar "A: la vacía" (sin-repetidos-consecutivos '()) '())
(probar "A: un elemento" (sin-repetidos-consecutivos '(z)) '(z))
(probar "A: todos iguales" (sin-repetidos-consecutivos '(1 1 1)) '(1))
(probar "A: sin repetidos" (sin-repetidos-consecutivos '(1 2 3)) '(1 2 3))
(probar "A: alternados" (sin-repetidos-consecutivos '(a b a b)) '(a b a b))
(probar "A: al final" (sin-repetidos-consecutivos '(x y y)) '(x y))
(probar "A: cadenas y listas" (sin-repetidos-consecutivos '("a" "a" (1) (1) "a")) '("a" (1) "a"))
(probar "A: listas vacías como elementos" (sin-repetidos-consecutivos '(() () 5 ())) '(() 5 ()))

(probar "B: ordenada" (ordenada? '(1 2 2 5)) #t)
(probar "B: desordenada al final" (ordenada? '(1 2 5 4)) #f)
(probar "B: desordenada al principio" (ordenada? '(3 1 2)) #f)
(probar "B: desordenada en el medio" (ordenada? '(1 4 2 6)) #f)
(probar "B: la vacía" (ordenada? '()) #t)
(probar "B: un elemento" (ordenada? '(7)) #t)
(probar "B: dos iguales" (ordenada? '(4 4)) #t)
(probar "B: racionales" (ordenada? '(-1 1/3 1/2 2)) #t)
