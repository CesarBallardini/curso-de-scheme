; fuentes: C211-24-ps7c, C311-a1-19
;;; propuesto
; A. comidas-posibles: todas las comidas que se pueden armar con una
;    entrada, un plato y un postre del menú, cada una como la lista
;    (entrada plato postre). En el orden de las entradas; para cada
;    entrada, en el de los platos, y para cada plato, en el de los
;    postres.
; B. producto-cartesiano (ejercicio 3-6-20): todas las listas (x y) con x
;    de l1 e y de l2, en ese mismo orden.
; C. producto-de-listas (ejercicio 3-6-20): el producto de una lista de
;    listas: cada lista del resultado toma un elemento de cada una, en
;    orden.
; Las tres con mapeo-aplanado, sin concatenar a mano.
; (comidas-posibles '(sopa) '(locro guiso) '(flan))
; ; ⇒ ((sopa locro flan) (sopa guiso flan))
; (producto-de-listas '((a b) (1 2))) ; ⇒ ((a 1) (a 2) (b 1) (b 2))

; mapeo-aplanado y antepuesto-a-cada-una, del ejemplo 5-2-combinaciones.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: (lista-de a) (lista-de b) (lista-de c) -> (lista-de (lista a b c))
(define (comidas-posibles entradas platos postres)
  ...)

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; Para cada entrada, para cada plato, la lista de las comidas con cada
; postre. Los dos niveles de afuera pegan listas de comidas; el de
; adentro arma una comida por postre.
; firma: (lista-de a) (lista-de b) (lista-de c) -> (lista-de (lista a b c))
(define (comidas-posibles entradas platos postres)
  (mapeo-aplanado
   (lambda (e)
     (mapeo-aplanado
      (lambda (p)
        (map (lambda (q) (list e p q)) postres))
      platos))
   entradas))

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  (mapeo-aplanado (lambda (x)
                    (map (lambda (y) (list x y)) l2))
                  l1))

; El producto de ninguna lista tiene una sola lista, la vacía. Si no,
; cada elemento de la primera va adelante de cada lista del producto
; del resto.
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (let ((del-resto (producto-de-listas (cdr ll))))
        (mapeo-aplanado (lambda (x) (antepuesto-a-cada-una x del-resto))
                        (car ll)))))
;;; alternativa con-producto-de-listas
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (let ((del-resto (producto-de-listas (cdr ll))))
        (mapeo-aplanado (lambda (x) (antepuesto-a-cada-una x del-resto))
                        (car ll)))))

; Las comidas y el producto de dos listas son productos de listas: de
; tres y de dos.
; firma: (lista-de a) (lista-de b) (lista-de c) -> (lista-de (lista a b c))
(define (comidas-posibles entradas platos postres)
  (producto-de-listas (list entradas platos postres)))

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  (producto-de-listas (list l1 l2)))
;;; pruebas
(define entradas '(empanada ensalada))
(define platos '(locro milanesa ravioles))
(define postres '(flan helado))

(probar "A: el ejemplo" (comidas-posibles '(sopa) '(locro guiso) '(flan))
        '((sopa locro flan) (sopa guiso flan)))
(probar "A: el menú entero"
        (comidas-posibles entradas platos postres)
        '((empanada locro flan) (empanada locro helado)
          (empanada milanesa flan) (empanada milanesa helado)
          (empanada ravioles flan) (empanada ravioles helado)
          (ensalada locro flan) (ensalada locro helado)
          (ensalada milanesa flan) (ensalada milanesa helado)
          (ensalada ravioles flan) (ensalada ravioles helado)))
(probar "A: son 2 · 3 · 2" (length (comidas-posibles entradas platos postres)) 12)
(probar "A: sin postres no hay comida" (comidas-posibles entradas platos '()) '())
(probar "A: cadenas y números" (comidas-posibles '("sopa") '(1 2) '(#\x))
        '(("sopa" 1 #\x) ("sopa" 2 #\x)))
(probar "B: dos por dos" (producto-cartesiano '(a b) '(1 2)) '((a 1) (a 2) (b 1) (b 2)))
(probar "B: uno por tres" (producto-cartesiano '(x) '(1 2 3)) '((x 1) (x 2) (x 3)))
(probar "B: con la vacía" (producto-cartesiano '(a b) '()) '())
(probar "B: la vacía primero" (producto-cartesiano '() '(a b)) '())
(probar "B: son 3 · 4" (length (producto-cartesiano '(a b c) '(1 2 3 4))) 12)
(probar "C: dos listas" (producto-de-listas '((a b) (1 2))) '((a 1) (a 2) (b 1) (b 2)))
(probar "C: tres listas" (producto-de-listas '((a b) (1 2) (x)))
        '((a 1 x) (a 2 x) (b 1 x) (b 2 x)))
(probar "C: una lista" (producto-de-listas '((a b c))) '((a) (b) (c)))
(probar "C: ninguna lista" (producto-de-listas '()) '(()))
(probar "C: una lista vacía" (producto-de-listas '((a b) () (1))) '())
(probar "C: el menú, como producto"
        (producto-de-listas (list entradas platos postres))
        (comidas-posibles entradas platos postres))
(probar "C: cuatro listas de dos son 16"
        (length (producto-de-listas '((0 1) (0 1) (0 1) (0 1)))) 16)
