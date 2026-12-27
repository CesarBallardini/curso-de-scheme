; fuentes: L99-P64, L99-P65
;;; propuesto
; Para dibujar un árbol hay que darle a cada nodo sus coordenadas
; (x . y): y es la profundidad, con la raíz en 1, y x crece hacia la
; derecha. Las dos funciones devuelven un árbol con la misma forma, cuyo
; valor en cada nodo es el valor ubicado (valor (x . y)).
; A. disposicion-por-inorden: x es la posición del nodo en el inorden,
;    desde 1.
; B. disposicion-espaciada: cada nodo queda a la misma distancia
;    horizontal de sus dos hijos; esa distancia es 1 si los hijos están
;    en el nivel más hondo, y se duplica en cada nivel hacia arriba. El
;    primer nodo de la izquierda tiene x = 1.
; (disposicion-por-inorden (crea-arbol 6 (crea-hoja 2) arbol-vacio))
; ; ⇒ ((6 (2 . 1)) ((2 (1 . 2)) () ()) ())
; (disposicion-espaciada (crea-arbol 6 (crea-hoja 2) (crea-hoja 9)))
; ; ⇒ ((6 (2 . 1)) ((2 (1 . 2)) () ()) ((9 (3 . 2)) () ()))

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

; Un valor ubicado: el valor del nodo y su par de coordenadas (x . y).
; firma: a entero entero -> ubicado
(define (crea-ubicado v x y)
  (list v (cons x y)))

; firma: ubicado -> a
(define (ubicado-valor u)
  (car u))

; firma: ubicado -> entero
(define (ubicado-x u)
  (car (cadr u)))

; firma: ubicado -> entero
(define (ubicado-y u)
  (cdr (cadr u)))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; Un nodo solo tiene altura 0, y el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-por-inorden a)
  ...)

; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-espaciada a)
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

; Un valor ubicado: el valor del nodo y su par de coordenadas (x . y).
; firma: a entero entero -> ubicado
(define (crea-ubicado v x y)
  (list v (cons x y)))

; firma: ubicado -> a
(define (ubicado-valor u)
  (car u))

; firma: ubicado -> entero
(define (ubicado-x u)
  (car (cadr u)))

; firma: ubicado -> entero
(define (ubicado-y u)
  (cdr (cadr u)))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; Un nodo solo tiene altura 0, y el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; El árbol a, ubicado con la profundidad de su raíz en y, y x0 como
; posición en el inorden de su primer nodo. Antes que la raíz van todos
; los nodos del izquierdo.
; firma: (arbol-de a) entero entero -> (arbol-de ubicado)
(define (ubicado-por-inorden a x0 y)
  (if (arbol-vacio? a)
      arbol-vacio
      (let ((x (+ x0 (cantidad-nodos (arbol-izq a)))))
        (crea-arbol (crea-ubicado (arbol-raiz a) x y)
                    (ubicado-por-inorden (arbol-izq a) x0 (+ y 1))
                    (ubicado-por-inorden (arbol-der a) (+ x 1) (+ y 1))))))

; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-por-inorden a)
  (ubicado-por-inorden a 1 1))

; El árbol a, con su raíz en (x . y) y sus hijos a distancia d de ella.
; Un nivel más abajo, la distancia es la mitad.
; firma: (arbol-de a) entero entero natural -> (arbol-de ubicado)
(define (ubicado-espaciado a x y d)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (crea-ubicado (arbol-raiz a) x y)
                  (ubicado-espaciado (arbol-izq a) (- x d) (+ y 1) (quotient d 2))
                  (ubicado-espaciado (arbol-der a) (+ x d) (+ y 1) (quotient d 2)))))

; Cuánto más a la izquierda que la raíz queda el primer nodo: la suma de
; las distancias por la rama de los hijos izquierdos.
; firma: (arbol-de a) natural -> natural
(define (corrimiento-izquierdo a d)
  (if (arbol-vacio? (arbol-izq a))
      0
      (+ d (corrimiento-izquierdo (arbol-izq a) (quotient d 2)))))

