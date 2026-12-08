; fuentes: 61A-H5.7, 61A-H5.8, ML-6.89, TSPL-12.1.5, CS017-F17-HW8, WFM-ej-suma-matriz
;;; propuesto
; Un vector es una lista de números, y una matriz, una lista de filas
; del mismo largo, con al menos una fila. plegar-derecha es la de la
; sección 5.6. Sin recursión, salvo en plegar-n:
; A. plegar-n: recibe f, inicial y una lista de listas del mismo largo
;    (al menos una), y devuelve la lista de los plegados por la derecha
;    de cada columna: el de los primeros de cada lista, el de los
;    segundos, y así.
; B. producto-interno (el producto escalar): la suma de los productos de
;    los elementos de v y w que están en la misma posición, con un
;    plegado del map de los productos.
; C. matriz-por-vector: el vector de los productos internos de cada fila
;    de m con v.
; D. transpuesta: las columnas de m como filas, con plegar-n.
; E. matriz-por-matriz: el producto de a por b. Cada fila del resultado
;    es una fila de a multiplicada por la transpuesta de b.
; (plegar-n + 0 '((1 2 3) (4 5 6) (7 8 9) (10 11 12))) ; ⇒ (22 26 30)
; (producto-interno '(1 2 3) '(4 5 6))                ; ⇒ 32
; (matriz-por-matriz '((1 2) (3 4)) '((5 6) (7 8)))   ; ⇒ ((19 22) (43 50))

; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a b -> b) b (lista-no-vacia-de (lista-de a)) -> (lista-de b)
(define (plegar-n f inicial ls)
  ...)

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  ...)

; firma: (lista-de (lista-de numero)) (lista-de numero) -> (lista-de numero)
(define (matriz-por-vector m v)
  ...)

; firma: (lista-no-vacia-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  ...)

; firma: (lista-de (lista-de numero)) (lista-de (lista-de numero))
;        -> (lista-de (lista-de numero))
(define (matriz-por-matriz a b)
  ...)
;;; solucion
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; La primera columna es (map car ls), y se pliega como una lista. Las
; demás son las columnas de (map cdr ls). Cuando la primera lista se
; vacía, todas lo están: no quedan columnas.
; firma: (a b -> b) b (lista-no-vacia-de (lista-de a)) -> (lista-de b)
(define (plegar-n f inicial ls)
  (if (null? (car ls))
      '()
      (cons (plegar-derecha f inicial (map car ls))
            (plegar-n f inicial (map cdr ls)))))

; map con dos listas arma los productos; el plegado los suma.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (plegar-derecha + 0 (map * v w)))

; firma: (lista-de (lista-de numero)) (lista-de numero) -> (lista-de numero)
(define (matriz-por-vector m v)
  (map (lambda (fila) (producto-interno fila v)) m))

