; fuentes: L99-P55
; Generar y filtrar: todos los árboles binarios de n nodos, y entre
; ellos los completamente balanceados. Después, cómo generar solo los
; balanceados.

; La barrera de la sección 4.2.
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1 (cantidad-nodos (arbol-izq a)) (cantidad-nodos (arbol-der a)))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar, de
; esta sección.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; arboles-con-hijos: los árboles con raíz x que se arman con cada
; izquierdo de una lista y cada derecho de otra.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

(arboles-con-hijos '(() (x () ())) '(()))      ; ⇒ ((x () ()) (x (x () ()) ()))

; Generar. Con 0 nodos, solo el vacío. Con n, la raíz se lleva uno y
; quedan n - 1 para repartir: i a la izquierda y n - 1 - i a la derecha,
; para cada i de 0 a n - 1.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (arboles-de n)
  (if (= n 0)
      (list arbol-vacio)
      (mapeo-aplanado (lambda (i)
                        (arboles-con-hijos (arboles-de i)
                                           (arboles-de (- n 1 i))))
                      (intervalo 0 (- n 1)))))

(arboles-de 1)                                 ; ⇒ ((x () ()))
(arboles-de 2)                                 ; ⇒ ((x () (x () ())) (x (x () ()) ()))
(map (lambda (n) (length (arboles-de n))) '(0 1 2 3 4 5 6))
                                               ; ⇒ (1 1 2 5 14 42 132)

; Completamente balanceado: en cada nodo, los dos subárboles tienen la
; misma cantidad de nodos, o uno tiene uno más que el otro.
; firma: (arbol-de a) -> booleano
(define (balanceado? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (cantidad-nodos (arbol-izq a))
                       (cantidad-nodos (arbol-der a))))
               1)
           (balanceado? (arbol-izq a))
           (balanceado? (arbol-der a)))))

; Filtrar.
(filtrar balanceado? (arboles-de 4))
; ⇒ ((x (x () ()) (x () (x () ()))) (x (x () ()) (x (x () ()) ())) (x (x () (x () ())) (x () ())) (x (x (x () ()) ()) (x () ())))
(map (lambda (n) (length (filtrar balanceado? (arboles-de n))))
     '(0 1 2 3 4 5 6 7))                       ; ⇒ (1 1 2 1 4 4 4 1)

; Generar solo los que sirven. Los n - 1 nodos se reparten en dos
; mitades: si son iguales, una sola manera; si una tiene uno más, esa
; puede ir a la izquierda o a la derecha.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados n)
  (if (= n 0)
      (list arbol-vacio)
      (let* ((chica (quotient (- n 1) 2))
             (grande (- n 1 chica)))
        (if (= chica grande)
            (arboles-con-hijos (balanceados chica) (balanceados chica))
            (append (arboles-con-hijos (balanceados chica) (balanceados grande))
                    (arboles-con-hijos (balanceados grande) (balanceados chica)))))))

(balanceados 3)                                ; ⇒ ((x (x () ()) (x () ())))
(equal? (balanceados 4) (filtrar balanceado? (arboles-de 4)))
                                               ; ⇒ #t
(equal? (balanceados 6) (filtrar balanceado? (arboles-de 6)))
                                               ; ⇒ #t
(length (balanceados 20))                      ; ⇒ 1024
