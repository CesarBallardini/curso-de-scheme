; fuentes: CA-ej-bst-preorder, CA-8.5, HtDP2e-ej-324, FRSF-guia2-ej11, FRSF-guia2-ej12, FRSF-guia2-ej13
; Recorrer un árbol es visitar todos sus nodos y listar sus valores. Los
; tres órdenes clásicos difieren en un solo lugar: dónde va la raíz.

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

(define ejemplo
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))

; preorden: la raíz, después el izquierdo, después el derecho.
; firma: (arbol-de a) -> (lista-de a)
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; inorden: el izquierdo, la raíz, el derecho.
; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; posorden: el izquierdo, el derecho, y al final la raíz.
; firma: (arbol-de a) -> (lista-de a)
(define (posorden a)
  (if (arbol-vacio? a)
      '()
      (append (posorden (arbol-izq a))
              (posorden (arbol-der a))
              (list (arbol-raiz a)))))

(preorden ejemplo)                     ; ⇒ (6 2 7 4 9)
(inorden ejemplo)                      ; ⇒ (7 2 4 6 9)
(posorden ejemplo)                     ; ⇒ (7 4 2 9 6)
(preorden (crea-hoja 3))               ; ⇒ (3)
(posorden arbol-vacio)                 ; ⇒ ()

; En un árbol de búsqueda, cada valor del izquierdo es menor que la raíz
; y cada valor del derecho es mayor. Su inorden sale ordenado: es lo que
; aprovecha la sección 4.3.
(define de-busqueda
  (crea-arbol 6
              (crea-arbol 3 (crea-hoja 1) (crea-hoja 4))
              (crea-arbol 8 arbol-vacio (crea-hoja 9))))

(inorden de-busqueda)                  ; ⇒ (1 3 4 6 8 9)
(preorden de-busqueda)                 ; ⇒ (6 3 1 4 8 9)

; preorden-sobre: el preorden de a, puesto delante de la lista resto.
; Recorre primero el derecho sobre resto, y después el izquierdo sobre
; lo que quedó: no hace ningún append.
; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (preorden-sobre a resto)
  (if (arbol-vacio? a)
      resto
      (cons (arbol-raiz a)
            (preorden-sobre (arbol-izq a)
                            (preorden-sobre (arbol-der a) resto)))))

(preorden-sobre ejemplo '(fin))        ; ⇒ (6 2 7 4 9 fin)
(preorden-sobre ejemplo '())           ; ⇒ (6 2 7 4 9)
(equal? (preorden-sobre de-busqueda '()) (preorden de-busqueda)) ; ⇒ #t
