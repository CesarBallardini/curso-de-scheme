; fuentes: PY-sp15-hw8.deep-map
;;; propuesto
; A. mapeo-profundo: la lista anidada l, con la misma forma, y f
;    aplicada a cada átomo, a cualquier profundidad. Una sublista vacía
;    queda vacía: f se aplica solo a los átomos que no son '().
;    Con map sobre los elementos.
; B. cuadrados-profundos, del ejemplo 5-2-map-en-arboles, en una línea,
;    con mapeo-profundo: cada número al cuadrado, los otros átomos igual.
; C. sustituida, del ejemplo 4-5-sustituir, en una línea, con
;    mapeo-profundo: cada aparición del átomo viejo cambiada por nuevo.
; (mapeo-profundo (lambda (x) (* 10 x)) '(1 (2 (3)) 4)) ; ⇒ (10 (20 (30)) 40)

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (a -> b) (lista-de s-expresion) -> (lista-de s-expresion)
(define (mapeo-profundo f l)
  ...)

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  ...)

; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida nuevo viejo l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Cada elemento de l es una sublista vacía, otro átomo o una sublista
; con algo adentro. map recorre los elementos; la lambda decide qué
; hacer con cada uno.
; firma: (a -> b) (lista-de s-expresion) -> (lista-de s-expresion)
(define (mapeo-profundo f l)
  (map (lambda (e)
         (cond ((null? e) '())
               ((atomo? e) (f e))
               (else (mapeo-profundo f e))))
       l))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  (mapeo-profundo (lambda (x) (if (number? x) (* x x) x)) l))

; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida nuevo viejo l)
  (mapeo-profundo (lambda (x) (if (equal? x viejo) nuevo x)) l))
;;; alternativa car-y-cdr
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres preguntas de la sección 4.5, con la recursión sobre el car y
; sobre el cdr. La lista vacía como primer elemento va por la tercera
; rama: (mapeo-profundo f '()) es '(), y vuelve a su lugar con cons.
; firma: (a -> b) (lista-de s-expresion) -> (lista-de s-expresion)
(define (mapeo-profundo f l)
  (cond ((null? l) '())
        ((and (atomo? (car l)) (not (null? (car l))))
         (cons (f (car l)) (mapeo-profundo f (cdr l))))
        (else (cons (mapeo-profundo f (car l))
                    (mapeo-profundo f (cdr l))))))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  (mapeo-profundo (lambda (x) (if (number? x) (* x x) x)) l))

; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida nuevo viejo l)
  (mapeo-profundo (lambda (x) (if (equal? x viejo) nuevo x)) l))
;;; pruebas
(probar "A: el ejemplo" (mapeo-profundo (lambda (x) (* 10 x)) '(1 (2 (3)) 4))
        '(10 (20 (30)) 40))
(probar "A: un procedimiento primitivo" (mapeo-profundo - '(5 (-2 7) ((8))))
        '(-5 (2 -7) ((-8))))
(probar "A: de símbolos a cadenas" (mapeo-profundo symbol->string '(sol (luna) ((mar))))
        '("sol" ("luna") (("mar"))))
(probar "A: de cualquier átomo a booleanos" (mapeo-profundo number? '(1 (a "b") #\c))
        '(#t (#f #f) #f))
(probar "A: la lista vacía" (mapeo-profundo abs '()) '())
(probar "A: una sublista vacía queda vacía" (mapeo-profundo (lambda (x) 'z) '(a () (b ())))
        '(z () (z ())))
(probar "A: f no recibe la lista vacía" (mapeo-profundo abs '(-1 () (-2 ())))
        '(1 () (2 ())))
(probar "A: solo sublistas, ningún átomo" (mapeo-profundo (lambda (x) (+ x 1)) '(() (()) ((()))))
        '(() (()) ((()))))
(probar "A: la lista original no cambia"
        (let* ((l '(3 (4))) (nueva (mapeo-profundo - l))) l)
        '(3 (4)))
(probar "B: el ejemplo" (cuadrados-profundos '(2 (x (3)) 4)) '(4 (x (9)) 16))
(probar "B: con una sublista vacía" (cuadrados-profundos '(1 (2 (3 (4)) 5) () 6))
        '(1 (4 (9 (16)) 25) () 36))
(probar "B: cadenas y racionales" (cuadrados-profundos '(-3 ("tres" (1/2))))
        '(9 ("tres" (1/4))))
(probar "B: la lista vacía" (cuadrados-profundos '()) '())
(probar "C: todas las apariciones"
        (sustituida 'pan 'harina '((harina agua) (sal (harina)) harina))
        '((pan agua) (sal (pan)) pan))
(probar "C: un átomo que no está" (sustituida 'pan 'leche '((harina agua) sal))
        '((harina agua) sal))
(probar "C: números" (sustituida 0 7 '(7 (1 7) ((7)))) '(0 (1 0) ((0))))
(probar "C: nuevo es una lista" (sustituida '(* 2 3) 'y '(+ y (- y 1)))
        '(+ (* 2 3) (- (* 2 3) 1)))
(probar "C: la lista vacía" (sustituida 'a 'b '()) '())
