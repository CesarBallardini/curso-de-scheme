; fuentes: UA-P08-E5
;;; propuesto
; A. Escribir camino-a-hoja?, que responde si una lista de valores es
; un camino de la raíz de un árbol n-ario a una de sus hojas: empieza
; en la raíz, cada valor es el de un hijo del anterior, y termina en
; una hoja. Con camino-a-hoja-bosque?, que responde si la lista es un
; camino desde la raíz de alguno de los árboles del bosque hasta una
; hoja.
; B. La raíz está en el nivel 1, sus hijos en el 2, sus nietos en el 3.
; Escribir etiquetas-del-nivel-nario, la lista de los valores de los
; nodos del nivel n (n >= 1), de izquierda a derecha, con
; etiquetas-del-nivel-bosque, lo mismo en un bosque cuyas raíces están
; en el nivel 1. Si el árbol no llega a ese nivel, la lista es vacía.
; (camino-a-hoja? '(a b d)
;   (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
;                       (crea-nodo 'c '())
;                       (crea-nodo 'b (list (crea-nodo 'd '())
;                                           (crea-nodo 'e '()))))))
;   ; ⇒ #t
; Con el mismo árbol, (etiquetas-del-nivel-nario ... 3) ⇒ (g d e).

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

; firma: (lista-de a) (arbol-nario-de a) -> booleano
(define (camino-a-hoja? l a)
  ...)

; firma: (lista-de a) (bosque-de a) -> booleano
(define (camino-a-hoja-bosque? l b)
  ...)

; firma: (arbol-nario-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-nario a n)
  ...)

; firma: (bosque-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-bosque b n)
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

; El primer valor tiene que ser la raíz. Si la raíz es una hoja, ahí
; termina la lista; si no, el resto de la lista baja por algún hijo.
; firma: (lista-de a) (arbol-nario-de a) -> booleano
(define (camino-a-hoja? l a)
  (and (pair? l)
       (equal? (car l) (nodo-valor a))
       (if (nodo-hoja? a)
           (null? (cdr l))
           (camino-a-hoja-bosque? (cdr l) (nodo-hijos a)))))

; Algún árbol del bosque tiene a l como camino.
; firma: (lista-de a) (bosque-de a) -> booleano
(define (camino-a-hoja-bosque? l b)
  (and (not (null? b))
       (or (camino-a-hoja? l (car b))
           (camino-a-hoja-bosque? l (cdr b)))))

; El nivel n de un árbol es el nivel n - 1 de su bosque.
; firma: (arbol-nario-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-nario a n)
  (if (= n 1)
      (list (nodo-valor a))
      (etiquetas-del-nivel-bosque (nodo-hijos a) (- n 1))))

; El nivel n de cada árbol, de izquierda a derecha.
; firma: (bosque-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-bosque b n)
  (if (null? b)
      '()
      (append (etiquetas-del-nivel-nario (car b) n)
              (etiquetas-del-nivel-bosque (cdr b) n))))
;;; alternativa con-caminos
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

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (con-raiz-adelante v caminos)
  (if (null? caminos)
      '()
      (cons (cons v (car caminos))
            (con-raiz-adelante v (cdr caminos)))))

; Los caminos de la raíz a cada hoja, del ejemplo 4-4-caminos.
; firma: (arbol-nario-de a) -> (lista-de (lista-de a))
(define (caminos a)
  (if (nodo-hoja? a)
      (list (list (nodo-valor a)))
      (con-raiz-adelante (nodo-valor a)
                         (caminos-bosque (nodo-hijos a)))))

; firma: (bosque-de a) -> (lista-de (lista-de a))
(define (caminos-bosque b)
  (if (null? b)
      '()
      (append (caminos (car b))
              (caminos-bosque (cdr b)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; l es un camino a una hoja si está en la lista de todos los caminos.
; firma: (lista-de a) (arbol-nario-de a) -> booleano
(define (camino-a-hoja? l a)
  (pertenece? l (caminos a)))

; firma: (lista-de a) (bosque-de a) -> booleano
(define (camino-a-hoja-bosque? l b)
  (pertenece? l (caminos-bosque b)))

; firma: (arbol-nario-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-nario a n)
  (if (= n 1)
      (list (nodo-valor a))
      (etiquetas-del-nivel-bosque (nodo-hijos a) (- n 1))))

; firma: (bosque-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-bosque b n)
  (if (null? b)
      '()
      (append (etiquetas-del-nivel-nario (car b) n)
              (etiquetas-del-nivel-bosque (cdr b) n))))
;;; alternativa por-bosques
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

; firma: (lista-de a) (arbol-nario-de a) -> booleano
(define (camino-a-hoja? l a)
  (and (pair? l)
       (equal? (car l) (nodo-valor a))
       (if (nodo-hoja? a)
           (null? (cdr l))
           (camino-a-hoja-bosque? (cdr l) (nodo-hijos a)))))

; firma: (lista-de a) (bosque-de a) -> booleano
(define (camino-a-hoja-bosque? l b)
  (and (not (null? b))
       (or (camino-a-hoja? l (car b))
           (camino-a-hoja-bosque? l (cdr b)))))

; Los valores de las raíces de un bosque, en orden.
; firma: (bosque-de a) -> (lista-de a)
(define (raices b)
  (if (null? b)
      '()
      (cons (nodo-valor (car b))
            (raices (cdr b)))))

; Todos los hijos de todos los árboles del bosque, en un solo bosque:
; el nivel siguiente.
; firma: (bosque-de a) -> (bosque-de a)
(define (hijos-de-todos b)
  (if (null? b)
      '()
      (append (nodo-hijos (car b))
              (hijos-de-todos (cdr b)))))

; El nivel 1 de un bosque son sus raíces; el nivel n, el nivel n - 1
; del bosque de todos sus hijos.
; firma: (bosque-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-bosque b n)
  (if (= n 1)
      (raices b)
      (etiquetas-del-nivel-bosque (hijos-de-todos b) (- n 1))))

; Un árbol es un bosque de un solo árbol.
; firma: (arbol-nario-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel-nario a n)
  (etiquetas-del-nivel-bosque (list a) n))
