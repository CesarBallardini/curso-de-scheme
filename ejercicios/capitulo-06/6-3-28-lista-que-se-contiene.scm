; fuentes: ML-2.25
;;; contexto
; Los unos y los selectores del ejemplo 6-3-flujos.
(define (cabeza s)
  (car s))
(define (cola s)
  (force (cdr s)))
(define unos
  (cons 1 (delay unos)))
;;; clasificar
; Se supone que existe un valor L con L = (cons 1 L), y se razona solo
; con estas leyes: (car (cons a b)) es a, (cdr (cons a b)) es b,
; (null? (cons a b)) es #f y (null? '()) es #t. ¿Qué dice cada frase?
; opciones: verdadera, falsa, las-leyes-no-lo-deciden
"(car L) vale 1."                                         ; ⇒ verdadera
; L es (cons 1 L), y el car de (cons 1 L) es 1 por la primera ley.
"(cdr L) es L."                                           ; ⇒ verdadera
; Por la segunda ley, el cdr de (cons 1 L) es L.
"(car (cdr (cdr L))) vale 1."                             ; ⇒ verdadera
; (cdr L) es L, y (cdr L) otra vez es L: el car es el de L, 1. Cualquier cantidad de cdr lleva a L.
"(null? L) vale #f: L no es la lista vacía."              ; ⇒ verdadera
; L es (cons 1 L), y la tercera ley dice que un cons no es vacío, sea lo que sea su cdr.
"L es la lista vacía."                                    ; ⇒ falsa
; Si L fuera '(), (null? L) valdría #t por la cuarta ley, y #f por la tercera: una contradicción.
"(cons (car L) (cdr L)) es L."                            ; ⇒ verdadera
; (car L) es 1 y (cdr L) es L, así que (cons (car L) (cdr L)) es (cons 1 L), que es L.
"L tiene un último par, uno cuyo cdr es '()."             ; ⇒ falsa
; El cdr de cualquier par al que se llega desde L es L, que no es '(): ningún par es el último.
"El largo de L es un número n."                           ; ⇒ falsa
; El largo de (cons 1 L) es 1 más el largo de L: n = 1 + n, y ningún número cumple eso.
"L es una lista, si una lista es '() o un par cuyo cdr es una lista." ; ⇒ las-leyes-no-lo-deciden
; Aplicada a L, la definición dice: L es una lista si y solo si L es una lista. Suponer que sí y suponer que no son igual de consistentes. Si las listas son solo las que se arman en una cantidad finita de pasos, como en la sección 3.3, L no es una.
"Suponer que existe L contradice alguna de las cuatro leyes." ; ⇒ falsa
; Todas las consecuencias de arriba son coherentes entre sí: ninguna ley da dos valores distintos para la misma expresión. Lo único que no tiene L es un largo, y las leyes no hablan del largo.
"unos es un valor así: su cola es el mismo unos."         ; ⇒ verdadera
; Con la promesa, el par de unos tiene en el cdr la promesa de sí mismo: la cola, forzada, es el mismo par.
;;; predecir
(cabeza (cola (cola unos)))             ; ⇒ 1
; La cola de unos es unos: cualquier cantidad de colas lleva al mismo par, cuya cabeza es 1.
(eq? (cola unos) unos)                  ; ⇒ #t
; No es un par igual: es el mismo par. La memoria tiene un solo par, que se apunta a sí mismo a través de la promesa.
(null? unos)                            ; ⇒ #f
; unos es un par: no es la lista vacía, como L.
(cdr unos)                              ; ⇒ promesa
; El cdr del par no es unos: es la promesa de unos. La igualdad L = (cons 1 L) vale con cola, no con cdr.
(list? unos)                            ; ⇒ #f
; Para Scheme, una lista termina en '(), y el cdr de unos es una promesa: unos no es una lista.
(define lista-a-si-misma (cons 1 lista-a-si-misma)) ; ⇒ error
; Sin promesa, define calcula (cons 1 lista-a-si-misma) antes de dar el nombre, y el nombre todavía no tiene valor.
