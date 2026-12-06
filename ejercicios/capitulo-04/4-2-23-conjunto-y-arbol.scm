; fuentes: CS3-fa00-f-P3a, CS3-fa00-f-P3b
; Un conjunto es una lista sin repetidos, armada con agregado desde
; conjunto-vacio (sección 3.8). Un árbol es el vacío o una lista de tres
; elementos cuyos dos últimos son árboles (arbol?, de la sección 4.2).
; Un mismo dato puede ser las dos cosas a la vez.
;;; contexto
(define conjunto-vacio '())

(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

(define (arbol? x)
  (or (null? x)
      (and (list? x)
           (= (length x) 3)
           (arbol? (cadr x))
           (arbol? (caddr x)))))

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

(define (suma-de-arbol a)
  (if (arbol-vacio? a)
      0
      (+ (arbol-raiz a)
         (suma-de-arbol (arbol-izq a))
         (suma-de-arbol (arbol-der a)))))
;;; predecir
; ¿Conjunto, árbol, o las dos cosas?
(agregado 3 (agregado 5 (agregado 7 conjunto-vacio)))               ; ⇒ (3 5 7)
; agregado pone cada elemento nuevo adelante: el último agregado, el 3, queda primero.
(arbol? (agregado 3 (agregado 5 (agregado 7 conjunto-vacio))))      ; ⇒ #f
; Tiene tres elementos, pero el 5 y el 7 no son árboles: un número no es ni el vacío ni una lista de tres.
(arbol? conjunto-vacio)                                             ; ⇒ #t
; El conjunto vacío es la lista vacía, y la lista vacía es el árbol vacío.
(agregado 1 (agregado '() (agregado '() conjunto-vacio)))           ; ⇒ (1 ())
; El segundo () ya pertenece al conjunto: agregado lo devuelve igual, y quedan dos elementos.
(arbol? (agregado 1 (agregado '() (agregado '() conjunto-vacio)))) ; ⇒ #f
; La lista (1 ()) tiene dos elementos, y un árbol no vacío tiene tres.
(arbol? (agregado 4 (agregado '() (agregado '(2 () ()) conjunto-vacio)))) ; ⇒ #t
; Es (4 () (2 () ())): una raíz 4, el izquierdo vacío y una hoja 2 a la derecha.
(arbol? (agregado '(2 () ()) (agregado 4 (agregado '() conjunto-vacio)))) ; ⇒ #f
; Los mismos tres elementos en otro orden: ((2 () ()) 4 ()). Como conjunto es el mismo; como árbol, el 4 está en el lugar del izquierdo y no es un árbol.
(suma-de-arbol (agregado 4 (agregado '() (agregado '(2 () ()) conjunto-vacio)))) ; ⇒ 6
; suma-de-arbol lo lee como el árbol (4 () (2 () ())): 4 + 2.
(agregado 5 (agregado (crea-hoja 2) (agregado (crea-hoja 2) conjunto-vacio))) ; ⇒ (5 (2 () ()))
; Las dos hojas son iguales según equal?, así que la segunda no entra: un árbol con dos subárboles iguales no puede ser un conjunto.
;;; escribir
; ? Con agregado, conjunto-vacio y datos escritos con quote, un conjunto
;   no vacío que también sea un árbol según arbol?, cuyos valores de nodo
;   sean enteros positivos, con la menor suma de valores posible y con su
;   único hijo a la derecha.
(agregado 1 (agregado '() (agregado '(1 () ()) conjunto-vacio)))
; Sus elementos son 1, () y (1 () ()), tres datos distintos. La suma es 2: la raíz y la hoja valen 1, el menor entero positivo.
; ? El mismo conjunto, pero con su único hijo a la izquierda.
(agregado 1 (agregado '(1 () ()) (agregado '() conjunto-vacio)))
; Los mismos elementos agregados en otro orden: (1 (1 () ()) ()).
; ? El árbol que resulta del primer pedido, escrito como dato con quote.
'(1 () (1 () ()))
; La raíz 1, el izquierdo vacío y la hoja 1 a la derecha.
; ? El mismo árbol, escrito con crea-arbol, crea-hoja y arbol-vacio.
(crea-arbol 1 arbol-vacio (crea-hoja 1))
; Los constructores dan la misma lista que el dato.
; ? Como el primer pedido, pero con todos los valores de nodo distintos
;   y la raíz menor que su hijo.
(agregado 1 (agregado '() (agregado '(2 () ()) conjunto-vacio)))
; Dos valores positivos distintos suman por lo menos 1 + 2 = 3.
