; fuentes: 61A-MT2-3.P3, UA-P08-E3, PY-sp22-lab14.filter-odd
;;; propuesto
; En un árbol n-ario de enteros, la pregunta es even? (¿es par?).
; Escribir, cada una con su función para el bosque:
; A. etiquetas-pares, la lista de los valores pares del árbol, en
;    preorden (cada nodo antes que sus hijos, de izquierda a derecha);
; B. hojas-pares, la lista de los valores pares de las hojas, de
;    izquierda a derecha;
; C. todas-las-hojas-pares?, si todas las hojas tienen valor par, sin
;    usar B;
; D. impares-tachadas, el árbol de la misma forma con cada valor impar
;    reemplazado por #f.
; (etiquetas-pares
;   (crea-nodo 6 (list (crea-nodo 3 (list (crea-nodo 8 '()) (crea-nodo 5 '())))
;                      (crea-nodo 4 (list (crea-nodo 7 '())))
;                      (crea-nodo 9 '()))))   ; ⇒ (6 8 4)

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

; firma: (arbol-nario-de entero) -> (lista-de entero)
(define (etiquetas-pares a)
  ...)

; firma: (bosque-de entero) -> (lista-de entero)
(define (etiquetas-pares-bosque b)
  ...)

; firma: (arbol-nario-de entero) -> (lista-de entero)
(define (hojas-pares a)
  ...)

; firma: (bosque-de entero) -> (lista-de entero)
(define (hojas-pares-bosque b)
  ...)

; firma: (arbol-nario-de entero) -> booleano
(define (todas-las-hojas-pares? a)
  ...)

; firma: (bosque-de entero) -> booleano
(define (todas-las-hojas-pares-bosque? b)
  ...)

; firma: (arbol-nario-de entero) -> (arbol-nario-de (entero o #f))
(define (impares-tachadas a)
  ...)

; firma: (bosque-de entero) -> (bosque-de (entero o #f))
(define (impares-tachadas-bosque b)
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

; El valor de la raíz, si es par, delante de los pares del bosque.
; firma: (arbol-nario-de entero) -> (lista-de entero)
(define (etiquetas-pares a)
  (if (even? (nodo-valor a))
      (cons (nodo-valor a) (etiquetas-pares-bosque (nodo-hijos a)))
      (etiquetas-pares-bosque (nodo-hijos a))))

; firma: (bosque-de entero) -> (lista-de entero)
(define (etiquetas-pares-bosque b)
  (if (null? b)
      '()
      (append (etiquetas-pares (car b))
              (etiquetas-pares-bosque (cdr b)))))

; Una hoja aporta su valor si es par; un nodo con hijos no aporta el
; suyo, solo las hojas de su bosque.
; firma: (arbol-nario-de entero) -> (lista-de entero)
(define (hojas-pares a)
  (cond ((not (nodo-hoja? a)) (hojas-pares-bosque (nodo-hijos a)))
        ((even? (nodo-valor a)) (list (nodo-valor a)))
        (else '())))

; firma: (bosque-de entero) -> (lista-de entero)
(define (hojas-pares-bosque b)
  (if (null? b)
      '()
      (append (hojas-pares (car b))
              (hojas-pares-bosque (cdr b)))))

; La hoja se pregunta antes que el bosque: el bosque vacío de una hoja
; respondería #t sin mirar su valor.
; firma: (arbol-nario-de entero) -> booleano
(define (todas-las-hojas-pares? a)
  (if (nodo-hoja? a)
      (even? (nodo-valor a))
      (todas-las-hojas-pares-bosque? (nodo-hijos a))))

; En el bosque vacío no hay ninguna hoja impar: #t.
; firma: (bosque-de entero) -> booleano
(define (todas-las-hojas-pares-bosque? b)
  (or (null? b)
      (and (todas-las-hojas-pares? (car b))
           (todas-las-hojas-pares-bosque? (cdr b)))))

; Un nodo nuevo, con el valor tachado si es impar, y el bosque tachado.
; firma: (arbol-nario-de entero) -> (arbol-nario-de (entero o #f))
(define (impares-tachadas a)
  (crea-nodo (if (even? (nodo-valor a)) (nodo-valor a) #f)
             (impares-tachadas-bosque (nodo-hijos a))))

; firma: (bosque-de entero) -> (bosque-de (entero o #f))
(define (impares-tachadas-bosque b)
  (if (null? b)
      '()
      (cons (impares-tachadas (car b))
            (impares-tachadas-bosque (cdr b)))))
;;; alternativa en-dos-pasos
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

; Primer paso, sobre el árbol: todos los valores, o todas las hojas.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden-nario a)
  (cons (nodo-valor a) (preorden-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> (lista-de a)
(define (preorden-bosque b)
  (if (null? b)
      '()
      (append (preorden-nario (car b))
              (preorden-bosque (cdr b)))))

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

; Segundo paso, sobre una lista, como en el capítulo 3.
; firma: (lista-de entero) -> (lista-de entero)
(define (solo-pares l)
  (cond ((null? l) '())
        ((even? (car l)) (cons (car l) (solo-pares (cdr l))))
        (else (solo-pares (cdr l)))))

; firma: (lista-de entero) -> booleano
(define (todos-pares? l)
  (or (null? l)
      (and (even? (car l))
           (todos-pares? (cdr l)))))

; firma: (arbol-nario-de entero) -> (lista-de entero)
(define (etiquetas-pares a)
  (solo-pares (preorden-nario a)))

; firma: (bosque-de entero) -> (lista-de entero)
(define (etiquetas-pares-bosque b)
  (solo-pares (preorden-bosque b)))

; firma: (arbol-nario-de entero) -> (lista-de entero)
(define (hojas-pares a)
  (solo-pares (hojas-nario a)))

; firma: (bosque-de entero) -> (lista-de entero)
(define (hojas-pares-bosque b)
  (solo-pares (hojas-bosque b)))

; firma: (arbol-nario-de entero) -> booleano
(define (todas-las-hojas-pares? a)
  (todos-pares? (hojas-nario a)))

; firma: (bosque-de entero) -> booleano
(define (todas-las-hojas-pares-bosque? b)
  (todos-pares? (hojas-bosque b)))

; firma: (arbol-nario-de entero) -> (arbol-nario-de (entero o #f))
(define (impares-tachadas a)
  (crea-nodo (if (even? (nodo-valor a)) (nodo-valor a) #f)
             (impares-tachadas-bosque (nodo-hijos a))))

; firma: (bosque-de entero) -> (bosque-de (entero o #f))
(define (impares-tachadas-bosque b)
  (if (null? b)
      '()
      (cons (impares-tachadas (car b))
            (impares-tachadas-bosque (cdr b)))))
;;; pruebas
(define (crea-hoja-nario v)
  (crea-nodo v '()))
(probar "etiquetas-pares de una hoja par"
        (etiquetas-pares (crea-hoja-nario 4))
        '(4))
(probar "etiquetas-pares de una hoja impar"
        (etiquetas-pares (crea-hoja-nario 7))
        '())
(probar "etiquetas-pares en preorden"
        (etiquetas-pares
         (crea-nodo 6 (list (crea-nodo 3 (list (crea-hoja-nario 8) (crea-hoja-nario 5)))
                            (crea-nodo 4 (list (crea-hoja-nario 7)
                                               (crea-nodo 2 (list (crea-hoja-nario 1)
                                                                  (crea-hoja-nario 10)))))
                            (crea-hoja-nario 9))))
        '(6 8 4 2 10))
(probar "etiquetas-pares: un padre impar no esconde a sus hijos pares"
        (etiquetas-pares
         (crea-nodo 1 (list (crea-nodo 3 (list (crea-hoja-nario 2))) (crea-hoja-nario 0))))
        '(2 0))
(probar "etiquetas-pares-bosque del bosque vacío"
        (etiquetas-pares-bosque '())
        '())
(probar "hojas-pares de una hoja par"
        (hojas-pares (crea-hoja-nario -2))
        '(-2))
(probar "hojas-pares: los nodos internos pares no cuentan"
        (hojas-pares
         (crea-nodo 6 (list (crea-nodo 3 (list (crea-hoja-nario 8) (crea-hoja-nario 5)))
                            (crea-nodo 4 (list (crea-hoja-nario 7)
                                               (crea-nodo 2 (list (crea-hoja-nario 1)
                                                                  (crea-hoja-nario 10)))))
                            (crea-hoja-nario 9))))
        '(8 10))
(probar "hojas-pares de un árbol sin hojas pares"
        (hojas-pares (crea-nodo 2 (list (crea-hoja-nario 1) (crea-hoja-nario 3))))
        '())
(probar "hojas-pares-bosque de dos hojas"
        (hojas-pares-bosque (list (crea-hoja-nario 4) (crea-hoja-nario 6)))
        '(4 6))
(probar "todas-las-hojas-pares? de una hoja impar"
        (todas-las-hojas-pares? (crea-hoja-nario 5))
        #f)
(probar "todas-las-hojas-pares? de una hoja par"
        (todas-las-hojas-pares? (crea-hoja-nario 0))
        #t)
(probar "todas-las-hojas-pares?: la raíz impar no importa"
        (todas-las-hojas-pares?
         (crea-nodo 1 (list (crea-nodo 3 (list (crea-hoja-nario 2) (crea-hoja-nario 4)))
                            (crea-hoja-nario 6))))
        #t)
(probar "todas-las-hojas-pares?: la última hoja es impar"
        (todas-las-hojas-pares?
         (crea-nodo 2 (list (crea-hoja-nario 4) (crea-nodo 6 (list (crea-hoja-nario 8)
                                                                 (crea-hoja-nario 9))))))
        #f)
(probar "todas-las-hojas-pares-bosque? del bosque vacío"
        (todas-las-hojas-pares-bosque? '())
        #t)
(probar "impares-tachadas de una hoja impar"
        (impares-tachadas (crea-hoja-nario 7))
        (crea-hoja-nario #f))
(probar "impares-tachadas conserva la forma"
        (impares-tachadas
         (crea-nodo 6 (list (crea-nodo 3 (list (crea-hoja-nario 8) (crea-hoja-nario 5)))
                            (crea-hoja-nario 9))))
        '(6 (#f (8) (#f)) (#f)))
(probar "impares-tachadas de un árbol todo par no cambia"
        (impares-tachadas (crea-nodo 2 (list (crea-hoja-nario 4) (crea-hoja-nario 6))))
        '(2 (4) (6)))
(probar "impares-tachadas-bosque del bosque vacío"
        (impares-tachadas-bosque '())
        '())
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: etiquetas-pares"
        (etiquetas-pares
         (crea-nodo 6 (list (crea-nodo 3 (list (crea-hoja-nario 8) (crea-hoja-nario 5)))
                            (crea-nodo 4 (list (crea-hoja-nario 7)
                                               (crea-nodo 2 (list (crea-hoja-nario 1)
                                                                  (crea-hoja-nario 10)))))
                            (crea-hoja-nario 9))))
        '(6 8 4 2 10))
(probar "con otra representación: hojas-pares"
        (hojas-pares
         (crea-nodo 6 (list (crea-nodo 3 (list (crea-hoja-nario 8) (crea-hoja-nario 5)))
                            (crea-hoja-nario 10))))
        '(8 10))
(probar "con otra representación: todas-las-hojas-pares?"
        (todas-las-hojas-pares?
         (crea-nodo 1 (list (crea-nodo 3 (list (crea-hoja-nario 2) (crea-hoja-nario 4)))
                            (crea-hoja-nario 6))))
        #t)
(probar "con otra representación: impares-tachadas"
        (impares-tachadas
         (crea-nodo 6 (list (crea-nodo 3 (list (crea-hoja-nario 8) (crea-hoja-nario 5)))
                            (crea-hoja-nario 9))))
        (crea-nodo 6 (list (crea-nodo #f (list (crea-hoja-nario 8) (crea-hoja-nario #f)))
                           (crea-hoja-nario #f))))
