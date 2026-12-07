; fuentes: 61A-N5b, L13-ej4, 61A-H5.4, SICP-ej-escalar-arbol
; Primera parte: una lista anidada (sección 4.5). Cada número, a
; cualquier profundidad, elevado al cuadrado; los otros átomos quedan.

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Como en el ejercicio 4-5-17: tres preguntas, y la recursión sobre el
; car y sobre el cdr.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((number? (car l))
                (cons (* (car l) (car l)) (cuadrados-profundos (cdr l))))
               (else (cons (car l) (cuadrados-profundos (cdr l))))))
        (else (cons (cuadrados-profundos (car l))
                    (cuadrados-profundos (cdr l))))))

(cuadrados-profundos '(2 (x (3)) 4))           ; ⇒ (4 (x (9)) 16)

; Una lista anidada es una lista de elementos, y map recorre los
; elementos. Lo que queda por decidir es qué hacer con cada uno: un
; número se eleva, otro átomo queda igual, y una sublista se procesa
; con la misma función. El recorrido del cdr lo hace map.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  (map (lambda (e)
         (cond ((number? e) (* e e))
               ((atomo? e) e)
               (else (cuadrados-profundos e))))
       l))

(cuadrados-profundos '(2 (x (3)) 4))           ; ⇒ (4 (x (9)) 16)
(cuadrados-profundos '(1 (2 (3 (4)) 5) () 6))  ; ⇒ (1 (4 (9 (16)) 25) () 36)
(cuadrados-profundos '())                      ; ⇒ ()

; Segunda parte: un árbol n-ario (sección 4.4), con su barrera.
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

; El árbol numeros de la sección 4.4.
(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

; En la sección 4.4, la cantidad de nodos eran dos funciones: una para
; el árbol y otra para el bosque de los hijos.
; firma: (arbol-nario-de a) -> natural
(define (cantidad-nodos-nario a)
  (+ 1 (cantidad-nodos-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (cantidad-nodos-bosque b)
  (if (null? b)
      0
      (+ (cantidad-nodos-nario (car b))
         (cantidad-nodos-bosque (cdr b)))))

(cantidad-nodos-nario numeros)                 ; ⇒ 8

; El bosque es una lista de árboles: map aplica la misma función a cada
; hijo, y da la lista de las cantidades de los hijos.
(map cantidad-nodos-nario (nodo-hijos numeros)) ; ⇒ (4 1 2)

; Falta sumar esa lista, y apply + lo hace (sección 1.5). La función del
; bosque desaparece: la escribe map.
; firma: (arbol-nario-de a) -> natural
(define (cantidad-nodos-nario a)
  (+ 1 (apply + (map cantidad-nodos-nario (nodo-hijos a)))))

(cantidad-nodos-nario numeros)                 ; ⇒ 8
(cantidad-nodos-nario (crea-nodo 'c '()))      ; ⇒ 1

; Con una hoja, map da la lista vacía, y (apply + '()) es 0: la hoja no
; necesita una pregunta propia.
(map cantidad-nodos-nario '())                 ; ⇒ ()
(apply + '())                                  ; ⇒ 0

; La suma de los valores, igual, con el valor del nodo en lugar del 1.
; firma: (arbol-nario-de numero) -> numero
(define (suma-de-nario a)
  (+ (nodo-valor a)
     (apply + (map suma-de-nario (nodo-hijos a)))))

(suma-de-nario numeros)                        ; ⇒ 36

; La altura necesita la pregunta de la hoja: max de ningún número es un
; error, porque max no tiene neutro.
; firma: (arbol-nario-de a) -> natural
(define (altura-nario a)
  (if (nodo-hoja? a)
      0
      (+ 1 (apply max (map altura-nario (nodo-hijos a))))))

(altura-nario numeros)                         ; ⇒ 2
(altura-nario (crea-nodo 'c '()))              ; ⇒ 0
(apply max '())                                ; ⇒ error

; El preorden: el valor del nodo delante de los preórdenes de los hijos,
; pegados con apply append.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden-nario a)
  (cons (nodo-valor a)
        (apply append (map preorden-nario (nodo-hijos a)))))

(preorden-nario numeros)                       ; ⇒ (5 3 1 4 2 8 6 7)

; Y un árbol nuevo, de la misma forma, con cada valor al cuadrado: map
; da el bosque nuevo de los hijos.
; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (cuadrados-nario a)
  (crea-nodo (* (nodo-valor a) (nodo-valor a))
             (map cuadrados-nario (nodo-hijos a))))

(cuadrados-nario numeros)                      ; ⇒ (25 (9 (1) (16) (4)) (64) (36 (49)))
numeros                                        ; ⇒ (5 (3 (1) (4) (2)) (8) (6 (7)))
