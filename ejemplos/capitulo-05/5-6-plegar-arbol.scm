; fuentes: L13-ej5, WFM-ej-plegar-reemplaza, DP-6.1-3
; Primera parte: el árbol binario de la sección 4.2, con su barrera.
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

; suma-de-arbol, de la sección 4.2. cantidad-nodos tiene la misma forma:
; cambian el valor del vacío y la cuenta que junta la raíz con los
; resultados de los dos subárboles.
; firma: (arbol-de numero) -> numero
(define (suma-de-arbol a)
  (if (arbol-vacio? a)
      0
      (+ (arbol-raiz a)
         (suma-de-arbol (arbol-izq a))
         (suma-de-arbol (arbol-der a)))))

(suma-de-arbol ejemplo)                        ; ⇒ 28

; Las dos cosas que cambian pasan a ser parámetros. f recibe la raíz y
; los resultados de plegar el subárbol izquierdo y el derecho; inicial
; es el valor del árbol vacío.
; firma: (a b b -> b) b (arbol-de a) -> b
(define (plegar-arbol f inicial a)
  (if (arbol-vacio? a)
      inicial
      (f (arbol-raiz a)
         (plegar-arbol f inicial (arbol-izq a))
         (plegar-arbol f inicial (arbol-der a)))))

; La suma, la cantidad de nodos y la altura de la sección 4.2.
(plegar-arbol (lambda (r i d) (+ r i d)) 0 ejemplo) ; ⇒ 28
(plegar-arbol (lambda (r i d) (+ 1 i d)) 0 ejemplo) ; ⇒ 5
(plegar-arbol (lambda (r i d) (+ 1 (max i d))) -1 ejemplo) ; ⇒ 2
(plegar-arbol (lambda (r i d) (+ 1 i d)) 0 arbol-vacio) ; ⇒ 0

; Con crea-arbol y el vacío, el plegado rearma el mismo árbol: cada
; constructor se cambia por f o por inicial.
(plegar-arbol crea-arbol arbol-vacio ejemplo)  ; ⇒ (6 (2 (7 () ()) (4 () ())) (9 () ()))

; Tres usos que devuelven otra cosa que un número: los cuadrados de los
; valores, el espejo de la sección 4.2 y el recorrido en inorden.
(plegar-arbol (lambda (r i d) (crea-arbol (* r r) i d)) arbol-vacio ejemplo) ; ⇒ (36 (4 (49 () ()) (16 () ())) (81 () ()))
(plegar-arbol (lambda (r i d) (crea-arbol r d i)) arbol-vacio ejemplo) ; ⇒ (6 (9 () ()) (2 (4 () ()) (7 () ())))
(plegar-arbol (lambda (r i d) (append i (list r) d)) '() ejemplo) ; ⇒ (7 2 4 6 9)

; Segunda parte: el árbol n-ario de la sección 4.4, con su barrera.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

; Un nodo n-ario no tiene dos subárboles sino una lista de hijos. map
; pliega cada hijo, y f recibe el valor del nodo y la lista de esos
; resultados. El árbol no tiene vacío: una hoja da la lista vacía.
; firma: (a (lista-de b) -> b) (arbol-nario-de a) -> b
(define (plegar-arbol-nario f a)
  (f (nodo-valor a)
     (map (lambda (hijo) (plegar-arbol-nario f hijo))
          (nodo-hijos a))))

; La lista de resultados se junta con un plegado de listas.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; La cantidad de nodos, la suma y la altura de la sección 4.4.
(plegar-arbol-nario (lambda (v rs) (+ 1 (plegar-derecha + 0 rs))) numeros) ; ⇒ 8
(plegar-arbol-nario (lambda (v rs) (+ v (plegar-derecha + 0 rs))) numeros) ; ⇒ 36
(plegar-arbol-nario (lambda (v rs) (plegar-derecha (lambda (h m) (max (+ h 1) m)) 0 rs))
                    numeros)                   ; ⇒ 2

; El preorden y las hojas: listas, juntadas con append.
(plegar-arbol-nario (lambda (v rs) (cons v (plegar-derecha append '() rs))) numeros) ; ⇒ (5 3 1 4 2 8 6 7)
(plegar-arbol-nario (lambda (v rs)
                      (if (null? rs)
                          (list v)
                          (plegar-derecha append '() rs)))
                    numeros)                   ; ⇒ (1 4 2 8 7)

; Una hoja sola: f recibe la lista vacía de resultados.
(plegar-arbol-nario (lambda (v rs) (+ v (plegar-derecha + 0 rs))) (crea-nodo 9 '())) ; ⇒ 9
