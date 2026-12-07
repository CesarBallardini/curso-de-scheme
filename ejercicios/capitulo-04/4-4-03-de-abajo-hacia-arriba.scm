; fuentes: L99-P72
;;; propuesto
; Escribir posorden-nario, la lista de los valores de un árbol n-ario
; de abajo hacia arriba: los de cada hijo, de izquierda a derecha, y al
; final el de la raíz. Con ella, posorden-bosque, los valores de todos
; los árboles de un bosque, uno tras otro. Usar append.
; (posorden-nario
;   (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
;                       (crea-nodo 'c '())
;                       (crea-nodo 'b (list (crea-nodo 'd '())
;                                           (crea-nodo 'e '()))))))
;   ; ⇒ (g f c d e b a)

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

; firma: (arbol-nario-de a) -> (lista-de a)
(define (posorden-nario a)
  ...)

; firma: (bosque-de a) -> (lista-de a)
(define (posorden-bosque b)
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

; Primero los valores de los hijos, y al final el de la raíz.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (posorden-nario a)
  (append (posorden-bosque (nodo-hijos a))
          (list (nodo-valor a))))

; Los del primer árbol, seguidos de los del resto.
; firma: (bosque-de a) -> (lista-de a)
(define (posorden-bosque b)
  (if (null? b)
      '()
      (append (posorden-nario (car b))
              (posorden-bosque (cdr b)))))
;;; alternativa sobre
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

; El posorden de a, puesto delante de la lista resto: la raíz va
; delante de resto, y los hijos delante de eso. Sin append.
; firma: (arbol-nario-de a) (lista-de a) -> (lista-de a)
(define (posorden-nario-sobre a resto)
  (posorden-bosque-sobre (nodo-hijos a)
                         (cons (nodo-valor a) resto)))

; El primer árbol va delante de lo que dan los demás.
; firma: (bosque-de a) (lista-de a) -> (lista-de a)
(define (posorden-bosque-sobre b resto)
  (if (null? b)
      resto
      (posorden-nario-sobre (car b)
                            (posorden-bosque-sobre (cdr b) resto))))

; firma: (arbol-nario-de a) -> (lista-de a)
(define (posorden-nario a)
  (posorden-nario-sobre a '()))

; firma: (bosque-de a) -> (lista-de a)
(define (posorden-bosque b)
  (posorden-bosque-sobre b '()))
;;; pruebas
(probar "el árbol de L-99"
        (posorden-nario
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        '(g f c d e b a))
(probar "una hoja sola"
        (posorden-nario (crea-nodo 'c '()))
        '(c))
(probar "un árbol de números"
        (posorden-nario
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '())
                                              (crea-nodo 4 '())
                                              (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        '(1 4 2 3 8 7 6 5))
(probar "una cadena: de la hoja a la raíz"
        (posorden-nario
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 (list (crea-nodo 4 '()))))))))
        '(4 3 2 1))
(probar "una estrella: los hijos en orden y la raíz al final"
        (posorden-nario
         (crea-nodo "raíz" (list (crea-nodo "uno" '()) (crea-nodo "dos" '())
                                 (crea-nodo "tres" '()))))
        '("uno" "dos" "tres" "raíz"))
(probar "el bosque vacío"
        (posorden-bosque '())
        '())
(probar "un bosque de dos árboles"
        (posorden-bosque (list (crea-nodo 'x (list (crea-nodo 'y '())))
                               (crea-nodo 'z '())))
        '(y x z))
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: el árbol de L-99"
        (posorden-nario
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        '(g f c d e b a))
(probar "con otra representación: una hoja sola"
        (posorden-nario (crea-nodo 'c '()))
        '(c))
(probar "con otra representación: un bosque de dos árboles"
        (posorden-bosque (list (crea-nodo 'x (list (crea-nodo 'y '())))
                               (crea-nodo 'z '())))
        '(y x z))
