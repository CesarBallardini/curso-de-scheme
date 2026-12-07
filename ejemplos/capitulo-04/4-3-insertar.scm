; fuentes: CA-8.6, HtDP2e-ej-326, COMP210-S03-Ex2-1, UCO-T6-ABB, HtDP1e-ext-8, ML-3-ej11, UA-P08-E7, RFSE-ej-estructura-de-listas, MIC-ej-agregar-en-arbol
; Insertar en un árbol de búsqueda devuelve un árbol nuevo. Se copian
; solo los nodos del camino que baja hasta el lugar del valor nuevo;
; el resto lo comparten el árbol viejo y el nuevo.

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

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

(define abb
  (crea-arbol 8
              (crea-arbol 3
                          (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))

; insertado: el árbol de búsqueda a con x agregado. Si x ya está, el
; árbol queda igual: guarda un conjunto, sin repetidos. En el vacío, x
; es una hoja; si no, se arma un nodo nuevo con la misma raíz, el
; subárbol del lado de x reemplazado por su versión con x, y el otro
; subárbol tal como estaba.
; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (insertado x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((= x (arbol-raiz a)) a)
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (insertado x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado x (arbol-der a))))))

(insertado 5 arbol-vacio)              ; ⇒ (5 () ())
(insertado 2 (insertado 9 (crea-hoja 5))) ; ⇒ (5 (2 () ()) (9 () ()))

(define nuevo (insertado 7 abb))

nuevo        ; ⇒ (8 (3 (1 () ()) (6 (4 () ()) (7 () ()))) (12 (10 () ()) (15 () ())))
abb          ; ⇒ (8 (3 (1 () ()) (6 (4 () ()) ())) (12 (10 () ()) (15 () ())))
(inorden nuevo)                        ; ⇒ (1 3 4 6 7 8 10 12 15)

; eq? dice si dos pares son el mismo par de la memoria, no dos copias
; iguales. El derecho del 8 es el mismo en los dos árboles; el
; izquierdo, no: el 3 es una copia nueva, y también el 6.
(eq? (arbol-der nuevo) (arbol-der abb))                         ; ⇒ #t
(eq? (arbol-izq nuevo) (arbol-izq abb))                         ; ⇒ #f
(eq? (arbol-izq (arbol-izq nuevo)) (arbol-izq (arbol-izq abb))) ; ⇒ #t
(equal? (arbol-izq nuevo) (arbol-izq abb))                      ; ⇒ #f

; Insertar un valor que ya está da un árbol igual, aunque el camino
; hasta él se haya copiado.
(equal? (insertado 6 abb) abb)         ; ⇒ #t
(eq? (insertado 6 abb) abb)            ; ⇒ #f
