; fuentes: UA06-C6-E4
;;; propuesto
; Escribir espejo-nario, el árbol reflejado: el mismo árbol, con los
; hijos de cada nodo en el orden inverso, en todos los niveles. Con
; espejo-bosque, que devuelve el bosque reflejado: sus árboles en el
; orden inverso, y cada uno reflejado. El resultado se arma con
; crea-nodo.
; (espejo-nario
;   (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
;                       (crea-nodo 'c '())
;                       (crea-nodo 'b (list (crea-nodo 'd '())
;                                           (crea-nodo 'e '()))))))
;   ; ⇒ (a (b (e) (d)) (c) (f (g)))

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

; firma: (arbol-nario-de a) -> (arbol-nario-de a)
(define (espejo-nario a)
  ...)

; firma: (bosque-de a) -> (bosque-de a)
(define (espejo-bosque b)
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

; La raíz queda en su lugar; el bosque se refleja.
; firma: (arbol-nario-de a) -> (arbol-nario-de a)
(define (espejo-nario a)
  (crea-nodo (nodo-valor a)
             (espejo-bosque (nodo-hijos a))))

; El resto reflejado, y al final el primer árbol, reflejado: es la
; reversa de una lista, con espejo-nario aplicado a cada árbol.
; firma: (bosque-de a) -> (bosque-de a)
(define (espejo-bosque b)
  (if (null? b)
      '()
      (append (espejo-bosque (cdr b))
              (list (espejo-nario (car b))))))
;;; alternativa acumulador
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

; firma: (arbol-nario-de a) -> (arbol-nario-de a)
(define (espejo-nario a)
  (crea-nodo (nodo-valor a)
             (espejo-bosque (nodo-hijos a))))

; Como invertida-sobre de la sección 3.7: cada árbol, reflejado, pasa
; adelante de los ya hechos, y el último que pasa queda primero.
; firma: (bosque-de a) (bosque-de a) -> (bosque-de a)
(define (espejo-bosque-sobre b hecho)
  (if (null? b)
      hecho
      (espejo-bosque-sobre (cdr b)
                           (cons (espejo-nario (car b)) hecho))))

; firma: (bosque-de a) -> (bosque-de a)
(define (espejo-bosque b)
  (espejo-bosque-sobre b '()))
;;; pruebas
(define (arbol-de-l99)
  (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                      (crea-nodo 'c '())
                      (crea-nodo 'b (list (crea-nodo 'd '())
                                          (crea-nodo 'e '()))))))
(define (arbol-de-l99-reflejado)
  (crea-nodo 'a (list (crea-nodo 'b (list (crea-nodo 'e '())
                                          (crea-nodo 'd '())))
                      (crea-nodo 'c '())
                      (crea-nodo 'f (list (crea-nodo 'g '()))))))
(probar "el árbol de L-99"
        (espejo-nario (arbol-de-l99))
        '(a (b (e) (d)) (c) (f (g))))
(probar "una hoja queda igual"
        (espejo-nario (crea-nodo 'c '()))
        '(c))
(probar "un árbol de números, en todos los niveles"
        (espejo-nario
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '())
                                              (crea-nodo 4 '())
                                              (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        '(5 (6 (7)) (8) (3 (2) (4) (1))))
(probar "una cadena queda igual"
        (espejo-nario (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()))))))
        '(1 (2 (3))))
(probar "reflejar dos veces deja el árbol como estaba"
        (espejo-nario (espejo-nario (arbol-de-l99)))
        (arbol-de-l99))
(probar "el bosque vacío"
        (espejo-bosque '())
        '())
(probar "un bosque: los árboles al revés, y cada uno reflejado"
        (espejo-bosque (list (crea-nodo 'x (list (crea-nodo 'y '()) (crea-nodo 'z '())))
                             (crea-nodo 'w '())))
        '((w) (x (z) (y))))
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: el árbol de L-99"
        (espejo-nario (arbol-de-l99))
        (arbol-de-l99-reflejado))
(probar "con otra representación: el resultado se escribe distinto"
        (espejo-nario (crea-nodo 'b (list (crea-nodo 'd '()) (crea-nodo 'e '()))))
        '(b ((e ()) (d ()))))
(probar "con otra representación: reflejar dos veces"
        (espejo-nario (espejo-nario (arbol-de-l99)))
        (arbol-de-l99))
