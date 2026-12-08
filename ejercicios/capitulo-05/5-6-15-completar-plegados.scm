; fuentes: CS3-fa02-f-P1e, CS3-fa00-f-P5b
;;; propuesto
; Completar cada hueco ... con una sola expresión. Ninguna función se
; llama a sí misma.
; A. La lista tiene cuatro procedimientos. Completar el hueco con una
;    función de dos argumentos para que la reducción dé la división.
;    (division-elegida 12 4)                   ; ⇒ 3
; B. cuantos-cumplen: cuántos elementos de l cumplen p, sin filtrar.
;    (cuantos-cumplen even? '(3 4 7 8))        ; ⇒ 2
; C. ultimo-que-cumple: el último elemento de l que cumple p, o #f si
;    ninguno cumple.
;    (ultimo-que-cumple even? '(3 4 7 8 9))    ; ⇒ 8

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

; reduccion-derecha, del ejercicio 5-6-03.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; firma: numero numero ... -> numero
(define division-elegida
  ((reduccion-derecha ...) (list + / * -)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (plegar-derecha ... 0 l))

; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (ultimo-que-cumple p l)
  (plegar-izquierda ... #f l))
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

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; A. De dos procedimientos, se queda con el que divide: el que da 2 con
; 6 y 3. Los demás dan 9, 18 y 3.
; firma: numero numero ... -> numero
(define division-elegida
  ((reduccion-derecha (lambda (f g) (if (= (f 6 3) 2) f g)))
   (list + / * -)))

; B. Cada elemento suma 1 a lo que dio el resto si cumple, y 0 si no.
; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (plegar-derecha (lambda (x n) (if (p x) (+ n 1) n)) 0 l))

; C. Por la izquierda, cada elemento que cumple reemplaza al hallado
; antes: queda el último.
; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (ultimo-que-cumple p l)
  (plegar-izquierda (lambda (hallado x) (if (p x) x hallado)) #f l))
;;; alternativa sin-valor-inicial
; Como en el examen original: un plegado sin valor inicial sobre la lista
; con un 0 adelante. El 0 es la cuenta de partida, y cada elemento suma 1
; si cumple. Para la división, la función que devuelve siempre la
; división: no mira a sus argumentos.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; reduccion-izquierda, del ejercicio 5-6-02.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        ((reduccion-izquierda f) (cons (f (car l) (cadr l)) (cddr l))))))

; firma: numero numero ... -> numero
(define division-elegida
  ((reduccion-derecha (lambda (f g) /)) (list + / * -)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  ((reduccion-izquierda (lambda (n x) (if (p x) (+ n 1) n))) (cons 0 l)))

; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (ultimo-que-cumple p l)
  ((reduccion-izquierda (lambda (hallado x) (if (p x) x hallado))) (cons #f l)))
;;; pruebas
(probar "A: es un procedimiento" (procedure? division-elegida) #t)
(probar "A: divide" (division-elegida 12 4) 3)
(probar "A: da racionales" (division-elegida 1 8) 1/8)
(probar "A: con un argumento, el inverso" (division-elegida 6) 1/6)
(probar "B: dos pares" (cuantos-cumplen even? '(3 4 7 8)) 2)
(probar "B: ninguno cumple" (cuantos-cumplen negative? '(3 4 7)) 0)
(probar "B: todos cumplen" (cuantos-cumplen symbol? '(a b c)) 3)
(probar "B: la lista vacía" (cuantos-cumplen even? '()) 0)
(probar "B: con una lambda" (cuantos-cumplen (lambda (x) (> x 10)) '(12 5 30 10 11)) 3)
(probar "C: el último par" (ultimo-que-cumple even? '(3 4 7 8 9)) 8)
(probar "C: uno solo cumple" (ultimo-que-cumple negative? '(3 -4 7)) -4)
(probar "C: ninguno cumple" (ultimo-que-cumple negative? '(3 4 7)) #f)
(probar "C: la lista vacía" (ultimo-que-cumple even? '()) #f)
(probar "C: con símbolos" (ultimo-que-cumple symbol? '(1 a 2 b 3)) 'b)
