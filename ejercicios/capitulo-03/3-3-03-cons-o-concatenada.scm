; fuentes: ML-3.9, ML-3.13, 6037-rec2
; Primero, elegir qué constructor resuelve cada pedido, con las listas
; compras = (yerba pan) y extras = (queso dulce). Después, predecir qué
; devuelve cada uno.
;;; contexto
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))
(define compras '(yerba pan))
(define extras '(queso dulce))
;;; clasificar
; ¿Con cuál se escribe, en una sola llamada?
; opciones: cons, list, concatenada
"Agregar el símbolo azucar adelante de compras."   ; ⇒ cons
; cons recibe un elemento y una lista, y pone el elemento adelante: (cons 'azucar compras).
"Juntar compras y extras en una sola lista de cuatro elementos." ; ⇒ concatenada
; concatenada recibe dos listas y devuelve los elementos de las dos: (concatenada compras extras).
"Armar una lista con los números 3 y 4."            ; ⇒ list
; list recibe los elementos que haya y arma una lista con ellos: (list 3 4).
"Una lista de dos elementos: la lista compras y la lista extras." ; ⇒ list
; Cada argumento de list es un elemento del resultado, aunque sea una lista: (list compras extras).
"Agregar la lista (1 2) como primer elemento de compras." ; ⇒ cons
; El primer argumento de cons es un elemento, y puede ser una lista: (cons '(1 2) compras) da ((1 2) yerba pan).
"La lista compras con los elementos de (sal) al final." ; ⇒ concatenada
; Se juntan dos listas, compras y (sal): (concatenada compras '(sal)).
;;; predecir
(cons compras extras)                          ; ⇒ ((yerba pan) queso dulce)
; cons pone su primer argumento, la lista entera, como primer elemento de extras.
(list compras extras)                          ; ⇒ ((yerba pan) (queso dulce))
; list arma una lista de dos elementos, y cada uno es una lista.
(concatenada compras extras)                   ; ⇒ (yerba pan queso dulce)
; Los elementos de compras, seguidos de los de extras.
(append compras extras)                        ; ⇒ (yerba pan queso dulce)
; append, de R5RS, hace lo mismo que concatenada.
(length (cons compras extras))                 ; ⇒ 3
; Un elemento, la lista compras, más los dos de extras.
(length (list compras extras))                 ; ⇒ 2
; Dos elementos, uno por argumento de list.
(concatenada compras 'sal)                     ; ⇒ (yerba pan . sal)
; La segunda no se mira nunca: termina en el lugar de la vacía, y el último cdr es sal, no (). El resultado es un par con punto, no una lista.
(concatenada 'sal compras)                     ; ⇒ error
; La primera tiene que ser una lista: sal no es vacía, y su car no existe.
(concatenada '(1 . 2) '(3))                    ; ⇒ error
; El primer paso pone 1 adelante; el segundo recibe 2, que no es vacía ni un par, y su car es un error.
