; fuentes: UA-P03-E2a, CS3-fa00-f-P1f
;;; propuesto
; todos-iguales?: si todos los elementos de la lista son iguales (con
; equal?), comparando cada uno con el siguiente.
; (todos-iguales? '(a a a)) ; ⇒ #t
; (todos-iguales? '(a a b)) ; ⇒ #f

; firma: (lista-de a) -> booleano
(define (todos-iguales? l)
  ...)
;;; solucion
; Como ordenada?: la vacía y la de un elemento no tienen ningún par que
; falle; si no, el primero es igual al segundo y el resto cumple.
; firma: (lista-de a) -> booleano
(define (todos-iguales? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        (else (and (equal? (car l) (car (cdr l)))
                   (todos-iguales? (cdr l))))))
;;; pruebas
(probar "tres iguales" (todos-iguales? '(a a a)) #t)
(probar "distinto el último" (todos-iguales? '(a a b)) #f)
(probar "distinto el primero" (todos-iguales? '(b a a)) #f)
(probar "la vacía" (todos-iguales? '()) #t)
(probar "uno" (todos-iguales? '(7)) #t)
(probar "listas" (todos-iguales? '((1 2) (1 2))) #t)
(probar "alternados" (todos-iguales? '(1 2 1 2)) #f)
;;; contexto
; Un predicado recursivo, sin su nombre.
(define (misterio? l)
  (cond ((null? l) #t)
        ((pair? (car l)) #f)
        (else (misterio? (cdr l)))))
;;; predecir
(misterio? '(a b c))                           ; ⇒ #t
; Ningún elemento es un par: la recursión llega a la vacía.
(misterio? '(a (b) c))                         ; ⇒ #f
; El segundo elemento, (b), es un par.
(misterio? '(() 1))                            ; ⇒ #t
; La vacía no es un par: pair? de () es #f.
(misterio? '())                                ; ⇒ #t
; La vacía no tiene ningún elemento que falle.
;;; clasificar
; ¿Qué nombre le conviene a misterio??
; opciones: todos-iguales?, sin-sublistas?, alguna-sublista?, lista-vacia?
"misterio?" ; ⇒ sin-sublistas?
; Responde #t cuando ningún elemento es una lista no vacía.
