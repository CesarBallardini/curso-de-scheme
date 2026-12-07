; fuentes: L99-P28
;;; propuesto
; Las listas de una lista de listas, ordenadas con el sort de la
; biblioteca del curso, (sort lista menor?), y un comparador escrito con
; lambda. sort es estable: dos listas empatadas quedan en el orden en
; que venían.
; A. ordenada-por-largo: de la más corta a la más larga.
; B. ordenada-por-frecuencia-de-largo: primero las listas cuyo largo es
;    más raro en la lista, es decir, el que menos listas tienen; al
;    final, las del largo más común.
; (ordenada-por-largo '((a b c) (d) (e f)))     ; ⇒ ((d) (e f) (a b c))
; (ordenada-por-frecuencia-de-largo '((a b) (c) (d e) (f g h) (i j)))
; ; ⇒ ((c) (f g h) (a b) (d e) (i j))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-largo listas)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-frecuencia-de-largo listas)
  ...)
;;; solucion
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-largo listas)
  (sort listas (lambda (a b) (< (length a) (length b)))))

; Cuántas listas de listas tienen largo n.
; firma: natural (lista-de (lista-de a)) -> natural
(define (cantidad-con-largo n listas)
  (cond ((null? listas) 0)
        ((= (length (car listas)) n)
         (+ 1 (cantidad-con-largo n (cdr listas))))
        (else (cantidad-con-largo n (cdr listas)))))

; El comparador mira cuántas listas comparten el largo de cada una; para
; contarlas necesita la lista entera, y la ve porque la lambda está
; escrita dentro de la función.
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-frecuencia-de-largo listas)
  (sort listas
        (lambda (a b)
          (< (cantidad-con-largo (length a) listas)
             (cantidad-con-largo (length b) listas)))))
;;; alternativa con-medida
; Las dos comparan una medida de cada lista con <. Una fábrica arma el
; comparador a partir de la medida, y las dos funciones la usan.
; firma: (a -> numero) -> (a a -> booleano)
(define (comparador-por medida)
  (lambda (a b) (< (medida a) (medida b))))

; firma: natural (lista-de (lista-de a)) -> natural
(define (cantidad-con-largo n listas)
  (cond ((null? listas) 0)
        ((= (length (car listas)) n)
         (+ 1 (cantidad-con-largo n (cdr listas))))
        (else (cantidad-con-largo n (cdr listas)))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-largo listas)
  (sort listas (comparador-por length)))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-frecuencia-de-largo listas)
  (sort listas
        (comparador-por (lambda (l) (cantidad-con-largo (length l) listas)))))
;;; alternativa decorada
; La frecuencia de cada lista se calcula una sola vez: cada lista se
; guarda en un par (frecuencia . lista), se ordenan los pares por su car
; y después se les quita la frecuencia.
; firma: natural (lista-de (lista-de a)) -> natural
(define (cantidad-con-largo n listas)
  (cond ((null? listas) 0)
        ((= (length (car listas)) n)
         (+ 1 (cantidad-con-largo n (cdr listas))))
        (else (cantidad-con-largo n (cdr listas)))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-largo listas)
  (map cdr
       (sort (map (lambda (l) (cons (length l) l)) listas)
             (lambda (p q) (< (car p) (car q))))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (ordenada-por-frecuencia-de-largo listas)
  (map cdr
       (sort (map (lambda (l) (cons (cantidad-con-largo (length l) listas) l))
                  listas)
             (lambda (p q) (< (car p) (car q))))))
;;; pruebas
(define palabras '((sol) (mar luna) (uno dos tres) (x y) (p q r s) (a b c) (k l)))

(probar "A: el ejemplo" (ordenada-por-largo '((a b c) (d) (e f))) '((d) (e f) (a b c)))
(probar "A: los empates, en el orden en que venían" (ordenada-por-largo palabras)
        '((sol) (mar luna) (x y) (k l) (uno dos tres) (a b c) (p q r s)))
(probar "A: con la lista vacía adentro" (ordenada-por-largo '((1 2) () (3)))
        '(() (3) (1 2)))
(probar "A: ninguna lista" (ordenada-por-largo '()) '())
(probar "A: ya ordenada" (ordenada-por-largo '((1) (2 3) (4 5 6))) '((1) (2 3) (4 5 6)))
(probar "B: el ejemplo" (ordenada-por-frecuencia-de-largo '((a b) (c) (d e) (f g h) (i j)))
        '((c) (f g h) (a b) (d e) (i j)))
(probar "B: las de largo raro primero" (ordenada-por-frecuencia-de-largo palabras)
        '((sol) (p q r s) (uno dos tres) (a b c) (mar luna) (x y) (k l)))
(probar "B: todas del mismo largo, sin cambios"
        (ordenada-por-frecuencia-de-largo '((c d) (a b) (e f)))
        '((c d) (a b) (e f)))
(probar "B: no es lo mismo que por largo"
        (ordenada-por-frecuencia-de-largo '((1) (2) (3) (4 5)))
        '((4 5) (1) (2) (3)))
(probar "B: ninguna lista" (ordenada-por-frecuencia-de-largo '()) '())
