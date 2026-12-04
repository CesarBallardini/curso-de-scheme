; fuentes: ML-2.18
; Toda lista se escribe de una sola manera: o es '(), o es (cons x s) para
; un solo x y un solo s. La demostración encadena las tres del ejercicio
; 2-7-09.
;;; clasificar
; Elegir lo que justifica cada paso, o «no vale» si el paso es falso.
; opciones: la definición de lista, la vacía no es un cons, primeros distintos dan cons distintos, restos distintos dan cons distintos, no vale
"Toda lista l es '(), o un par cuyo cdr es una lista: l = (cons (car l) (cdr l))" ; ⇒ la definición de lista
; Que haya por lo menos una manera de escribirla: la de la sección 1.3, con la ley del rearmado para el caso del par.
"Si l = '(), l no es también un cons"          ; ⇒ la vacía no es un cons
; Las dos maneras no se mezclan: una lista no puede ser vacía y un cons a la vez.
"Si l = (cons x s) y l = (cons y t), entonces x = y" ; ⇒ primeros distintos dan cons distintos
; Si x fuera distinto de y, los dos cons serían distintos, y no podrían ser los dos iguales a l.
"Si l = (cons x s) y l = (cons y t), entonces s = t" ; ⇒ restos distintos dan cons distintos
; Lo mismo con los restos. Con este paso y el anterior, la manera de escribir l como cons es única.
"Si l = (cons x s) y l = (cons y t), entonces x = t" ; ⇒ no vale
; x es un elemento y t es una lista: no hay ninguna razón para que sean iguales.
"Si (cdr l) = (cdr m), entonces l = m"         ; ⇒ no vale
; '(1 9) y '(2 9) tienen el mismo cdr y son distintas: hace falta que coincidan también los car.
;;; escribir
; ? La única manera de escribir '(a (b)) con cons, símbolos citados y '().
(cons 'a (cons (cons 'b '()) '()))
; El segundo elemento es la lista (b), que también se escribe con cons. Verificar compara el valor, (a (b)): no ve si la expresión usa solo cons.
