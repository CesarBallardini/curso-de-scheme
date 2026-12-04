; fuentes: CS3-sp92-mt1-P4b
;;; propuesto
; sufijos-no-vacios: los sufijos de l que no son la lista vacía, del más
; largo (l misma) al más corto. Usados como tabla, hacen que assoc
; devuelva lo mismo que member: (assoc x (sufijos-no-vacios l)) vale lo
; mismo que (member x l), para cualquier x.
; (sufijos-no-vacios '(a b c)) ; ⇒ ((a b c) (b c) (c))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos-no-vacios l)
  ...)
;;; solucion
; Los sufijos no vacíos de l son l misma y los del cdr; la vacía no
; tiene ninguno.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos-no-vacios l)
  (if (null? l)
      '()
      (cons l (sufijos-no-vacios (cdr l)))))
;;; alternativa con-member
; Cada sufijo es lo que devuelve member para su primer elemento, pero
; con repetidos member encuentra siempre la primera aparición: hay que
; recorrer las posiciones, no los valores. Esta versión recorre l con
; un índice y toma la cola con list-tail.
; firma: (lista-de a) natural -> (lista-de (lista-de a))
(define (sufijos-desde l k)
  (if (= k (length l))
      '()
      (cons (list-tail l k) (sufijos-desde l (+ k 1)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos-no-vacios l)
  (sufijos-desde l 0))
;;; pruebas
(probar "tres elementos" (sufijos-no-vacios '(a b c)) '((a b c) (b c) (c)))
(probar "la vacía" (sufijos-no-vacios '()) '())
(probar "un elemento" (sufijos-no-vacios '(7)) '((7)))
(probar "assoc como member, una clave del medio"
        (assoc 'martes (sufijos-no-vacios '(lunes martes miercoles jueves)))
        (member 'martes '(lunes martes miercoles jueves)))
(probar "assoc como member, una clave que no está"
        (assoc 'domingo (sufijos-no-vacios '(lunes martes miercoles jueves)))
        #f)
(probar "con repetidos, la primera aparición"
        (assoc 'a (sufijos-no-vacios '(b a c a)))
        '(a c a))
(probar "los sufijos son la misma lista, no copias"
        (let ((l '(1 2 3)))
          (eq? (car (cdr (sufijos-no-vacios l))) (cdr l)))
        #t)
;;; contexto
(define l '(a b c d))
;;; predecir
(member 'c l)                                  ; ⇒ (c d)
; member devuelve la cola de l que empieza en la c.
(assoc 'c '((c d)))                            ; ⇒ (c d)
; El par (c d) tiene la c en el car: assoc lo devuelve entero.
(assoc 'c '((c . d)))                          ; ⇒ (c . d)
; Este par tiene la d en el cdr, no la lista (d): no es la cola de l.
(assoc 'd '((c d)))                            ; ⇒ #f
; assoc solo mira el car de cada par: la d del cdr no es una clave.
(assoc 'z '((a b) ()))                         ; ⇒ error
; La lista vacía no es un par: assoc no puede tomar su car. Por eso los sufijos de la tabla no incluyen la vacía.
;;; escribir
; ? Una tabla de un solo par con la que (assoc 'c tabla) vale lo mismo
;   que (member 'c l).
'((c d))
; El par tiene que tener la c en el car y la lista (d) en el cdr: el par (c . (d)), que se escribe (c d).
; ? Una tabla con un par por cada elemento de l, en el orden de l, con
;   la que (assoc x tabla) vale lo mismo que (member x l) para cualquier
;   x.
'((a b c d) (b c d) (c d) (d))
; Los sufijos no vacíos de l: cada uno es un par cuyo car es un elemento de l, y su valor es el resto de l desde ese elemento.
