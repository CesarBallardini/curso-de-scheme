; fuentes: FRBA-Final-2017
; Un depósito guarda su inventario como una lista de pares: la cantidad de
; cada producto y su nombre. misterio recorre esa lista. Predecir el valor
; de tres llamadas, y después elegir el nombre que dice lo que devuelve.
;;; contexto
(define (misterio inventario)
  (cond ((null? inventario) #t)
        ((> (car (car inventario)) 0) (misterio (cdr inventario)))
        (else #f)))
;;; predecir
(misterio '((12 . yerba) (3 . azucar)))        ; ⇒ #t
; El 12 es mayor que 0, así que la respuesta es la de (misterio '((3 . azucar))); el 3 también, y queda (misterio '()), que vale #t.
(misterio '((12 . yerba) (0 . cafe) (3 . azucar))) ; ⇒ #f
; Después del 12, el segundo par tiene 0: la segunda cláusula no se cumple y la del else responde #f, sin mirar el azúcar.
(misterio '())                                 ; ⇒ #t
; Un inventario vacío: la primera cláusula. No hay ningún producto sin stock.
(misterio '((-2 . te) (5 . mate)))             ; ⇒ #f
; El primer par ya tiene una cantidad que no es positiva.
;;; clasificar
; El nombre que dice lo que devuelve misterio.
; opciones: cantidades-positivas?, alguna-cantidad-positiva?, primera-cantidad-positiva?, sin-ceros?
"misterio"                                     ; ⇒ cantidades-positivas?
; Devuelve #t si todas las cantidades son mayores que 0, y #f si alguna no lo es. sin-ceros? no sirve: con -2, que no es cero, misterio da #f.