; Con altura h, la raíz está a distancia 2^(h-1) de sus hijos, y los
; padres de los nodos del nivel más hondo, a distancia 1 de los suyos.
; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-espaciada a)
  (if (arbol-vacio? a)
      arbol-vacio
      (let ((d (quotient (expt 2 (altura a)) 2)))
        (ubicado-espaciado a (+ 1 (corrimiento-izquierdo a d)) 1 d))))
;;; alternativa con-pares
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

; Un valor ubicado: el valor del nodo y su par de coordenadas (x . y).
; firma: a entero entero -> ubicado
(define (crea-ubicado v x y)
  (list v (cons x y)))

; firma: ubicado -> a
(define (ubicado-valor u)
  (car u))

; firma: ubicado -> entero
(define (ubicado-x u)
  (car (cadr u)))

; firma: ubicado -> entero
(define (ubicado-y u)
  (cdr (cadr u)))
; Un nodo solo tiene altura 0, y el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; El árbol a, ubicado desde la posición x0 y la profundidad y, junto con
; la posición que le toca al nodo que sigue en el inorden: un par
; (arbol . siguiente). Cada nodo se cuenta una sola vez.
; firma: (arbol-de a) entero entero -> (par-de (arbol-de ubicado) entero)
(define (ubicado-y-siguiente a x0 y)
  (if (arbol-vacio? a)
      (cons arbol-vacio x0)
      (let* ((izq (ubicado-y-siguiente (arbol-izq a) x0 (+ y 1)))
             (x (cdr izq))
             (der (ubicado-y-siguiente (arbol-der a) (+ x 1) (+ y 1))))
        (cons (crea-arbol (crea-ubicado (arbol-raiz a) x y) (car izq) (car der))
              (cdr der)))))

; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-por-inorden a)
  (car (ubicado-y-siguiente a 1 1)))

; firma: (arbol-de a) entero entero natural -> (arbol-de ubicado)
(define (ubicado-espaciado a x y d)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (crea-ubicado (arbol-raiz a) x y)
                  (ubicado-espaciado (arbol-izq a) (- x d) (+ y 1) (quotient d 2))
                  (ubicado-espaciado (arbol-der a) (+ x d) (+ y 1) (quotient d 2)))))

; La menor x de un árbol ubicado no vacío: la del último nodo de la rama
; de los hijos izquierdos.
; firma: (arbol-de ubicado) -> entero
(define (menor-x a)
  (if (arbol-vacio? (arbol-izq a))
      (ubicado-x (arbol-raiz a))
      (menor-x (arbol-izq a))))

; El mismo árbol ubicado, con cada x corrida en k.
; firma: (arbol-de ubicado) entero -> (arbol-de ubicado)
(define (corrido a k)
  (if (arbol-vacio? a)
      arbol-vacio
      (let ((u (arbol-raiz a)))
        (crea-arbol (crea-ubicado (ubicado-valor u) (+ (ubicado-x u) k) (ubicado-y u))
                    (corrido (arbol-izq a) k)
                    (corrido (arbol-der a) k)))))

; Primero la raíz en x = 0; después todo se corre para que el primer nodo
; quede en x = 1.
; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-espaciada a)
  (if (arbol-vacio? a)
      arbol-vacio
      (let ((en-cero (ubicado-espaciado a 0 1 (quotient (expt 2 (altura a)) 2))))
        (corrido en-cero (- 1 (menor-x en-cero))))))
;;; pruebas
(define ejemplo
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define irregular
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 10 arbol-vacio
                          (crea-arbol 14 (crea-hoja 13) arbol-vacio))))
(define cadena
  (crea-arbol 'a arbol-vacio
              (crea-arbol 'b arbol-vacio (crea-hoja 'c))))
