; fuentes: L99-P61A, L99-P62, FRC-U4-f, CS3-fa96-mt2-P6, DP-5.2-17
;;; propuesto
; A. hojas: la lista de los valores de las hojas, de izquierda a
;    derecha. Completar los cuatro huecos.
; B. nodos-internos: la lista de los valores de los nodos que no son
;    hojas, en preorden (la raíz antes que sus subárboles, el izquierdo
;    antes que el derecho).
; C. suma-de-hojas: la suma de los valores de las hojas de un árbol de
;    números.
; Solo con los constructores y selectores de la barrera, y hoja?.
; (hojas (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                    (crea-hoja 9)))            ; ⇒ (7 4 9)
; (nodos-internos (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                             (crea-hoja 9)))   ; ⇒ (6 2)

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

; Si un árbol no vacío tiene sus dos subárboles vacíos.
; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; firma: (arbol-de a) -> (lista-de a)
(define (hojas a)
  (cond ((arbol-vacio? a) ...)
        ((hoja? a) ...)
        (else (append ... ...))))

; firma: (arbol-de a) -> (lista-de a)
(define (nodos-internos a)
  ...)

; firma: (arbol-de numero) -> numero
(define (suma-de-hojas a)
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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Una hoja aporta su valor; un nodo interno, las hojas de sus dos hijos.
; firma: (arbol-de a) -> (lista-de a)
(define (hojas a)
  (cond ((arbol-vacio? a) '())
        ((hoja? a) (list (arbol-raiz a)))
        (else (append (hojas (arbol-izq a))
                      (hojas (arbol-der a))))))

; Al revés que hojas: una hoja no aporta nada, y un nodo interno pone
; su valor delante de los internos de sus hijos.
; firma: (arbol-de a) -> (lista-de a)
(define (nodos-internos a)
  (cond ((arbol-vacio? a) '())
        ((hoja? a) '())
        (else (cons (arbol-raiz a)
                    (append (nodos-internos (arbol-izq a))
                            (nodos-internos (arbol-der a)))))))

; firma: (arbol-de numero) -> numero
(define (suma-de-hojas a)
  (cond ((arbol-vacio? a) 0)
        ((hoja? a) (arbol-raiz a))
        (else (+ (suma-de-hojas (arbol-izq a))
                 (suma-de-hojas (arbol-der a))))))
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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Las hojas de a, puestas delante de resto, como preorden-sobre: primero
; las del derecho sobre resto, después las del izquierdo sobre eso.
; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (hojas-sobre a resto)
  (cond ((arbol-vacio? a) resto)
        ((hoja? a) (cons (arbol-raiz a) resto))
        (else (hojas-sobre (arbol-izq a)
                           (hojas-sobre (arbol-der a) resto)))))

; firma: (arbol-de a) -> (lista-de a)
(define (hojas a)
  (hojas-sobre a '()))

; Los nodos internos de a, en preorden, puestos delante de resto.
; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (internos-sobre a resto)
  (cond ((arbol-vacio? a) resto)
        ((hoja? a) resto)
        (else (cons (arbol-raiz a)
                    (internos-sobre (arbol-izq a)
                                    (internos-sobre (arbol-der a) resto))))))

; firma: (arbol-de a) -> (lista-de a)
(define (nodos-internos a)
  (internos-sobre a '()))

; La suma, con un acumulador que lleva lo sumado hasta ahora.
; firma: (arbol-de numero) numero -> numero
(define (suma-de-hojas-desde a suma)
  (cond ((arbol-vacio? a) suma)
        ((hoja? a) (+ suma (arbol-raiz a)))
        (else (suma-de-hojas-desde (arbol-der a)
                                   (suma-de-hojas-desde (arbol-izq a) suma)))))

; firma: (arbol-de numero) -> numero
(define (suma-de-hojas a)
  (suma-de-hojas-desde a 0))
;;; pruebas
(define del-texto
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define lleno
  (crea-arbol 4
              (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
              (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
(define con-huecos
  (crea-arbol 1
              (crea-arbol 2 arbol-vacio (crea-hoja 5))
              (crea-arbol 3 (crea-hoja 6) arbol-vacio)))
(probar "hojas: el árbol vacío no tiene hojas"
        (hojas arbol-vacio) '())
(probar "hojas: una hoja sola"
        (hojas (crea-hoja 8)) '(8))
(probar "hojas: el árbol del texto, de izquierda a derecha"
        (hojas del-texto) '(7 4 9))
(probar "hojas: un árbol lleno"
        (hojas lleno) '(1 3 5 7))
(probar "hojas: los nodos con un solo hijo no son hojas"
        (hojas con-huecos) '(5 6))
(probar "nodos-internos: el árbol vacío"
        (nodos-internos arbol-vacio) '())
(probar "nodos-internos: una hoja no es un nodo interno"
        (nodos-internos (crea-hoja 8)) '())
(probar "nodos-internos: el árbol del texto"
        (nodos-internos del-texto) '(6 2))
(probar "nodos-internos: un árbol lleno, en preorden"
        (nodos-internos lleno) '(4 2 6))
(probar "nodos-internos: un nodo con un solo hijo es interno"
        (nodos-internos con-huecos) '(1 2 3))
(probar "suma-de-hojas: el árbol vacío"
        (suma-de-hojas arbol-vacio) 0)
(probar "suma-de-hojas: el árbol del texto"
        (suma-de-hojas del-texto) 20)
(probar "suma-de-hojas: un árbol lleno"
        (suma-de-hojas lleno) 16)
(probar "suma-de-hojas: una hoja sola"
        (suma-de-hojas (crea-hoja -3)) -3)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: hojas del árbol del texto"
        (hojas (crea-arbol 6
                           (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                           (crea-hoja 9)))
        '(7 4 9))
(probar "con nil: nodos internos con huecos"
        (nodos-internos (crea-arbol 1
                                    (crea-arbol 2 arbol-vacio (crea-hoja 5))
                                    (crea-arbol 3 (crea-hoja 6) arbol-vacio)))
        '(1 2 3))
(probar "con nil: suma de las hojas"
        (suma-de-hojas (crea-arbol 6
                                   (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                   (crea-hoja 9)))
        20)
