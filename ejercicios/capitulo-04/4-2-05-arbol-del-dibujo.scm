; fuentes: CS3-fa96-mt2-P5, HtDP2e-ej-322
; Escribir como dato el árbol de un dibujo, en las dos notaciones del
; vacío, y predecir si un número está en un árbol dibujado.
;;; contexto
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: a (arbol-de a) -> booleano
(define (pertenece-arbol? x a)
  (and (not (arbol-vacio? a))
       (or (equal? x (arbol-raiz a))
           (pertenece-arbol? x (arbol-izq a))
           (pertenece-arbol? x (arbol-der a)))))

(define p
  (crea-arbol 6
              (crea-arbol 9 (crea-hoja 2) (crea-hoja 7))
              (crea-arbol 1 arbol-vacio (crea-hoja 5))))

(define q
  (crea-arbol 4
              (crea-arbol 8 arbol-vacio (crea-hoja 3))
              arbol-vacio))
;;; escribir
; Cada árbol dibujado, escrito como la lista (valor izq der), citada.
; ? El árbol A, con () como árbol vacío.
'(8 (3 (1 () ()) ()) (5 (4 () ()) (2 () ())))
; El 8 es la raíz. Su izquierdo es el 3, que tiene un solo hijo, el 1, a la izquierda: (3 (1 () ()) ()), con el derecho vacío. Su derecho es el 5, con dos hojas, el 4 y el 2.
; ? El árbol A otra vez, con nil como árbol vacío.
'(8 (3 (1 nil nil) nil) (5 (4 nil nil) (2 nil nil)))
; La misma lista con cada () cambiado por nil: siete vacíos, dos por cada una de las tres hojas y uno a la derecha del 3.
; ? El árbol B, con () como árbol vacío.
'(a () (b (c () ()) ()))
; La raíz a tiene solo el hijo derecho, así que su izquierdo es (). El b tiene solo el hijo izquierdo, la hoja c, y su derecho es ().
; ? El árbol C, con nil como árbol vacío.
'(10 (20 nil (40 nil nil)) (30 nil nil))
; El 20 tiene solo el hijo derecho, el 40: su izquierdo es nil. El 30 es una hoja.
;;; predecir
; Con los árboles p y q del contexto, dibujados en el enunciado.
(pertenece-arbol? 6 p)                         ; ⇒ #t
; Es la raíz: la primera pregunta del or ya responde.
(pertenece-arbol? 7 p)                         ; ⇒ #t
; No está en la raíz; la búsqueda baja al izquierdo, el 9, y en él al derecho, la hoja 7.
(pertenece-arbol? 5 p)                         ; ⇒ #t
; Recorre todo el izquierdo sin encontrarlo, y después lo halla en el derecho del 1.
(pertenece-arbol? 4 p)                         ; ⇒ #f
; Ningún nodo de p tiene el 4: la búsqueda visita los seis nodos, y cada vacío responde #f.
(pertenece-arbol? 3 q)                         ; ⇒ #t
; El 3 es la hoja derecha del 8, el hijo izquierdo de la raíz.
(pertenece-arbol? 2 q)                         ; ⇒ #f
; El 2 está en p, no en q.
(pertenece-arbol? 1 arbol-vacio)               ; ⇒ #f
; El árbol vacío no tiene ningún valor: el and responde #f sin mirar más.
(pertenece-arbol? '(2 () ()) p)                ; ⇒ #f
; La hoja del 2 es un subárbol de p, no uno de sus valores: pertenece-arbol? compara x solo con las raíces, y ninguna raíz es la lista (2 () ()).
