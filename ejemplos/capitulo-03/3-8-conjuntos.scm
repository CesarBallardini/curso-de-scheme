; fuentes: ML-4-ej1, ML-4.1, ML-4.4, ML-4.7, ML-4-ej3, HtDP2e-ej-160, TLS-set?, CS017-F07-Lab08, DP-ej-sin-if
; Un conjunto finito no tiene orden ni repetidos. Sus operaciones básicas
; son cuatro: el conjunto vacío, agregar un elemento, preguntar si un
; elemento pertenece y contar los elementos. Aquí, dos representaciones
; con listas que ofrecen las mismas operaciones.

; pertenece?, de la sección 3.2: sirve para las dos representaciones.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; El conjunto vacío es la lista vacía en las dos representaciones.
(define conjunto-vacio '())

; Primera representación: una lista que puede tener repetidos. Agregar
; es poner adelante, sin preguntar.
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado-con-repetidos x s)
  (cons x s))

(define colores
  (agregado-con-repetidos
   'rojo
   (agregado-con-repetidos 'azul (agregado-con-repetidos 'rojo conjunto-vacio))))

colores                                        ; ⇒ (rojo azul rojo)
(pertenece? 'azul colores)                     ; ⇒ #t
(pertenece? 'verde colores)                    ; ⇒ #f

; El conjunto tiene dos colores, pero la lista tiene tres elementos: en
; esta representación, el cardinal no es el largo.
(length colores)                               ; ⇒ 3

; Segunda representación: una lista sin repetidos. Agregar pregunta
; antes: si x ya está, el conjunto queda igual.
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; Sin repetidos, el cardinal es el largo.
; firma: (conjunto-de a) -> natural
(define (cardinal s)
  (length s))

(define colores-sin-repetidos
  (agregado 'rojo (agregado 'azul (agregado 'rojo conjunto-vacio))))

colores-sin-repetidos                          ; ⇒ (azul rojo)
(cardinal colores-sin-repetidos)               ; ⇒ 2
(pertenece? 'azul colores-sin-repetidos)       ; ⇒ #t

; Dos leyes de la especificación, que cualquier representación cumple:
; nada pertenece al vacío, y x pertenece al conjunto que se le agregó.
(pertenece? 'verde conjunto-vacio)             ; ⇒ #f
(pertenece? 'verde (agregado 'verde colores-sin-repetidos)) ; ⇒ #t

; El mismo conjunto, dos listas distintas: el orden en que se agrega
; cambia la lista, pero no el conjunto.
(agregado 1 (agregado 2 conjunto-vacio))       ; ⇒ (1 2)
(agregado 2 (agregado 1 conjunto-vacio))       ; ⇒ (2 1)
(equal? (agregado 1 (agregado 2 conjunto-vacio))
        (agregado 2 (agregado 1 conjunto-vacio))) ; ⇒ #f

; conjunto?: si la lista no tiene repetidos, es decir, si representa un
; conjunto en la segunda representación. Un elemento que vuelve a
; aparecer en el resto la descalifica.
; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

(conjunto? '(manzana pera durazno))            ; ⇒ #t
(conjunto? '(manzana 3 pera 4 9 manzana 3 4))  ; ⇒ #f
(conjunto? '(3 pera 4 9 manzana))              ; ⇒ #t
(conjunto? '())                                ; ⇒ #t
(conjunto? colores)                            ; ⇒ #f
(conjunto? colores-sin-repetidos)              ; ⇒ #t

; La misma pregunta en una fórmula: la vacía, o un primero que no vuelve
; a aparecer y un resto sin repetidos.
; firma: (lista-de a) -> booleano
(define (conjunto-con-and? l)
  (or (null? l)
      (and (not (pertenece? (car l) (cdr l)))
           (conjunto-con-and? (cdr l)))))

(conjunto-con-and? '(manzana 3 pera 4 9 manzana 3 4)) ; ⇒ #f
(conjunto-con-and? '(manzana pera durazno))    ; ⇒ #t
