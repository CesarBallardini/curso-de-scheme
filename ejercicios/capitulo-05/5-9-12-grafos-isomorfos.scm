; fuentes: L99-P85
;;; propuesto
; Los grafos no dirigidos se escriben como (nodos aristas), con cada
; arista (a b) una sola vez y en cualquiera de sus dos sentidos. Dos
; grafos son isomorfos si hay una correspondencia uno a uno entre sus
; nodos que lleva las aristas del primero exactamente a las del segundo.
; Una correspondencia es una lista de asociación ((a . 1) (b . 2) ...)
; que da, para cada nodo del primero, su nodo en el segundo.
;
; A. misma-arista?: ¿las aristas a y b unen los mismos dos nodos, en
;    cualquier sentido? mismas-aristas?: ¿las listas de aristas as y bs
;    son iguales como conjuntos de aristas? (Ninguna lista repite una
;    arista.)
;    (mismas-aristas? '((a b) (b c)) '((c b) (a b))) ; ⇒ #t
; B. renombradas: las aristas as con cada nodo cambiado por el que le
;    da la correspondencia f.
;    (renombradas '((a . 1) (b . 2) (c . 3)) '((a b) (c b))) ; ⇒ ((1 2) (3 2))
; C. isomorfismos: todas las correspondencias que llevan las aristas de
;    g1 a las de g2, armando una por cada permutación de los nodos de g2
;    (su orden no importa); la lista vacía si los grafos tienen distinta
;    cantidad de nodos. isomorfismo: la primera de ellas, o #f si no
;    hay, probando las permutaciones una por una, en el orden de
;    permutaciones. isomorfos?: ¿hay alguna?

; Del ★ 5-9-01: permutaciones, con mapeo-aplanado (sección 5.2) y
; sin-primero (sección 3.2).
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; De la sección 5.4: filtrar, todos? y alguno?.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; A.
; firma: (lista-de nodo) (lista-de nodo) -> booleano
(define (misma-arista? a b)
  ...)

; firma: (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) -> booleano
(define (mismas-aristas? as bs)
  ...)

; B.
; firma: (tabla-de nodo nodo) (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (renombradas f as)
  ...)

; C.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (lista-de (tabla-de nodo nodo))
(define (isomorfismos g1 g2)
  ...)

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (o-falso (tabla-de nodo nodo))
(define (isomorfismo g1 g2)
  ...)

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (isomorfos? g1 g2)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Una arista es un par sin orden: (a b) y (b a) son la misma.
; firma: (lista-de nodo) (lista-de nodo) -> booleano
(define (misma-arista? a b)
  (or (equal? a b)
      (equal? a (list (cadr b) (car b)))))

; Sin repetidas, dos conjuntos son iguales si tienen el mismo tamaño y
; cada arista de as está en bs.
; firma: (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) -> booleano
(define (mismas-aristas? as bs)
  (and (= (length as) (length bs))
       (todos? (lambda (a) (alguno? (lambda (b) (misma-arista? a b)) bs))
               as)))

; firma: (tabla-de nodo nodo) (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (renombradas f as)
  (map (lambda (a) (list (cdr (assq (car a) f)) (cdr (assq (cadr a) f))))
       as))

