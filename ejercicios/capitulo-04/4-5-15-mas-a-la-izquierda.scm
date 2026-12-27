; fuentes: TLS-leftmost, RFSE-ej-ff
;;; propuesto
; primera-hoja: la hoja de más a la izquierda de una S-expresión
; cualquiera. Un átomo, '() incluida, es su propia hoja; la de un par es
; la primera hoja de su car. Dos preguntas, sobre x entera.
; (primera-hoja '((mate) cocido)) ; ⇒ mate
; (primera-hoja 'sol) ; ⇒ sol
; (primera-hoja '()) ; ⇒ ()

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion -> atomo
(define (primera-hoja x)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Un átomo es la respuesta; de un par se mira el car. Nunca hace falta el
; cdr: la hoja de más a la izquierda está siempre en el car.
; firma: s-expresion -> atomo
(define (primera-hoja x)
  (if (atomo? x)
      x
      (primera-hoja (car x))))
;;; alternativa con-primer-atomo
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; primer-atomo, la de la tabla, recibe listas no vacías. primera-hoja la
; usa con los pares y resuelve aparte los átomos.
; firma: (lista-de s-expresion) -> atomo
(define (primer-atomo l)
  (cond ((atomo? (car l)) (car l))
        (else (primer-atomo (car l)))))

; firma: s-expresion -> atomo
(define (primera-hoja x)
  (if (atomo? x)
      x
      (primer-atomo x)))
;;; pruebas
(probar "un átomo en el car" (primera-hoja '(sol luna)) 'sol)
(probar "una lista en el car" (primera-hoja '((mate) cocido)) 'mate)
(probar "muy adentro" (primera-hoja '((((te)) con) limon)) 'te)
(probar "un átomo suelto" (primera-hoja 'sol) 'sol)
(probar "un número suelto" (primera-hoja 42) 42)
(probar "la lista vacía es un átomo" (primera-hoja '()) '())
(probar "una lista vacía primero" (primera-hoja '((() cuatro) 17)) '())
;;; contexto
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; primer-atomo: el átomo de más a la izquierda de una lista no vacía,
; con dos preguntas.
; firma: (lista-de s-expresion) -> atomo
(define (primer-atomo l)
  (cond ((atomo? (car l)) (car l))
        (else (primer-atomo (car l)))))
;;; predecir
; Parte A. Con atomo? y primer-atomo ya escritos.
(primer-atomo '((mate) (con (leche)) tostadas))  ; ⇒ mate
; El car es (mate), una lista: se busca en ella, y su car, mate, es un átomo.
(primer-atomo '((((te)) con) limon))             ; ⇒ te
; Baja tres veces por el car: a (((te)) con), a ((te)) y a (te), cuyo car, te, es un átomo. El resto de la lista no se mira nunca.
(primer-atomo '(((() cuatro)) 17 (diecisiete)))  ; ⇒ ()
; Baja dos veces y llega a (() cuatro), cuyo car es (). Para atomo?, la lista vacía es un átomo, y es la respuesta. Con el átomo de The Little Schemer, que no incluye (), la búsqueda bajaría a () y pediría su car: no hay respuesta.
(primer-atomo '())                               ; ⇒ error
; La primera pregunta pide (car '()), y la lista vacía no tiene car.
(primer-atomo 'sol)                              ; ⇒ error
; sol no es una lista: (car 'sol) es un error. primer-atomo recibe listas no vacías.
;;; clasificar
; Parte B. ¿Verdadero o falso?
; opciones: verdadero, falso
"Con el atomo? del curso, primer-atomo responde con cualquier lista no vacía." ; ⇒ verdadero
; Si el car es un átomo, responde; si es un par, la llamada recibe ese par, que es otra lista no vacía. Nunca llega a pedir el car de la lista vacía.
"Con el átomo de The Little Schemer, que no incluye la lista vacía, primer-atomo responde con cualquier lista no vacía." ; ⇒ falso
; Con ese átomo, la () de la tercera fila no es un átomo: la búsqueda baja a ella y pide su car. El dominio se achica a las listas no vacías que no contienen la lista vacía.
"Le alcanzan dos preguntas porque nunca recurre sobre el cdr." ; ⇒ verdadero
; La hoja de más a la izquierda está siempre en el car, así que el resto no se mira. Las tres preguntas de la plantilla hacen falta cuando se recorre también el cdr, que puede llegar a ser la lista vacía.
"Le falta la pregunta (null? l), y por eso da error con '()." ; ⇒ falso
; La lista vacía no está en el dominio: no tiene un átomo de más a la izquierda, y ninguna respuesta sería correcta. Ninguna llamada recursiva la recibe, así que la pregunta no le falta: el error está en la llamada.
