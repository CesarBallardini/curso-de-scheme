; fuentes: L99-P70C, UA-T4-2, UA-P08-E1, PDR-RES-101.b, C211-24-Lec20, C211-24-lab15b, WFM-ej-arbol-rotulado, DP-Q2.3-1
; Un árbol n-ario es un nodo con un valor y la lista de sus hijos. La
; lista de hijos es un bosque: una lista de árboles. Cada recorrido son
; dos funciones que se llaman entre sí, una para el árbol y otra para
; el bosque.

; Un nodo con su valor y su bosque de hijos.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; Una hoja es un nodo cuyo bosque de hijos está vacío.
; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; El árbol de L-99: la a con tres hijos, f, c y b.
(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))

ejemplo                                ; ⇒ (a (f (g)) (c) (b (d) (e)))
(nodo-valor ejemplo)                   ; ⇒ a
(nodo-hijos ejemplo)                   ; ⇒ ((f (g)) (c) (b (d) (e)))
(length (nodo-hijos ejemplo))          ; ⇒ 3
(nodo-hoja? ejemplo)                   ; ⇒ #f
(nodo-hoja? (crea-nodo 'c '()))        ; ⇒ #t

; Llegar a la d: el tercer hijo de la raíz, y su primer hijo. Los
; hijos son una lista: list-ref y car son operaciones de la lista, no
; del nodo.
(nodo-valor (car (nodo-hijos (list-ref (nodo-hijos ejemplo) 2)))) ; ⇒ d

; Cantidad de nodos: un nodo es uno más que los nodos de su bosque, y
; un bosque tiene los nodos de su primer árbol más los del resto.
; firma: (arbol-nario-de a) -> natural
(define (cantidad-nodos-nario a)
  (+ 1 (cantidad-nodos-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (cantidad-nodos-bosque b)
  (if (null? b)
      0
      (+ (cantidad-nodos-nario (car b))
         (cantidad-nodos-bosque (cdr b)))))

(cantidad-nodos-nario ejemplo)         ; ⇒ 7
(cantidad-nodos-nario (crea-nodo 'c '())) ; ⇒ 1
(cantidad-nodos-bosque (nodo-hijos ejemplo)) ; ⇒ 6
(cantidad-nodos-bosque '())            ; ⇒ 0

; Un árbol de números, para sumar.
(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

numeros                                ; ⇒ (5 (3 (1) (4) (2)) (8) (6 (7)))

; firma: (arbol-nario-de numero) -> numero
(define (suma-de-nario a)
  (+ (nodo-valor a)
     (suma-de-bosque (nodo-hijos a))))

; firma: (bosque-de numero) -> numero
(define (suma-de-bosque b)
  (if (null? b)
      0
      (+ (suma-de-nario (car b))
         (suma-de-bosque (cdr b)))))

(suma-de-nario numeros)                ; ⇒ 36
(suma-de-nario (crea-nodo 8 '()))      ; ⇒ 8
(suma-de-bosque (nodo-hijos numeros))  ; ⇒ 31

; Altura: una hoja tiene altura 0, y un nodo, uno más que el más alto
; de sus hijos. El bosque vacío tiene altura -1, como el árbol binario
; vacío de la sección 4.2: así una hoja da 1 + -1 = 0.
; firma: (arbol-nario-de a) -> natural
(define (altura-nario a)
  (+ 1 (altura-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> entero
(define (altura-bosque b)
  (if (null? b)
      -1
      (max (altura-nario (car b))
           (altura-bosque (cdr b)))))

(altura-nario ejemplo)                 ; ⇒ 2
(altura-nario numeros)                 ; ⇒ 2
(altura-nario (crea-nodo 'c '()))      ; ⇒ 0
(altura-nario (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '())))))) ; ⇒ 2

; Pertenencia, con and y or: x es el valor del nodo, o está en su
; bosque; y está en un bosque no vacío si está en su primer árbol o en
; el resto.
; firma: a (arbol-nario-de a) -> booleano
(define (pertenece-nario? x a)
  (or (equal? x (nodo-valor a))
      (pertenece-bosque? x (nodo-hijos a))))

; firma: a (bosque-de a) -> booleano
(define (pertenece-bosque? x b)
  (and (not (null? b))
       (or (pertenece-nario? x (car b))
           (pertenece-bosque? x (cdr b)))))

; Un árbol de cadenas: los instrumentos de una orquesta típica.
(define instrumentos
  (crea-nodo "instrumentos"
             (list (crea-nodo "cuerdas"
                              (list (crea-nodo "guitarra" '())
                                    (crea-nodo "violín" '())
                                    (crea-nodo "charango" '())))
                   (crea-nodo "vientos"
                              (list (crea-nodo "quena" '())
                                    (crea-nodo "bandoneón" '())))
                   (crea-nodo "percusión"
                              (list (crea-nodo "bombo" '()))))))

(pertenece-nario? "quena" instrumentos) ; ⇒ #t
(pertenece-nario? "piano" instrumentos) ; ⇒ #f
(pertenece-nario? "vientos" instrumentos) ; ⇒ #t
(pertenece-nario? 'e ejemplo)          ; ⇒ #t
(cantidad-nodos-nario instrumentos)    ; ⇒ 10
(altura-nario instrumentos)            ; ⇒ 2

; Otra representación: el nodo como lista de dos elementos, el valor y
; la lista de hijos. Se vuelven a definir las funciones de la barrera, y
; nada más.
(define (crea-nodo v hijos)
  (list v hijos))

(define (nodo-valor a)
  (car a))

(define (nodo-hijos a)
  (cadr a))

; El árbol se vuelve a armar con el constructor nuevo.
(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))

ejemplo                                ; ⇒ (a ((f ((g ()))) (c ()) (b ((d ()) (e ())))))
(cantidad-nodos-nario ejemplo)         ; ⇒ 7
(altura-nario ejemplo)                 ; ⇒ 2
(pertenece-nario? 'e ejemplo)          ; ⇒ #t
(nodo-hoja? (crea-nodo 'c '()))        ; ⇒ #t