; Plegar cada columna con cons y la vacía la rearma como lista: es la
; columna misma.
; firma: (lista-no-vacia-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (plegar-n cons '() m))

; Las columnas de b son las filas de su transpuesta. El elemento (i, j)
; es el producto interno de la fila i de a con la columna j de b: la
; fila i del resultado es la matriz de las columnas por la fila i.
; firma: (lista-de (lista-de numero)) (lista-de (lista-de numero))
;        -> (lista-de (lista-de numero))
(define (matriz-por-matriz a b)
  (let ((columnas (transpuesta b)))
    (map (lambda (fila) (matriz-por-vector columnas fila)) a)))
;;; alternativa apply-map-list
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; La transpuesta del ejercicio 5-1-15: apply le pasa las filas a map
; como argumentos separados, y map con varias listas arma las columnas.
; Plegar por columnas es plegar cada fila de la transpuesta.
; firma: (a b -> b) b (lista-no-vacia-de (lista-de a)) -> (lista-de b)
(define (plegar-n f inicial ls)
  (map (lambda (columna) (plegar-derecha f inicial columna))
       (apply map list ls)))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (plegar-derecha + 0 (map * v w)))

; firma: (lista-de (lista-de numero)) (lista-de numero) -> (lista-de numero)
(define (matriz-por-vector m v)
  (map (lambda (fila) (producto-interno fila v)) m))

; firma: (lista-no-vacia-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (apply map list m))

; firma: (lista-de (lista-de numero)) (lista-de (lista-de numero))
;        -> (lista-de (lista-de numero))
(define (matriz-por-matriz a b)
  (let ((columnas (transpuesta b)))
    (map (lambda (fila) (matriz-por-vector columnas fila)) a)))
;;; pruebas
(probar "A: la suma de cada columna"
        (plegar-n + 0 '((1 2 3) (4 5 6) (7 8 9) (10 11 12)))
        '(22 26 30))
(probar "A: list muestra el plegado por la derecha"
        (plegar-n list 'fin '((1 2) (3 4)))
        '((1 (3 fin)) (2 (4 fin))))
(probar "A: el máximo de cada columna" (plegar-n max 0 '((3 9) (7 2))) '(7 9))
(probar "A: la resta, con una sola lista" (plegar-n - 0 '((5 2))) '(5 2))
(probar "A: la resta va de derecha a izquierda" (plegar-n - 0 '((10 1) (4 1) (3 1))) '(9 1))
(probar "A: listas vacías, ninguna columna" (plegar-n + 0 '(() ())) '())
(probar "B: el ejemplo" (producto-interno '(1 2 3) '(4 5 6)) 32)
(probar "B: con racionales y negativos" (producto-interno '(1/2 3) '(4 -1)) -1)
(probar "B: vectores vacíos" (producto-interno '() '()) 0)
(probar "C: una matriz de 2 por 2" (matriz-por-vector '((1 2) (3 4)) '(1 1)) '(3 7))
(probar "C: una matriz de 2 por 3" (matriz-por-vector '((1 0 2) (0 1 -1)) '(3 4 5)) '(13 -1))
(probar "D: la transpuesta" (transpuesta '((1 2 3) (4 5 6))) '((1 4) (2 5) (3 6)))
(probar "D: una sola fila" (transpuesta '((a b c))) '((a) (b) (c)))
(probar "D: dos veces, la misma matriz"
        (transpuesta (transpuesta '((1 2) (3 4) (5 6))))
        '((1 2) (3 4) (5 6)))
(probar "E: el ejemplo" (matriz-por-matriz '((1 2) (3 4)) '((5 6) (7 8))) '((19 22) (43 50)))
(probar "E: por la identidad"
        (matriz-por-matriz '((2 -1 3)) '((1 0 0) (0 1 0) (0 0 1)))
        '((2 -1 3)))
(probar "E: una fila por una columna" (matriz-por-matriz '((1 2 3)) '((1) (1) (1))) '((6)))
(probar "E: de 1 por 2 y 2 por 3" (matriz-por-matriz '((1 2)) '((1 0 2) (0 1 3))) '((1 2 8)))
(probar "E: el orden importa"
        (matriz-por-matriz '((5 6) (7 8)) '((1 2) (3 4)))
        '((23 34) (31 46)))
;;; contexto
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(define m '((3 1 4) (1 5 9) (2 6 5)))
;;; escribir
; ? La suma de todos los números de m: un plegado de los plegados de cada fila, con map.
(plegar-derecha + 0 (map (lambda (fila) (plegar-derecha + 0 fila)) m))
; Cada fila se pliega con + y 0, y el map deja la lista de las sumas de las filas, (8 15 13). Un plegado más las suma: 36. Es la composición de la suma con el map de la suma.
; ? La cantidad de números de m, con plegar-derecha y map.
(plegar-derecha + 0 (map length m))
; Cada fila aporta su largo, y los largos se suman: 9. También sirve (* (length m) (length (car m))), porque todas las filas tienen el mismo largo.
; ? El mayor número de m, con plegar-derecha, map y max, partiendo de 0 (los números son positivos).
(plegar-derecha max 0 (map (lambda (fila) (plegar-derecha max 0 fila)) m))
; La misma forma que la suma, con max y 0 en lugar de + y 0: el mayor de cada fila es (4 9 6), y el mayor de esos, 9. El 0 sirve de valor inicial solo porque los números son positivos.
