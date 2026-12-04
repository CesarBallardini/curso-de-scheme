; fuentes: TLS-intersectall
;;; propuesto
; interseccion-de-todos: los elementos comunes a todos los conjuntos de
; una lista no vacía de conjuntos, en el orden del primero.
; interseccion (de la sección) ya está escrita.
; (interseccion-de-todos '((a b c d) (c a e) (f a c))) ; ⇒ (a c)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de (conjunto-de a)) -> (conjunto-de a)
(define (interseccion-de-todos ls)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; El caso base es la lista de un conjunto: la intersección de uno solo
; es ese conjunto. Con dos o más, el primero se interseca con lo que
; tienen en común los demás.
; firma: (lista-no-vacia-de (conjunto-de a)) -> (conjunto-de a)
(define (interseccion-de-todos ls)
  (if (null? (cdr ls))
      (car ls)
      (interseccion (car ls) (interseccion-de-todos (cdr ls)))))
;;; pruebas
(probar "tres conjuntos" (interseccion-de-todos '((a b c d) (c a e) (f a c))) '(a c))
(probar "uno solo" (interseccion-de-todos '((3 1 2))) '(3 1 2))
(probar "ninguno en común" (interseccion-de-todos '((1 2) (2 3) (3 4))) '())
(probar "con un vacío" (interseccion-de-todos '((1 2) () (1 2))) '())
(probar "todos iguales" (interseccion-de-todos '((5 6) (6 5) (5 6))) '(5 6))
(probar "dos conjuntos" (interseccion-de-todos '((1 2 3) (3 2))) '(2 3))
;;; clasificar
; opciones: el conjunto vacío, el conjunto de todos los valores posibles
"La intersección de una lista vacía de conjuntos tendría que ser el neutro de la intersección: el conjunto C que cumple que la intersección de C con cualquier A es A. ¿Cuál es?" ; ⇒ el conjunto de todos los valores posibles
; Intersecar con C no tiene que quitar nada de A, así que C tiene que tener todos los elementos posibles. Ese conjunto no se puede escribir como una lista finita, y por eso la función pide una lista no vacía.
"¿Qué daría interseccion-de-todos con la vacía como caso base, si devolviera '()?" ; ⇒ el conjunto vacío
; La última intersección sería con el vacío, y cualquier intersección con el vacío es vacía: la función respondería () siempre.