;;; pruebas
(define (arbol-de-l99)
  (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                      (crea-nodo 'c '())
                      (crea-nodo 'b (list (crea-nodo 'd '())
                                          (crea-nodo 'e '()))))))
(define (con-repetidos)
  (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 5 '())))
                     (crea-nodo 2 (list (crea-nodo 6 '())))
                     (crea-nodo 7 '()))))
(probar "A: un camino de la raíz a una hoja"
        (camino-a-hoja? '(a b d) (arbol-de-l99))
        #t)
(probar "A: el camino a una hoja que cuelga de la raíz"
        (camino-a-hoja? '(a c) (arbol-de-l99))
        #t)
(probar "A: un camino que termina antes de llegar a una hoja"
        (camino-a-hoja? '(a b) (arbol-de-l99))
        #f)
(probar "A: un camino que sigue después de una hoja"
        (camino-a-hoja? '(a c x) (arbol-de-l99))
        #f)
(probar "A: un camino que no empieza en la raíz"
        (camino-a-hoja? '(b d) (arbol-de-l99))
        #f)
(probar "A: valores del árbol que no forman un camino"
        (camino-a-hoja? '(a f d) (arbol-de-l99))
        #f)
(probar "A: la lista vacía no es un camino"
        (camino-a-hoja? '() (arbol-de-l99))
        #f)
(probar "A: una hoja sola tiene un camino de un valor"
        (camino-a-hoja? '(c) (crea-nodo 'c '()))
        #t)
(probar "A: dos hermanos con el mismo valor: el camino sigue por el segundo"
        (camino-a-hoja? '(1 2 6) (con-repetidos))
        #t)
(probar "A: en un bosque, un camino desde la raíz del segundo árbol"
        (camino-a-hoja-bosque? '(z) (list (crea-nodo 'x (list (crea-nodo 'y '())))
                                         (crea-nodo 'z '())))
        #t)
(probar "A: en el bosque vacío no hay caminos"
        (camino-a-hoja-bosque? '(a) '())
        #f)
(probar "B: el nivel 1 es la raíz"
        (etiquetas-del-nivel-nario (arbol-de-l99) 1)
        '(a))
(probar "B: el nivel 2"
        (etiquetas-del-nivel-nario (arbol-de-l99) 2)
        '(f c b))
(probar "B: el nivel 3, de izquierda a derecha"
        (etiquetas-del-nivel-nario (arbol-de-l99) 3)
        '(g d e))
(probar "B: un nivel más allá de las hojas"
        (etiquetas-del-nivel-nario (arbol-de-l99) 4)
        '())
(probar "B: el nivel 3 de un árbol de números"
        (etiquetas-del-nivel-nario
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '())
                                              (crea-nodo 4 '())
                                              (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '())))))
         3)
        '(1 4 2 7))
(probar "B: el nivel 1 de un bosque son sus raíces"
        (etiquetas-del-nivel-bosque (list (crea-nodo 'x (list (crea-nodo 'y '())))
                                          (crea-nodo 'z '()))
                                    1)
        '(x z))
(probar "B: el bosque vacío no tiene niveles"
        (etiquetas-del-nivel-bosque '() 1)
        '())
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: un camino de la raíz a una hoja"
        (camino-a-hoja? '(a f g) (arbol-de-l99))
        #t)
(probar "con otra representación: un camino que termina antes"
        (camino-a-hoja? '(a f) (arbol-de-l99))
        #f)
(probar "con otra representación: el nivel 3"
        (etiquetas-del-nivel-nario (arbol-de-l99) 3)
        '(g d e))
