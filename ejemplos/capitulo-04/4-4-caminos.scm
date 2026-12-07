; fuentes: PY-sp21-ep07.find-in-tree, SS-ej-arbol-de-lugares
; Caminos en un árbol n-ario: la lista de los caminos de la raíz a cada
; hoja, y el camino hasta un valor buscado. Un camino es la lista de los
; valores por los que pasa, empezando por la raíz.

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))

; Cada camino de una lista de caminos, con v adelante.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (con-raiz-adelante v caminos)
  (if (null? caminos)
      '()
      (cons (cons v (car caminos))
            (con-raiz-adelante v (cdr caminos)))))

(con-raiz-adelante 'b '((d) (e)))      ; ⇒ ((b d) (b e))
(con-raiz-adelante 'b '())             ; ⇒ ()

; Los caminos de la raíz a cada hoja. Una hoja tiene un solo camino, el
; que la contiene solo a ella. Un nodo con hijos tiene los caminos de
; su bosque, cada uno con el valor del nodo adelante.
; firma: (arbol-nario-de a) -> (lista-de (lista-de a))
(define (caminos a)
  (if (nodo-hoja? a)
      (list (list (nodo-valor a)))
      (con-raiz-adelante (nodo-valor a)
                         (caminos-bosque (nodo-hijos a)))))

; Los caminos de un bosque: los del primer árbol, y después los del
; resto.
; firma: (bosque-de a) -> (lista-de (lista-de a))
(define (caminos-bosque b)
  (if (null? b)
      '()
      (append (caminos (car b))
              (caminos-bosque (cdr b)))))

(caminos (crea-nodo 'c '()))           ; ⇒ ((c))
(caminos (crea-nodo 'b (list (crea-nodo 'd '()) (crea-nodo 'e '())))) ; ⇒ ((b d) (b e))
(caminos ejemplo)                      ; ⇒ ((a f g) (a c) (a b d) (a b e))
(length (caminos ejemplo))             ; ⇒ 4

; El camino desde la raíz hasta x, o () si x no está. Un camino que
; llega a x nunca está vacío: tiene al menos a x. Por eso () sirve de
; respuesta «no está».
; firma: a (arbol-nario-de a) -> (lista-de a)
(define (camino-hasta x a)
  (if (equal? x (nodo-valor a))
      (list x)
      (let ((resto (camino-hasta-bosque x (nodo-hijos a))))
        (if (null? resto)
            '()
            (cons (nodo-valor a) resto)))))

; El camino hasta x en el primer árbol del bosque que lo tenga, o ().
; firma: a (bosque-de a) -> (lista-de a)
(define (camino-hasta-bosque x b)
  (if (null? b)
      '()
      (let ((encontrado (camino-hasta x (car b))))
        (if (null? encontrado)
            (camino-hasta-bosque x (cdr b))
            encontrado))))

(camino-hasta 'd ejemplo)              ; ⇒ (a b d)
(camino-hasta 'g ejemplo)              ; ⇒ (a f g)
(camino-hasta 'a ejemplo)              ; ⇒ (a)
(camino-hasta 'b ejemplo)              ; ⇒ (a b)
(camino-hasta 'z ejemplo)              ; ⇒ ()

; Con un valor repetido, el camino es el del primero que aparece en
; preorden.
(define repetido
  (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 7 '())))
                     (crea-nodo 7 '()))))

(camino-hasta 7 repetido)              ; ⇒ (1 2 7)
(caminos repetido)                     ; ⇒ ((1 2 7) (1 7))
