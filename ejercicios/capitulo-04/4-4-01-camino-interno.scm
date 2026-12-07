; fuentes: L99-P71
;;; propuesto
; La profundidad de un nodo es la cantidad de aristas entre la raíz y
; él: la raíz tiene profundidad 0, sus hijos 1, sus nietos 2. Escribir
; suma-de-profundidades, que recibe un árbol cuya raíz está a
; profundidad p y devuelve la suma de las profundidades de todos sus
; nodos, con suma-de-profundidades-bosque para un bosque cuyos árboles
; están a profundidad p; y con ellas, longitud-de-camino-interna, la
; suma de las profundidades de todos los nodos de un árbol.
; (longitud-de-camino-interna
;   (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
;                       (crea-nodo 'c '())
;                       (crea-nodo 'b (list (crea-nodo 'd '())
;                                           (crea-nodo 'e '()))))))  ; ⇒ 9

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

; firma: (arbol-nario-de a) natural -> natural
(define (suma-de-profundidades a p)
  ...)

; firma: (bosque-de a) natural -> natural
(define (suma-de-profundidades-bosque b p)
  ...)

; firma: (arbol-nario-de a) -> natural
(define (longitud-de-camino-interna a)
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

; La profundidad de la raíz, más las de su bosque, que está un nivel
; más abajo.
; firma: (arbol-nario-de a) natural -> natural
(define (suma-de-profundidades a p)
  (+ p (suma-de-profundidades-bosque (nodo-hijos a) (+ p 1))))

; Todos los árboles del bosque tienen la raíz a la misma profundidad p.
; firma: (bosque-de a) natural -> natural
(define (suma-de-profundidades-bosque b p)
  (if (null? b)
      0
      (+ (suma-de-profundidades (car b) p)
         (suma-de-profundidades-bosque (cdr b) p))))

; firma: (arbol-nario-de a) -> natural
(define (longitud-de-camino-interna a)
  (suma-de-profundidades a 0))
;;; alternativa sin-parametro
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

; firma: (arbol-nario-de a) -> natural
(define (cantidad-nodos-nario a)
  (+ 1 (cantidad-nodos-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (cantidad-nodos-bosque b)
  (if (null? b)
      0
      (+ (cantidad-nodos-nario (car b))
         (cantidad-nodos-bosque (cdr b)))))

; Al bajar un nivel, cada nodo del bosque queda una arista más lejos de
; la raíz: la longitud del árbol es la de su bosque más un 1 por cada
; nodo del bosque.
; firma: (bosque-de a) -> natural
(define (longitud-de-bosque b)
  (if (null? b)
      0
      (+ (longitud-de-camino-interna (car b))
         (longitud-de-bosque (cdr b)))))

; firma: (arbol-nario-de a) -> natural
(define (longitud-de-camino-interna a)
  (+ (longitud-de-bosque (nodo-hijos a))
     (cantidad-nodos-bosque (nodo-hijos a))))

; Con la profundidad como parámetro, para las pruebas que la usan.
; firma: (arbol-nario-de a) natural -> natural
(define (suma-de-profundidades a p)
  (+ (longitud-de-camino-interna a)
     (* p (cantidad-nodos-nario a))))

; firma: (bosque-de a) natural -> natural
(define (suma-de-profundidades-bosque b p)
  (+ (longitud-de-bosque b)
     (* p (cantidad-nodos-bosque b))))
;;; pruebas
(probar "una hoja sola"
        (longitud-de-camino-interna (crea-nodo 'c '()))
        0)
(probar "el árbol de L-99"
        (longitud-de-camino-interna
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        9)
(probar "una estrella: la raíz con cinco hijos"
        (longitud-de-camino-interna
         (crea-nodo 0 (list (crea-nodo 1 '()) (crea-nodo 2 '()) (crea-nodo 3 '())
                            (crea-nodo 4 '()) (crea-nodo 5 '()))))
        5)
(probar "una cadena de cuatro nodos: 0 + 1 + 2 + 3"
        (longitud-de-camino-interna
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 (list (crea-nodo 4 '()))))))))
        6)
(probar "los valores no importan"
        (longitud-de-camino-interna
         (crea-nodo "x" (list (crea-nodo "y" (list (crea-nodo "z" '()))) (crea-nodo "w" '()))))
        4)
(probar "suma-de-profundidades de una hoja a profundidad 3"
        (suma-de-profundidades (crea-nodo 'c '()) 3)
        3)
(probar "suma-de-profundidades de un árbol que empieza en 2"
        (suma-de-profundidades
         (crea-nodo 'b (list (crea-nodo 'd '()) (crea-nodo 'e '())))
         2)
        8)
(probar "el bosque vacío suma 0"
        (suma-de-profundidades-bosque '() 4)
        0)
(probar "un bosque de dos hojas a profundidad 1"
        (suma-de-profundidades-bosque (list (crea-nodo 'x '()) (crea-nodo 'y '())) 1)
        2)
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: el árbol se escribe distinto"
        (crea-nodo 'b (list (crea-nodo 'd '()) (crea-nodo 'e '())))
        '(b ((d ()) (e ()))))
(probar "con otra representación: el árbol de L-99"
        (longitud-de-camino-interna
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        9)
(probar "con otra representación: una hoja sola"
        (longitud-de-camino-interna (crea-nodo 'c '()))
        0)
(probar "con otra representación: una cadena de tres nodos"
        (longitud-de-camino-interna
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()))))))
        3)
