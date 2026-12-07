; fuentes: FT98-Q1-6
;;; propuesto
; En un árbol n-ario, los nodos internos también tienen valores, pero
; aquí solo interesan las hojas. Escribir, sin append:
; A. hojas-nario-sobre, que pone los valores de las hojas de un árbol,
;    de izquierda a derecha, delante de una lista resto, y
;    hojas-bosque-sobre, lo mismo para un bosque;
; B. hojas-nario y hojas-bosque, la lista de los valores de las hojas,
;    con A.
; (hojas-nario-sobre
;   (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
;                       (crea-nodo 'c '())
;                       (crea-nodo 'b (list (crea-nodo 'd '())
;                                           (crea-nodo 'e '())))))
;   '(fin))                                  ; ⇒ (g c d e fin)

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

; firma: (arbol-nario-de a) (lista-de a) -> (lista-de a)
(define (hojas-nario-sobre a resto)
  ...)

; firma: (bosque-de a) (lista-de a) -> (lista-de a)
(define (hojas-bosque-sobre b resto)
  ...)

; firma: (arbol-nario-de a) -> (lista-de a)
(define (hojas-nario a)
  ...)

; firma: (bosque-de a) -> (lista-de a)
(define (hojas-bosque b)
  ...)
;;; solucion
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

; Una hoja pone su valor delante de resto. Un nodo interno no pone el
; suyo: pone las hojas de su bosque.
; firma: (arbol-nario-de a) (lista-de a) -> (lista-de a)
(define (hojas-nario-sobre a resto)
  (if (nodo-hoja? a)
      (cons (nodo-valor a) resto)
      (hojas-bosque-sobre (nodo-hijos a) resto)))

; Primero las hojas del resto del bosque sobre resto, y después las del
; primer árbol sobre eso: así quedan adelante las de la izquierda.
; firma: (bosque-de a) (lista-de a) -> (lista-de a)
(define (hojas-bosque-sobre b resto)
  (if (null? b)
      resto
      (hojas-nario-sobre (car b)
                         (hojas-bosque-sobre (cdr b) resto))))

; firma: (arbol-nario-de a) -> (lista-de a)
(define (hojas-nario a)
  (hojas-nario-sobre a '()))

; firma: (bosque-de a) -> (lista-de a)
(define (hojas-bosque b)
  (hojas-bosque-sobre b '()))
;;; alternativa con-append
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

; La plantilla doble con una lista como resultado.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (hojas-nario a)
  (if (nodo-hoja? a)
      (list (nodo-valor a))
      (hojas-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> (lista-de a)
(define (hojas-bosque b)
  (if (null? b)
      '()
      (append (hojas-nario (car b))
              (hojas-bosque (cdr b)))))

; firma: (arbol-nario-de a) (lista-de a) -> (lista-de a)
(define (hojas-nario-sobre a resto)
  (append (hojas-nario a) resto))

; firma: (bosque-de a) (lista-de a) -> (lista-de a)
(define (hojas-bosque-sobre b resto)
  (append (hojas-bosque b) resto))
;;; pruebas
(probar "hojas-nario de una hoja"
        (hojas-nario (crea-nodo 'a '()))
        '(a))
(probar "hojas-nario del árbol de L-99"
        (hojas-nario
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        '(g c d e))
(probar "hojas-nario de numeros: el 5, el 3 y el 6 son internos"
        (hojas-nario
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        '(1 4 2 8 7))
(probar "hojas-nario con valores repetidos, internos y en hojas"
        (hojas-nario
         (crea-nodo 1 (list (crea-nodo 1 '()) (crea-nodo 2 (list (crea-nodo 1 '()))))))
        '(1 1))
(probar "hojas-nario de una cadena"
        (hojas-nario
         (crea-nodo "x" (list (crea-nodo "y" (list (crea-nodo "z" '()))))))
        '("z"))
(probar "hojas-bosque del bosque vacío"
        (hojas-bosque '())
        '())
(probar "hojas-bosque de dos árboles"
        (hojas-bosque (list (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '())))
                            (crea-nodo 4 '())))
        '(2 3 4))
(probar "hojas-nario-sobre con algo detrás"
        (hojas-nario-sobre
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '())))))
         '(fin))
        '(g c d e fin))
(probar "hojas-nario-sobre de una hoja"
        (hojas-nario-sobre (crea-nodo 7 '()) '(8 9))
        '(7 8 9))
(probar "hojas-bosque-sobre del bosque vacío devuelve resto"
        (hojas-bosque-sobre '() '(1 2))
        '(1 2))
(probar "hojas-bosque-sobre de dos árboles"
        (hojas-bosque-sobre (list (crea-nodo 'x (list (crea-nodo 'y '())))
                                  (crea-nodo 'z '()))
                            '(w))
        '(y z w))
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: hojas-nario del árbol de L-99"
        (hojas-nario
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        '(g c d e))
(probar "con otra representación: hojas-nario de una hoja"
        (hojas-nario (crea-nodo 'a '()))
        '(a))
(probar "con otra representación: hojas-nario-sobre"
        (hojas-nario-sobre
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())))
                            (crea-nodo 8 '())))
         '(fin))
        '(1 4 8 fin))
