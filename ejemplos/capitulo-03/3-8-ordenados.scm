; fuentes: 61A-L6.2, PY-sp18-hw08.sets, ML-3.65, CA-ej-merge-sort-odd-even, TSPL-12.3.3, PY-sp18-lab13.insert
; Conjuntos de números representados como listas ordenadas de menor a
; mayor, sin repetidos. El orden deja cortar antes una búsqueda y
; recorrer dos conjuntos a la vez, como mezcla, de la sección 3.6.

; pertenece-ordenado?: si x está en el conjunto ordenado s. Al llegar a
; un elemento mayor que x se puede parar: los que siguen son mayores
; todavía.
; firma: numero (conjunto-ordenado-de numero) -> booleano
(define (pertenece-ordenado? x s)
  (cond ((null? s) #f)
        ((= x (car s)) #t)
        ((< x (car s)) #f)
        (else (pertenece-ordenado? x (cdr s)))))

(pertenece-ordenado? 7 '(2 5 7 11 13))         ; ⇒ #t
(pertenece-ordenado? 6 '(2 5 7 11 13))         ; ⇒ #f
(pertenece-ordenado? 20 '(2 5 7 11 13))        ; ⇒ #f

; agregado-en-orden: el conjunto ordenado s con x en su lugar. Es
; insertado-en-orden, de la sección 3.6, con un caso más: si x ya está,
; s queda igual.
; firma: numero (conjunto-ordenado-de numero) -> (conjunto-ordenado-de numero)
(define (agregado-en-orden x s)
  (cond ((null? s) (list x))
        ((= x (car s)) s)
        ((< x (car s)) (cons x s))
        (else (cons (car s) (agregado-en-orden x (cdr s))))))

(agregado-en-orden 6 '(2 5 7 11))              ; ⇒ (2 5 6 7 11)
(agregado-en-orden 7 '(2 5 7 11))              ; ⇒ (2 5 7 11)
(agregado-en-orden 1 '())                      ; ⇒ (1)

; insertado-en-orden, de la sección 3.6, sí repite el 7.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

(insertado-en-orden 7 '(2 5 7 11))             ; ⇒ (2 5 7 7 11)

; mezcla, de la sección 3.6: conserva los repetidos.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; union-ordenada: la mezcla que descarta repetidos. Cuando los dos
; primeros son iguales, se pone uno solo y avanzan las dos listas.
; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero)
;        -> (conjunto-ordenado-de numero)
(define (union-ordenada a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((= (car a) (car b)) (cons (car a) (union-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b)) (cons (car a) (union-ordenada (cdr a) b)))
        (else (cons (car b) (union-ordenada a (cdr b))))))

(mezcla '(1 3 5 8) '(2 3 8 9))                 ; ⇒ (1 2 3 3 5 8 8 9)
(union-ordenada '(1 3 5 8) '(2 3 8 9))         ; ⇒ (1 2 3 5 8 9)
(union-ordenada '() '(4 6))                    ; ⇒ (4 6)

; interseccion-ordenada: el mismo recorrido, pero solo se ponen los que
; están en las dos. El menor de los dos primeros no está en la otra
; lista, porque allí los que quedan son mayores: se descarta.
; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero)
;        -> (conjunto-ordenado-de numero)
(define (interseccion-ordenada a b)
  (cond ((or (null? a) (null? b)) '())
        ((= (car a) (car b))
         (cons (car a) (interseccion-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b)) (interseccion-ordenada (cdr a) b))
        (else (interseccion-ordenada a (cdr b)))))

(interseccion-ordenada '(1 3 5 8) '(2 3 8 9))  ; ⇒ (3 8)
(interseccion-ordenada '(1 5) '(2 3 8 9))      ; ⇒ ()

; La traza de (union-ordenada '(1 3) '(3 4)): cada renglón vale lo mismo.
(union-ordenada '(1 3) '(3 4))                 ; ⇒ (1 3 4)
(cons 1 (union-ordenada '(3) '(3 4)))          ; ⇒ (1 3 4)
(cons 1 (cons 3 (union-ordenada '() '(4))))    ; ⇒ (1 3 4)
(cons 1 (cons 3 '(4)))                         ; ⇒ (1 3 4)

; repartidas, de la sección 3.6: reparte una lista como se reparten
; cartas a dos personas, con dos funciones que se llaman entre sí.
; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))

; conjunto-ordenado: el conjunto ordenado de los números de una lista
; cualquiera. Es ordenada-por-mezcla, de la sección 3.6, con
; union-ordenada en lugar de mezcla: ordena y quita los repetidos a la
; vez.
; firma: (lista-de numero) -> (conjunto-ordenado-de numero)
(define (conjunto-ordenado l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (repartidas l)))
        (union-ordenada (conjunto-ordenado (car mitades))
                        (conjunto-ordenado (car (cdr mitades)))))))

(conjunto-ordenado '(5 3 9 3 1 5))             ; ⇒ (1 3 5 9)
(conjunto-ordenado '(4 4 4))                   ; ⇒ (4)
(conjunto-ordenado '())                        ; ⇒ ()
(repartidas '(5 3 9 3 1 5))                    ; ⇒ ((5 9 1) (3 3 5))
(conjunto-ordenado '(5 9 1))                   ; ⇒ (1 5 9)
(conjunto-ordenado '(3 3 5))                   ; ⇒ (3 5)
