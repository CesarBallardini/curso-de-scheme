; fuentes: FRSF-guia2-ej37
;;; propuesto
; Un árbol n-ario de bits (0 y 1) representa un lenguaje: cada palabra
; del lenguaje es una rama, la lista de los bits de un camino que va de
; la raíz hasta una hoja. Escribir:
; A. palabra-del-lenguaje?, si una palabra (una lista no vacía de bits)
;    es una rama del árbol, con palabra-del-bosque? para un bosque (si
;    es una rama de alguno de sus árboles);
; B. arbol-de-bits?, si todos los valores del árbol son 0 o 1 y ningún
;    nodo tiene dos hijos con el mismo bit, con bosque-de-bits? para un
;    bosque.
; (palabra-del-lenguaje? '(1 0 1 1) lenguaje)   ; ⇒ #t
; (palabra-del-lenguaje? '(1 0 1) lenguaje)     ; ⇒ #f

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

; El lenguaje del dibujo: sus palabras son 100, 1011, 10101 y 110.
(define lenguaje
  (crea-nodo 1
             (list (crea-nodo 0
                              (list (crea-nodo 1
                                               (list (crea-nodo 1 '())
                                                     (crea-nodo 0 (list (crea-nodo 1 '())))))
                                    (crea-nodo 0 '())))
                   (crea-nodo 1 (list (crea-nodo 0 '()))))))

; firma: (lista-de natural) (arbol-nario-de natural) -> booleano
(define (palabra-del-lenguaje? p a)
  ...)

; firma: (lista-de natural) (bosque-de natural) -> booleano
(define (palabra-del-bosque? p b)
  ...)

; firma: (arbol-nario-de a) -> booleano
(define (arbol-de-bits? a)
  ...)

; firma: (bosque-de a) -> booleano
(define (bosque-de-bits? b)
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

; El lenguaje del dibujo: sus palabras son 100, 1011, 10101 y 110.
(define lenguaje
  (crea-nodo 1
             (list (crea-nodo 0
                              (list (crea-nodo 1
                                               (list (crea-nodo 1 '())
                                                     (crea-nodo 0 (list (crea-nodo 1 '())))))
                                    (crea-nodo 0 '())))
                   (crea-nodo 1 (list (crea-nodo 0 '()))))))

; El primer bit tiene que ser el de la raíz. Si era el último, la raíz
; tiene que ser una hoja; si no, el resto de la palabra tiene que ser
; una rama de alguno de los hijos.
; firma: (lista-de natural) (arbol-nario-de natural) -> booleano
(define (palabra-del-lenguaje? p a)
  (and (= (car p) (nodo-valor a))
       (if (null? (cdr p))
           (nodo-hoja? a)
           (palabra-del-bosque? (cdr p) (nodo-hijos a)))))

; firma: (lista-de natural) (bosque-de natural) -> booleano
(define (palabra-del-bosque? p b)
  (and (not (null? b))
       (or (palabra-del-lenguaje? p (car b))
           (palabra-del-bosque? p (cdr b)))))

; firma: a -> booleano
(define (bit? x)
  (or (eqv? x 0) (eqv? x 1)))

; firma: (arbol-nario-de a) -> booleano
(define (arbol-de-bits? a)
  (and (bit? (nodo-valor a))
       (bosque-de-bits? (nodo-hijos a))))

; Cada árbol es de bits, y la raíz del primero no se repite en el resto.
; firma: (bosque-de a) -> booleano
(define (bosque-de-bits? b)
  (or (null? b)
      (and (arbol-de-bits? (car b))
           (not (raiz-en-bosque? (nodo-valor (car b)) (cdr b)))
           (bosque-de-bits? (cdr b)))))

; Si x es la raíz de algún árbol del bosque.
; firma: a (bosque-de a) -> booleano
(define (raiz-en-bosque? x b)
  (and (not (null? b))
       (or (eqv? x (nodo-valor (car b)))
           (raiz-en-bosque? x (cdr b)))))
;;; alternativa desde-el-bosque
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

; El lenguaje del dibujo: sus palabras son 100, 1011, 10101 y 110.
(define lenguaje
  (crea-nodo 1
             (list (crea-nodo 0
                              (list (crea-nodo 1
                                               (list (crea-nodo 1 '())
                                                     (crea-nodo 0 (list (crea-nodo 1 '())))))
                                    (crea-nodo 0 '())))
                   (crea-nodo 1 (list (crea-nodo 0 '()))))))

; El árbol es un bosque de un solo árbol: toda la búsqueda se hace en
; la función del bosque.
; firma: (lista-de natural) (arbol-nario-de natural) -> booleano
(define (palabra-del-lenguaje? p a)
  (palabra-del-bosque? p (list a)))

; firma: (lista-de natural) (bosque-de natural) -> booleano
(define (palabra-del-bosque? p b)
  (cond ((null? b) #f)
        ((and (= (car p) (nodo-valor (car b)))
              (if (null? (cdr p))
                  (nodo-hoja? (car b))
                  (palabra-del-bosque? (cdr p) (nodo-hijos (car b)))))
         #t)
        (else (palabra-del-bosque? p (cdr b)))))

; firma: a -> booleano
(define (bit? x)
  (or (eqv? x 0) (eqv? x 1)))

; firma: (arbol-nario-de a) -> booleano
(define (arbol-de-bits? a)
  (and (bit? (nodo-valor a))
       (bosque-de-bits? (nodo-hijos a))))

; Con a lo sumo dos hijos, distintos y los dos bits: alcanza mirar el
; largo y comparar los dos primeros.
; firma: (bosque-de a) -> booleano
(define (bosque-de-bits? b)
  (cond ((null? b) #t)
        ((null? (cdr b)) (arbol-de-bits? (car b)))
        ((null? (cddr b))
         (and (not (eqv? (nodo-valor (car b)) (nodo-valor (cadr b))))
              (arbol-de-bits? (car b))
              (arbol-de-bits? (cadr b))))
        (else #f)))
;;; pruebas
(probar "1011 es una rama"
        (palabra-del-lenguaje? '(1 0 1 1) lenguaje)
        #t)
(probar "10101 es una rama"
        (palabra-del-lenguaje? '(1 0 1 0 1) lenguaje)
        #t)
(probar "100 y 110 también"
        (list (palabra-del-lenguaje? '(1 0 0) lenguaje)
              (palabra-del-lenguaje? '(1 1 0) lenguaje))
        '(#t #t))
(probar "101 llega a un nodo que no es hoja"
        (palabra-del-lenguaje? '(1 0 1) lenguaje)
        #f)
(probar "la raíz sola no es una palabra"
        (palabra-del-lenguaje? '(1) lenguaje)
        #f)
(probar "una palabra que empieza con otro bit"
        (palabra-del-lenguaje? '(0 1 1) lenguaje)
        #f)
(probar "una palabra que sigue después de una hoja"
        (palabra-del-lenguaje? '(1 1 0 0) lenguaje)
        #f)
(probar "el lenguaje de una sola hoja"
        (palabra-del-lenguaje? '(0) (crea-nodo 0 '()))
        #t)
(probar "con dos hijos iguales, se busca en los dos"
        (palabra-del-lenguaje? '(1 0 1)
                               (crea-nodo 1 (list (crea-nodo 0 '())
                                                  (crea-nodo 0 (list (crea-nodo 1 '()))))))
        #t)
(probar "el bosque vacío no tiene palabras"
        (palabra-del-bosque? '(1) '())
        #f)
(probar "una palabra de un bosque de dos árboles"
        (palabra-del-bosque? '(0 1) (list (crea-nodo 1 '()) (crea-nodo 0 (list (crea-nodo 1 '())))))
        #t)
(probar "el lenguaje del ejemplo es de bits"
        (arbol-de-bits? lenguaje)
        #t)
(probar "una hoja con un 1"
        (arbol-de-bits? (crea-nodo 1 '()))
        #t)
(probar "una hoja con un 2"
        (arbol-de-bits? (crea-nodo 2 '()))
        #f)
(probar "un símbolo en lo profundo"
        (arbol-de-bits? (crea-nodo 1 (list (crea-nodo 0 (list (crea-nodo 'a '()))))))
        #f)
(probar "dos hijos con el mismo bit"
        (arbol-de-bits? (crea-nodo 1 (list (crea-nodo 0 '()) (crea-nodo 0 '()))))
        #f)
(probar "dos hermanos iguales más abajo"
        (arbol-de-bits? (crea-nodo 1 (list (crea-nodo 1 (list (crea-nodo 1 '()) (crea-nodo 0 '()) (crea-nodo 1 '()))))))
        #f)
(probar "el bosque vacío es de bits"
        (bosque-de-bits? '())
        #t)
(probar "un bosque con un 0 y un 1"
        (bosque-de-bits? (list (crea-nodo 0 '()) (crea-nodo 1 (list (crea-nodo 0 '())))))
        #t)
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: 10101 es una rama"
        (palabra-del-lenguaje? '(1 0 1 0 1)
                               (crea-nodo 1 (list (crea-nodo 0 (list (crea-nodo 1 (list (crea-nodo 0 (list (crea-nodo 1 '()))))))))))
        #t)
(probar "con otra representación: 10 llega a un nodo que no es hoja"
        (palabra-del-lenguaje? '(1 0)
                               (crea-nodo 1 (list (crea-nodo 0 (list (crea-nodo 1 '()))))))
        #f)
(probar "con otra representación: dos hijos con el mismo bit"
        (arbol-de-bits? (crea-nodo 1 (list (crea-nodo 0 '()) (crea-nodo 0 '()))))
        #f)
(probar "con otra representación: un árbol de bits"
        (arbol-de-bits? (crea-nodo 1 (list (crea-nodo 0 '()) (crea-nodo 1 (list (crea-nodo 1 '()))))))
        #t)