(define (u v x y) (crea-ubicado v x y))
(define (h v x y) (crea-hoja (crea-ubicado v x y)))

(probar "por inorden: el árbol vacío"
        (disposicion-por-inorden arbol-vacio) arbol-vacio)
(probar "por inorden: una hoja"
        (disposicion-por-inorden (crea-hoja 'k)) (h 'k 1 1))
(probar "por inorden: el árbol de la sección"
        (disposicion-por-inorden ejemplo)
        (crea-arbol (u 6 4 1)
                    (crea-arbol (u 2 2 2) (h 7 1 3) (h 4 3 3))
                    (h 9 5 2)))
(probar "por inorden: una cadena a la derecha"
        (disposicion-por-inorden cadena)
        (crea-arbol (u 'a 1 1) arbol-vacio
                    (crea-arbol (u 'b 2 2) arbol-vacio (h 'c 3 3))))
(probar "por inorden: un árbol irregular"
        (disposicion-por-inorden irregular)
        (crea-arbol (u 8 5 1)
                    (crea-arbol (u 3 2 2) (h 1 1 3)
                                (crea-arbol (u 6 4 3) (h 4 3 4) arbol-vacio))
                    (crea-arbol (u 10 6 2) arbol-vacio
                                (crea-arbol (u 14 8 3) (h 13 7 4) arbol-vacio))))
(probar "por inorden: la representación de un valor ubicado"
        (disposicion-por-inorden (crea-arbol 6 (crea-hoja 2) arbol-vacio))
        '((6 (2 . 1)) ((2 (1 . 2)) () ()) ()))
(probar "espaciada: el árbol vacío"
        (disposicion-espaciada arbol-vacio) arbol-vacio)
(probar "espaciada: una hoja"
        (disposicion-espaciada (crea-hoja 'k)) (h 'k 1 1))
(probar "espaciada: el árbol de la sección"
        (disposicion-espaciada ejemplo)
        (crea-arbol (u 6 4 1)
                    (crea-arbol (u 2 2 2) (h 7 1 3) (h 4 3 3))
                    (h 9 6 2)))
(probar "espaciada: una cadena a la derecha"
        (disposicion-espaciada cadena)
        (crea-arbol (u 'a 1 1) arbol-vacio
                    (crea-arbol (u 'b 3 2) arbol-vacio (h 'c 4 3))))
(probar "espaciada: un árbol irregular"
        (disposicion-espaciada irregular)
        (crea-arbol (u 8 7 1)
                    (crea-arbol (u 3 3 2) (h 1 1 3)
                                (crea-arbol (u 6 5 3) (h 4 4 4) arbol-vacio))
                    (crea-arbol (u 10 11 2) arbol-vacio
                                (crea-arbol (u 14 13 3) (h 13 12 4) arbol-vacio))))
(probar "espaciada: sin hijo izquierdo, la raíz va en 1"
        (disposicion-espaciada (crea-arbol 5 arbol-vacio
                                           (crea-arbol 7 (crea-hoja 6) (crea-hoja 8))))
        (crea-arbol (u 5 1 1) arbol-vacio
                    (crea-arbol (u 7 3 2) (h 6 2 3) (h 8 4 3))))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol vacío"
        (disposicion-por-inorden arbol-vacio) 'nil)
(probar "con nil: por inorden, el árbol de la sección"
        (disposicion-por-inorden (crea-arbol 6
                                             (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                             (crea-hoja 9)))
        (crea-arbol (u 6 4 1)
                    (crea-arbol (u 2 2 2) (h 7 1 3) (h 4 3 3))
                    (h 9 5 2)))
(probar "con nil: espaciada, una cadena a la derecha"
        (disposicion-espaciada (crea-arbol 'a arbol-vacio
                                           (crea-arbol 'b arbol-vacio (crea-hoja 'c))))
        '((a (1 . 1)) nil ((b (3 . 2)) nil ((c (4 . 3)) nil nil))))
