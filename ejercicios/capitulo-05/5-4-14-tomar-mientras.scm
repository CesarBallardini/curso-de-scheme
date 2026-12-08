; fuentes: FRSF-rkt03-B2, FRSF-rkt03-B3, CS2500-F17-Ex2-1
;;; propuesto
; A. primeros-positivos: el tramo más largo del principio de l en el que
;    todos los números son positivos. Sin funciones como argumentos.
; B. tomar-mientras: los primeros elementos de l, mientras cumplen p; se
;    detiene en el primero que no cumple.
; C. descartar-mientras: lo que queda de l después de quitar los
;    primeros elementos que cumplen p.
; D. Con B y C, sin recursión: sin-blancos-al-principio, la cadena sin
;    los espacios del principio, y primera-palabra, la primera palabra
;    de la cadena: los caracteres desde el primero que no es un espacio
;    hasta el espacio siguiente o el final.
; (primeros-positivos '(12 7 3 -1 5 8))              ; ⇒ (12 7 3)
; (tomar-mientras (lambda (x) (> x 2)) '(4 9 3 1 7)) ; ⇒ (4 9 3)
; (descartar-mientras (lambda (x) (< x 4)) '(1 3 2 6 7 1)) ; ⇒ (6 7 1)
; (primera-palabra "  mate amargo")                  ; ⇒ "mate"
; ¿Qué dan (filtrar even? '(2 4 5 6)) y (tomar-mientras even? '(2 4 5 6))?

; De la sección 5.4, para comparar.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (primeros-positivos l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (descartar-mientras p l)
  ...)

; firma: cadena -> cadena
(define (sin-blancos-al-principio s)
  ...)

; firma: cadena -> cadena
(define (primera-palabra s)
  ...)
;;; solucion
; El molde «filtrar», salvo en la tercera cláusula: el primero que no
; cumple corta la lista, y el resto no se mira.
; firma: (lista-de numero) -> (lista-de numero)
(define (primeros-positivos l)
  (cond ((null? l) '())
        ((positive? (car l)) (cons (car l) (primeros-positivos (cdr l))))
        (else '())))

; La misma recursión, con la pregunta como argumento.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (tomar-mientras p (cdr l))))
        (else '())))

; Mientras el primero cumple, se lo quita; el primero que no cumple
; queda, con todo lo que le sigue.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (descartar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (descartar-mientras p (cdr l)))
        (else l)))

; firma: cadena -> cadena
(define (sin-blancos-al-principio s)
  (list->string
   (descartar-mientras (lambda (c) (char=? c #\space)) (string->list s))))

; Primero se descartan los espacios; después se toma hasta el próximo.
; firma: cadena -> cadena
(define (primera-palabra s)
  (list->string
   (tomar-mientras (lambda (c) (not (char=? c #\space)))
                   (descartar-mientras (lambda (c) (char=? c #\space))
                                       (string->list s)))))
;;; alternativa con-list-tail
; primeros-positivos como caso de tomar-mientras. descartar-mientras con
; la ley de las dos: lo que queda empieza después de lo que se toma, y
; list-tail (R5RS) quita esa cantidad de elementos del principio.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (tomar-mientras p (cdr l))))
        (else '())))

; firma: (lista-de numero) -> (lista-de numero)
(define (primeros-positivos l)
  (tomar-mientras positive? l))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (descartar-mientras p l)
  (list-tail l (length (tomar-mientras p l))))

; firma: caracter -> booleano
(define (blanco? c)
  (char=? c #\space))

; firma: cadena -> cadena
(define (sin-blancos-al-principio s)
  (list->string (descartar-mientras blanco? (string->list s))))

; firma: cadena -> cadena
(define (primera-palabra s)
  (list->string
   (tomar-mientras (lambda (c) (not (blanco? c)))
                   (string->list (sin-blancos-al-principio s)))))
;;; pruebas
(probar "A: hasta el primer negativo" (primeros-positivos '(12 7 3 -1 5 8)) '(12 7 3))
(probar "A: el 0 no es positivo" (primeros-positivos '(3 0 2)) '(3))
(probar "A: el primero no es positivo" (primeros-positivos '(-2 4 6)) '())
(probar "A: todos" (primeros-positivos '(1 1/2 9)) '(1 1/2 9))
(probar "A: la vacía" (primeros-positivos '()) '())

(probar "B: hasta el primero que no cumple" (tomar-mientras (lambda (x) (> x 2)) '(4 9 3 1 7)) '(4 9 3))
(probar "B: todos cumplen" (tomar-mientras (lambda (x) (> x 2)) '(4 9 3 5)) '(4 9 3 5))
(probar "B: el primero no cumple" (tomar-mientras (lambda (x) (> x 2)) '(1 9 3)) '())
(probar "B: la vacía" (tomar-mientras even? '()) '())
(probar "B: no es filtrar" (tomar-mientras even? '(2 4 5 6)) '(2 4))
(probar "B: símbolos" (tomar-mientras symbol? '(a b 1 c)) '(a b))
(probar "B: no mira después del que no cumple"
        (tomar-mientras (lambda (x) (> (/ 10 x) 1)) '(2 5 20 0))
        '(2 5))

(probar "C: quedan desde el primero que no cumple"
        (descartar-mientras (lambda (x) (< x 4)) '(1 3 2 6 7 1))
        '(6 7 1))
(probar "C: el primero no cumple" (descartar-mientras (lambda (x) (< x 4)) '(6 1 2)) '(6 1 2))
(probar "C: todos cumplen" (descartar-mientras (lambda (x) (< x 4)) '(1 2 3)) '())
(probar "C: la vacía" (descartar-mientras odd? '()) '())
(probar "C: el complemento de B" (descartar-mientras even? '(2 4 5 6)) '(5 6))

(probar "La ley con even?"
        (append (tomar-mientras even? '(2 4 5 6)) (descartar-mientras even? '(2 4 5 6)))
        '(2 4 5 6))
(probar "La ley con una lambda"
        (append (tomar-mientras (lambda (x) (< x 4)) '(1 3 2 6 7 1))
                (descartar-mientras (lambda (x) (< x 4)) '(1 3 2 6 7 1)))
        '(1 3 2 6 7 1))
(probar "La ley cuando todos cumplen"
        (append (tomar-mientras symbol? '(a b)) (descartar-mientras symbol? '(a b)))
        '(a b))
(probar "La ley cuando ninguno cumple"
        (append (tomar-mientras string? '(1 2)) (descartar-mientras string? '(1 2)))
        '(1 2))
(probar "La ley con la vacía"
        (append (tomar-mientras odd? '()) (descartar-mientras odd? '()))
        '())

(probar "D: sin blancos" (sin-blancos-al-principio "   mate amargo") "mate amargo")
(probar "D: los del medio quedan" (sin-blancos-al-principio "a  b ") "a  b ")
(probar "D: solo blancos" (sin-blancos-al-principio "   ") "")
(probar "D: la cadena vacía" (sin-blancos-al-principio "") "")
(probar "D: la primera palabra" (primera-palabra "  mate amargo") "mate")
(probar "D: una sola palabra" (primera-palabra "termo") "termo")
(probar "D: ninguna palabra" (primera-palabra "  ") "")
(probar "D: sin blancos adelante" (primera-palabra "pava eléctrica") "pava")
