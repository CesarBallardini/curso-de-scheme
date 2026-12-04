; fuentes: TEC-EX-23, ML-3.72, FT96-PS5-T, UCO13-P4-E1..E7, UCO-P4-E3
;;; propuesto
; Una matriz es una lista de filas, y cada fila es una lista de números,
; todas del mismo largo. Un vector es una lista de números.
; matrices-iguales?: si tienen los mismos números, comparados con =.
; suma-de-matrices: la suma elemento a elemento de dos matrices de la
; misma forma.
; por-escalar: cada elemento multiplicado por k.
; traspuesta: las columnas como filas. Usar primeros-de-cada-una, de la
; sección, y restos-de-cada-una.
; matriz-por-vector: el producto interno de cada fila con v.
; matriz-por-matriz: el producto de a por b.
; vectores-concatenados: dos vectores de Scheme (#(...)) uno detrás del
; otro, pasando por listas.
; columna: la columna j, desde 0, de una matriz dada como vector de
; vectores, como lista.
; (traspuesta '((1 2 3) (4 5 6))) ; ⇒ ((1 4) (2 5) (3 6))
; (matriz-por-vector '((1 2) (3 4)) '(1 1)) ; ⇒ (3 7)
; (columna 1 '#(#(1 2) #(3 4))) ; ⇒ (2 4)

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l)) (primeros-de-cada-una (cdr l)))))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (if (null? v)
      0
      (+ (* (car v) (car w)) (producto-interno (cdr v) (cdr w)))))

; firma: matriz matriz -> booleano
(define (matrices-iguales? a b)
  ...)

; firma: matriz matriz -> matriz
(define (suma-de-matrices a b)
  ...)

; firma: numero matriz -> matriz
(define (por-escalar k m)
  ...)

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de (lista-de a))
(define (restos-de-cada-una l)
  ...)

; firma: matriz -> matriz
(define (traspuesta m)
  ...)

; firma: matriz (lista-de numero) -> (lista-de numero)
(define (matriz-por-vector m v)
  ...)

; firma: matriz matriz -> matriz
(define (matriz-por-matriz a b)
  ...)

; firma: vector vector -> vector
(define (vectores-concatenados v w)
  ...)

; firma: numero (vector-de vector) -> (lista-de numero)
(define (columna j m)
  ...)
;;; solucion
; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l)) (primeros-de-cada-una (cdr l)))))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (if (null? v)
      0
      (+ (* (car v) (car w)) (producto-interno (cdr v) (cdr w)))))

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (filas-iguales? f g)
  (cond ((null? f) (null? g))
        ((null? g) #f)
        (else (and (= (car f) (car g)) (filas-iguales? (cdr f) (cdr g))))))

; firma: matriz matriz -> booleano
(define (matrices-iguales? a b)
  (cond ((null? a) (null? b))
        ((null? b) #f)
        (else (and (filas-iguales? (car a) (car b))
                   (matrices-iguales? (cdr a) (cdr b))))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (suma-de-filas f g)
  (if (null? f)
      '()
      (cons (+ (car f) (car g)) (suma-de-filas (cdr f) (cdr g)))))

; firma: matriz matriz -> matriz
(define (suma-de-matrices a b)
  (if (null? a)
      '()
      (cons (suma-de-filas (car a) (car b))
            (suma-de-matrices (cdr a) (cdr b)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (fila-por-escalar k f)
  (if (null? f)
      '()
      (cons (* k (car f)) (fila-por-escalar k (cdr f)))))

; firma: numero matriz -> matriz
(define (por-escalar k m)
  (if (null? m)
      '()
      (cons (fila-por-escalar k (car m)) (por-escalar k (cdr m)))))

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de (lista-de a))
(define (restos-de-cada-una l)
  (if (null? l)
      '()
      (cons (cdr (car l)) (restos-de-cada-una (cdr l)))))

; La primera columna es la primera fila de la traspuesta; el resto se
; traspone sin esa columna. Se termina cuando las filas quedan vacías.
; firma: matriz -> matriz
(define (traspuesta m)
  (if (or (null? m) (null? (car m)))
      '()
      (cons (primeros-de-cada-una m)
            (traspuesta (restos-de-cada-una m)))))

; firma: matriz (lista-de numero) -> (lista-de numero)
(define (matriz-por-vector m v)
  (if (null? m)
      '()
      (cons (producto-interno (car m) v)
            (matriz-por-vector (cdr m) v))))

; Cada fila de a por b es el vector de los productos internos de la fila
; con cada columna de b: matriz-por-vector con la traspuesta.
; firma: matriz matriz -> matriz
(define (matriz-por-matriz a b)
  (let ((columnas (traspuesta b)))
    (if (null? a)
        '()
        (cons (matriz-por-vector columnas (car a))
              (matriz-por-matriz (cdr a) b)))))

; firma: vector vector -> vector
(define (vectores-concatenados v w)
  (list->vector (append (vector->list v) (vector->list w))))

; firma: numero (lista-de vector) -> (lista-de numero)
(define (elementos-en j filas)
  (if (null? filas)
      '()
      (cons (vector-ref (car filas) j) (elementos-en j (cdr filas)))))

; firma: numero (vector-de vector) -> (lista-de numero)
(define (columna j m)
  (elementos-en j (vector->list m)))
;;; pruebas
(probar "iguales" (matrices-iguales? '((1 2) (3 4)) '((1 2) (3 4))) #t)
(probar "iguales con inexactos" (matrices-iguales? '((1 2)) '((1.0 2))) #t)
(probar "distintas" (matrices-iguales? '((1 2) (3 4)) '((1 2) (3 5))) #f)
(probar "otra forma" (matrices-iguales? '((1 2)) '((1 2) (3 4))) #f)
(probar "suma" (suma-de-matrices '((1 2) (3 4)) '((10 20) (30 40))) '((11 22) (33 44)))
(probar "escalar" (por-escalar 3 '((1 0) (-1 2))) '((3 0) (-3 6)))
(probar "restos" (restos-de-cada-una '((1 2 3) (4 5 6))) '((2 3) (5 6)))
(probar "traspuesta" (traspuesta '((1 2 3) (4 5 6))) '((1 4) (2 5) (3 6)))
(probar "traspuesta de una fila" (traspuesta '((1 2))) '((1) (2)))
(probar "dos veces traspuesta" (traspuesta (traspuesta '((1 2) (3 4) (5 6)))) '((1 2) (3 4) (5 6)))
(probar "matriz por vector" (matriz-por-vector '((1 2) (3 4)) '(1 1)) '(3 7))
(probar "matriz por matriz" (matriz-por-matriz '((1 2) (3 4)) '((5 6) (7 8))) '((19 22) (43 50)))
(probar "por la identidad" (matriz-por-matriz '((1 2 3)) '((1 0 0) (0 1 0) (0 0 1))) '((1 2 3)))
(probar "no cuadradas" (matriz-por-matriz '((1 2)) '((1) (1))) '((3)))
(probar "vectores" (vectores-concatenados '#(1 2) '#(3)) '#(1 2 3))
(probar "vectores vacíos" (vectores-concatenados '#() '#()) '#())
(probar "columna" (columna 1 '#(#(1 2) #(3 4))) '(2 4))
(probar "primera columna" (columna 0 '#(#(7 8 9))) '(7))