; Generar: una correspondencia por cada orden de los nodos de g2.
; Probar: que renombre las aristas de g1 en las de g2.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (lista-de (tabla-de nodo nodo))
(define (isomorfismos g1 g2)
  (if (= (length (car g1)) (length (car g2)))
      (filtrar (lambda (f) (mismas-aristas? (renombradas f (cadr g1)) (cadr g2)))
               (map (lambda (p) (map cons (car g1) p))
                    (permutaciones (car g2))))
      '()))

; El primer éxito: se prueban las permutaciones en orden, y la búsqueda
; termina en la primera que sirve.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (o-falso (tabla-de nodo nodo))
(define (isomorfismo g1 g2)
  (if (= (length (car g1)) (length (car g2)))
      (let probada ((ps (permutaciones (car g2))))
        (cond ((null? ps) #f)
              ((mismas-aristas? (renombradas (map cons (car g1) (car ps)) (cadr g1))
                                (cadr g2))
               (map cons (car g1) (car ps)))
              (else (probada (cdr ps)))))
      #f))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (isomorfos? g1 g2)
  (if (isomorfismo g1 g2) #t #f))
;;; alternativa desde-la-lista-de-exitos
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Una arista es un par sin orden: (a b) y (b a) son la misma.
; firma: (lista-de nodo) (lista-de nodo) -> booleano
(define (misma-arista? a b)
  (or (equal? a b)
      (equal? a (list (cadr b) (car b)))))

; Sin repetidas, dos conjuntos son iguales si tienen el mismo tamaño y
; cada arista de as está en bs.
; firma: (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) -> booleano
(define (mismas-aristas? as bs)
  (and (= (length as) (length bs))
       (todos? (lambda (a) (alguno? (lambda (b) (misma-arista? a b)) bs))
               as)))

; firma: (tabla-de nodo nodo) (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (renombradas f as)
  (map (lambda (a) (list (cdr (assq (car a) f)) (cdr (assq (cadr a) f))))
       as))

; Antes de buscar, una pregunta barata: dos grafos isomorfos tienen la
; misma cantidad de aristas. Y el primer éxito sale de la lista de
; éxitos, que se calcula entera.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (lista-de (tabla-de nodo nodo))
(define (isomorfismos g1 g2)
  (if (and (= (length (car g1)) (length (car g2)))
           (= (length (cadr g1)) (length (cadr g2))))
      (filtrar (lambda (f) (mismas-aristas? (renombradas f (cadr g1)) (cadr g2)))
               (map (lambda (p) (map cons (car g1) p))
                    (permutaciones (car g2))))
      '()))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (o-falso (tabla-de nodo nodo))
(define (isomorfismo g1 g2)
  (let ((todos (isomorfismos g1 g2)))
    (if (null? todos)
        #f
        (car todos))))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (isomorfos? g1 g2)
  (not (null? (isomorfismos g1 g2))))
;;; pruebas
(probar "A. la misma arista dada vuelta" (misma-arista? '(a b) '(b a)) #t)
(probar "A. la misma arista igual" (misma-arista? '(a b) '(a b)) #t)
(probar "A. aristas distintas" (misma-arista? '(a b) '(a c)) #f)
(probar "A. mismas aristas en otro orden y sentido"
        (mismas-aristas? '((a b) (b c)) '((c b) (a b))) #t)
(probar "A. sobra una arista" (mismas-aristas? '((a b)) '((a b) (b c))) #f)
(probar "A. una arista distinta" (mismas-aristas? '((a b) (b c)) '((a b) (a c))) #f)
(probar "A. sin aristas" (mismas-aristas? '() '()) #t)
(probar "B. renombrar dos aristas"
        (renombradas '((a . 1) (b . 2) (c . 3)) '((a b) (c b))) '((1 2) (3 2)))
(probar "B. sin aristas" (renombradas '((a . x)) '()) '())
(probar "B. una correspondencia que da vuelta"
        (renombradas '((p . q) (q . p)) '((p q))) '((q p)))
(probar "C. un camino de cuatro nodos y otro: dos maneras"
        (let ((fs (isomorfismos '((a b c d) ((a b) (b c) (c d)))
                                '((1 2 3 4) ((2 3) (1 2) (4 3))))))
          (list (length fs)
                (if (member '((a . 1) (b . 2) (c . 3) (d . 4)) fs) #t #f)
                (if (member '((a . 4) (b . 3) (c . 2) (d . 1)) fs) #t #f)))
        '(2 #t #t))
(probar "C. un cuadrado sobre sí mismo: ocho"
        (length (isomorfismos '((a b c d) ((a b) (b c) (c d) (d a)))
                              '((a b c d) ((a b) (b c) (c d) (d a)))))
        8)
(probar "C. una estrella y un camino no son isomorfos"
        (isomorfismos '((a b c d) ((a b) (a c) (a d)))
                      '((1 2 3 4) ((1 2) (2 3) (3 4))))
        '())
(probar "C. distinta cantidad de nodos"
        (isomorfismos '((a b) ((a b))) '((1 2 3) ((1 2)))) '())
(probar "C. la casa y la casa con otros nombres: dos"
        (length (isomorfismos '((a b c d e) ((a b) (b c) (c d) (d a) (a e) (b e)))
                              '((v w x y z) ((z w) (z v) (v w) (w x) (x y) (y v)))))
        2)
(probar "C. el primero lleva las aristas a las del otro"
        (let* ((g1 '((a b c d e) ((a b) (b c) (c d) (d a) (a e) (b e))))
               (g2 '((v w x y z) ((z w) (z v) (v w) (w x) (x y) (y v))))
               (f (isomorfismo g1 g2))
               (imagen (map (lambda (a)
                              (list (cdr (assq (car a) f)) (cdr (assq (cadr a) f))))
                            (cadr g1))))
          (list (length f)
                (apply + (map (lambda (b)
                                (if (or (member b imagen)
                                        (member (list (cadr b) (car b)) imagen))
                                    1
                                    0))
                              (cadr g2)))))
        '(5 6))
(probar "C. no hay primero entre la estrella y el camino"
        (isomorfismo '((a b c d) ((a b) (a c) (a d)))
                     '((1 2 3 4) ((1 2) (2 3) (3 4))))
        #f)
(probar "C. distinta cantidad de nodos, sin primero"
        (isomorfismo '((a) ()) '((1 2) ()))
        #f)
(probar "C. un triángulo con un nodo suelto y un camino de cuatro"
        (isomorfos? '((a b c d) ((a b) (b c) (c a)))
                    '((1 2 3 4) ((1 2) (2 3) (3 4))))
        #f)
(probar "C. un ciclo de cinco y una estrella de cinco puntas dibujada de un trazo"
        (isomorfos? '((a b c d e) ((a b) (b c) (c d) (d e) (e a)))
                    '((1 2 3 4 5) ((1 3) (3 5) (5 2) (2 4) (4 1))))
        #t)
