; fuentes: UCO-P2-E2, DP-5.2-10
; Las cuatro igualdades, puestas a prueba. Predecir el valor de cada
; expresión; algunas respuestas son error. Después, elegir la igualdad que
; conviene para cada pregunta.
;;; contexto
(define nombres (list 'ana 'beto))
(define otros (list 'ana 'beto))
(define los-mismos nombres)
(define identidad (lambda (x) x))
;;; predecir
(= 3 3.0)                                      ; ⇒ #t
; = compara valores numéricos: 3 y 3.0 valen lo mismo, aunque uno sea exacto y el otro no.
(eqv? 3 3.0)                                   ; ⇒ #f
; eqv? exige además la misma exactitud: un exacto y un inexacto nunca son eqv?.
(equal? 3 3.0)                                 ; ⇒ #f
; Con números, equal? responde como eqv?.
(eqv? 3/4 6/8)                                 ; ⇒ #t
; 6/8 es el mismo racional que 3/4, y los dos son exactos.
(eqv? 2.5 2.5)                                 ; ⇒ #t
; Dos inexactos con el mismo valor son eqv?.
(= 1/3 0.333)                                  ; ⇒ #f
; 0.333 es un poco menos que un tercio: = compara el valor exacto de cada uno.
(eq? 'yerba 'yerba)                            ; ⇒ #t
; Un símbolo es único: dos apariciones del mismo nombre son el mismo objeto.
(equal? "mate" "mate")                         ; ⇒ #t
; equal? compara las cadenas carácter por carácter.
(equal? "mate" "Mate")                         ; ⇒ #f
; La m minúscula y la M mayúscula son caracteres distintos.
(= "mate" "mate")                              ; ⇒ error
; = solo acepta números.
(eqv? nombres otros)                           ; ⇒ #f
; Dos listas construidas por separado son dos cadenas de cajas distintas, aunque tengan los mismos elementos.
(equal? nombres otros)                         ; ⇒ #t
; equal? recorre las dos listas y compara elemento por elemento.
(eq? nombres los-mismos)                       ; ⇒ #t
; los-mismos nombra la misma caja que nombres: es el mismo objeto.
(eq? (cons 'a 'b) (cons 'a 'b))                ; ⇒ #f
; Cada cons arma una caja nueva.
(equal? (list 1 (list 2 3)) '(1 (2 3)))        ; ⇒ #t
; equal? entra en las sublistas.
(equal? (cons 1 2) '(1 2))                     ; ⇒ #f
; (1 . 2) no es (1 2): el cdr del primero es 2 y el del segundo es (2).
(eqv? '() '())                                 ; ⇒ #t
; Hay una sola lista vacía.
(eqv? identidad identidad)                     ; ⇒ #t
; Un procedimiento es el mismo objeto que sí mismo.
(eqv? (lambda () 1) (lambda () 2))             ; ⇒ #f
; Cada lambda crea un procedimiento nuevo, y estos dos devuelven valores distintos. Con dos lambda que hacen lo mismo, como (lambda (x) x) dos veces, el informe no dice qué responde eqv?.
;;; clasificar
; opciones: =, eqv?, equal?, eq?
"¿Dos montos valen lo mismo, aunque uno sea exacto y el otro no, como 100 y 100.0?" ; ⇒ =
; Solo = ignora la exactitud. eqv? y equal? responden #f.
"¿Dos listas tienen los mismos elementos, en el mismo orden?" ; ⇒ equal?
; eq? y eqv? solo responden #t si es la misma caja; = da un error con listas.
"¿Dos cadenas tienen los mismos caracteres?" ; ⇒ equal?
; Con cadenas, eqv? y eq? no comparan el contenido. También sirve string=?, que no está en las opciones.
"¿Dos caracteres son el mismo, como #\a y #\a?" ; ⇒ eqv?
; eqv? compara caracteres; con eq? el informe no dice qué responde. equal? también sirve, pero recorre listas que aquí no hay.
"¿Dos nombres son el mismo símbolo?" ; ⇒ eq?
; Un símbolo es único, y eq? es la pregunta más simple que alcanza. eqv? y equal? responden lo mismo.
"¿Dos nombres se refieren a la misma caja, y no a dos cajas con el mismo contenido?" ; ⇒ eq?
; eq? pregunta por la caja. Con pares, eqv? responde lo mismo; equal? respondería #t también para dos copias.
