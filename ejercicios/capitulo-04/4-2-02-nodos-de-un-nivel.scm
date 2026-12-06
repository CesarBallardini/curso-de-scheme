; fuentes: L99-P62B, MIC-ej-arboles
;;; propuesto
; La raíz está en el nivel 1, sus hijos en el nivel 2, sus nietos en el
; nivel 3. Escribir etiquetas-del-nivel, que devuelve la lista de los
; valores de los nodos del nivel n, de izquierda a derecha. Si el árbol
; no llega a ese nivel, la lista es vacía.
; (etiquetas-del-nivel (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                                  (crea-hoja 9))
;                      2)   ; ⇒ (2 9)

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

; firma: (arbol-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel a n)
  ...)
;;; solucion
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

; El nivel n de un árbol es el nivel n - 1 de cada uno de sus hijos.
; firma: (arbol-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel a n)
  (cond ((arbol-vacio? a) '())
        ((= n 1) (list (arbol-raiz a)))
        (else (append (etiquetas-del-nivel (arbol-izq a) (- n 1))
                      (etiquetas-del-nivel (arbol-der a) (- n 1))))))
;;; alternativa sobre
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

; Las etiquetas del nivel n de a, puestas delante de resto: sin append,
; como preorden-sobre.
; firma: (arbol-de a) natural (lista-de a) -> (lista-de a)
(define (etiquetas-del-nivel-sobre a n resto)
  (cond ((arbol-vacio? a) resto)
        ((= n 1) (cons (arbol-raiz a) resto))
        (else (etiquetas-del-nivel-sobre
               (arbol-izq a) (- n 1)
               (etiquetas-del-nivel-sobre (arbol-der a) (- n 1) resto)))))

; firma: (arbol-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel a n)
  (etiquetas-del-nivel-sobre a n '()))
;;; pruebas
(define del-texto
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(probar "el nivel 1 es la raíz"
        (etiquetas-del-nivel del-texto 1) '(6))
(probar "el nivel 2"
        (etiquetas-del-nivel del-texto 2) '(2 9))
(probar "el nivel 3 tiene dos nodos, los dos a la izquierda"
        (etiquetas-del-nivel del-texto 3) '(7 4))
(probar "un nivel más allá de las hojas"
        (etiquetas-del-nivel del-texto 4) '())
(probar "el árbol vacío no tiene ningún nivel"
        (etiquetas-del-nivel arbol-vacio 1) '())
(probar "el último nivel de un árbol lleno, de izquierda a derecha"
        (etiquetas-del-nivel (crea-arbol 'a
                                         (crea-arbol 'b (crea-hoja 'd) (crea-hoja 'e))
                                         (crea-arbol 'c (crea-hoja 'f) (crea-hoja 'g)))
                             3)
        '(d e f g))
(probar "un nivel con huecos"
        (etiquetas-del-nivel (crea-arbol 1
                                         (crea-arbol 2 arbol-vacio (crea-hoja 5))
                                         (crea-arbol 3 (crea-hoja 6) arbol-vacio))
                             3)
        '(5 6))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el nivel 3 del árbol del texto"
        (etiquetas-del-nivel (crea-arbol 6
                                         (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                         (crea-hoja 9))
                             3)
        '(7 4))
