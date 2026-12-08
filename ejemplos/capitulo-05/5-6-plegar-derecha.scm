; fuentes: L6-ej12, ML-6-ej9, FRSF-clase2411-acumular, UA-T2-5.7, C211-24-Lec18, FRBA-M5, BB-5.13, PRE-3.1a, DP-ej-factorial-con-plegado, SICP-ej-interfaces-convencionales
; suma y producto, de la sección 3.4, difieren en dos lugares: el valor
; de la lista vacía y la operación que junta el car con el resultado del
; resto.

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de numero) -> numero
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))

(suma '(4 7 2))                                ; ⇒ 13
(producto '(4 7 2))                            ; ⇒ 56

; Los dos lugares pasan a ser parámetros. f junta un elemento con lo que
; dio el resto de la lista; inicial es el valor de la lista vacía.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(plegar-derecha + 0 '(4 7 2))                  ; ⇒ 13
(plegar-derecha * 1 '(4 7 2))                  ; ⇒ 56
(plegar-derecha + 0 '())                       ; ⇒ 0

; La traza de (plegar-derecha + 0 '(1 2 3)): cada suma queda pendiente
; hasta que llega el valor de la vacía. Las cuentas se anidan hacia la
; derecha, y la primera que se hace es la del último elemento.
(+ 1 (plegar-derecha + 0 '(2 3)))              ; ⇒ 6
(+ 1 (+ 2 (plegar-derecha + 0 '(3))))          ; ⇒ 6
(+ 1 (+ 2 (+ 3 (plegar-derecha + 0 '()))))     ; ⇒ 6
(+ 1 (+ 2 (+ 3 0)))                            ; ⇒ 6

; Con cons y la lista vacía, el plegado rearma la lista: cada cons se
; cambia por f y la vacía del final, por inicial.
(plegar-derecha cons '() '(a b c))             ; ⇒ (a b c)

; Con otra lista en lugar de la vacía, la concatenación de la sección
; 3.3: la primera lista se rearma sobre la segunda.
(plegar-derecha cons '(d e) '(a b c))          ; ⇒ (a b c d e)

; aplanada-un-nivel, del ejercicio 3-3-01: una lista de listas, unida con append.
(plegar-derecha append '() '((a b) () (c) (d e))) ; ⇒ (a b c d e)

; f no tiene por qué recibir dos datos del mismo tipo. Para el largo, f
; recibe un elemento, que no mira, y el largo del resto.
(plegar-derecha (lambda (x n) (+ 1 n)) 0 '(sol luna mar)) ; ⇒ 3

; and y or son formas especiales, no procedimientos, y no se pueden pasar
; como argumento. Una lambda las envuelve.
(plegar-derecha (lambda (x y) (and x y)) #t '(#t #t #f)) ; ⇒ #f
(plegar-derecha (lambda (x y) (or x y)) #f '(#f #t #f)) ; ⇒ #t

; todos? y alguno?, de la sección 5.4: la pregunta se hace adentro de la
; lambda.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (plegar-derecha (lambda (x resto) (and (p x) resto)) #t l))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (plegar-derecha (lambda (x resto) (or (p x) resto)) #f l))

(todos? even? '(2 8 4))                        ; ⇒ #t
(todos? even? '(2 7 4))                        ; ⇒ #f
(alguno? negative? '(3 -1 4))                  ; ⇒ #t
(todos? even? '())                             ; ⇒ #t

; La cátedra lo escribe con los argumentos de a uno: acumula recibe la
; operación y el valor inicial, y devuelve la función que pliega una
; lista. Es la currificación de la sección 5.3.
; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (acumula f inicial)
  (lambda (l) (plegar-derecha f inicial l)))

((acumula + 0) '(1 2 3 4 5))                  ; ⇒ 15
((acumula * 1) '(1 2 3 4 5))                  ; ⇒ 120

; Con acumula, suma y producto se definen sin parámetro.
(define suma (acumula + 0))
(define producto (acumula * 1))

(suma '(4 7 2))                                ; ⇒ 13
(producto '(4 7 2))                            ; ⇒ 56

; componer, de la sección 5.5. Una lista de funciones también se pliega:
; la operación es componer, y el valor de la vacía, la función que deja
; su argumento como está.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (lista-de (a -> a)) -> (a -> a)
(define compuesta
  (acumula componer (lambda (x) x)))

; La última de la lista se aplica primero: cuadrado del car del cdr.
((compuesta (list cuadrado car cdr)) '(10 20 30)) ; ⇒ 400
((compuesta (list - abs)) -8)                  ; ⇒ -8
((compuesta '()) 'colcha)                      ; ⇒ colcha
