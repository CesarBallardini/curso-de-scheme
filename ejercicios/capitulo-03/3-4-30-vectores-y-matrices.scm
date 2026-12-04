; fuentes: UCO-P4-E4, UCO13-P4-E1..E7, TSPL-12.1.2, UCO-T5-EJ
;;; propuesto
; Un vector de números se lee con vector-ref, vector-length y vector->list;
; ninguna función cambia un vector. Una matriz es un vector de filas, y
; cada fila es un vector de números del mismo largo.
; producto-escalar: la suma de los productos de los elementos de u y v que
; están en la misma posición. Los dos vectores tienen el mismo largo.
; maximo-de-matriz: el mayor elemento de una matriz con al menos un elemento.
; maximo-de-los-minimos: el mayor de los mínimos de cada columna.
; matriz?: si un dato es un vector no vacío de vectores, todos del mismo
; largo, todos con al menos un elemento, y todos sus elementos números.
; maximo y minimo, de la sección, ya están escritas.
; (producto-escalar (vector 1 2 3) (vector 4 5 6)) ; ⇒ 32
; (maximo-de-los-minimos tablero) ; ⇒ 4

(define tablero
  (vector (vector 3 8 1)
          (vector 9 4 7)
          (vector 5 6 2)))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: (vector-de numero) (vector-de numero) -> numero
(define (producto-escalar u v)
  ...)

; firma: matriz -> numero
(define (maximo-de-matriz m)
  ...)

; firma: matriz -> numero
(define (maximo-de-los-minimos m)
  ...)

; firma: a -> booleano
(define (matriz? m)
  ...)
;;; solucion
(define tablero
  (vector (vector 3 8 1)
          (vector 9 4 7)
          (vector 5 6 2)))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; producto-de-listas: la combinación lineal del ejercicio 3-4-15.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-de-listas a b)
  (if (null? a)
      0
      (+ (* (car a) (car b)) (producto-de-listas (cdr a) (cdr b)))))

; firma: (vector-de numero) (vector-de numero) -> numero
(define (producto-escalar u v)
  (producto-de-listas (vector->list u) (vector->list v)))

; maximos-de-filas: el máximo de cada fila de una lista de filas.
; firma: (lista-de (vector-de numero)) -> (lista-de numero)
(define (maximos-de-filas filas)
  (if (null? filas)
      '()
      (cons (maximo (vector->list (car filas)))
            (maximos-de-filas (cdr filas)))))

; firma: matriz -> numero
(define (maximo-de-matriz m)
  (maximo (maximos-de-filas (vector->list m))))

; columna: los elementos de la columna j, uno por fila.
; firma: (lista-de (vector-de numero)) numero -> (lista-de numero)
(define (columna filas j)
  (if (null? filas)
      '()
      (cons (vector-ref (car filas) j) (columna (cdr filas) j))))

; minimos-desde: el mínimo de cada columna, de la j a la última.
; firma: (lista-de (vector-de numero)) numero -> (lista-de numero)
(define (minimos-desde filas j)
  (if (= j (vector-length (car filas)))
      '()
      (cons (minimo (columna filas j)) (minimos-desde filas (+ j 1)))))

; firma: matriz -> numero
(define (maximo-de-los-minimos m)
  (maximo (minimos-desde (vector->list m) 0)))

; todos-numeros?: si todos los elementos de la lista son números.
; firma: (lista-de a) -> booleano
(define (todos-numeros? l)
  (or (null? l)
      (and (number? (car l)) (todos-numeros? (cdr l)))))

; filas-validas?: si cada elemento de la lista es un vector de largo n
; con números.
; firma: (lista-de a) numero -> booleano
(define (filas-validas? filas n)
  (or (null? filas)
      (and (vector? (car filas))
           (= (vector-length (car filas)) n)
           (todos-numeros? (vector->list (car filas)))
           (filas-validas? (cdr filas) n))))

; firma: a -> booleano
(define (matriz? m)
  (and (vector? m)
       (> (vector-length m) 0)
       (vector? (vector-ref m 0))
       (> (vector-length (vector-ref m 0)) 0)
       (filas-validas? (vector->list m) (vector-length (vector-ref m 0)))))
;;; pruebas
(probar "producto escalar" (producto-escalar (vector 1 2 3) (vector 4 5 6)) 32)
(probar "perpendiculares" (producto-escalar (vector 1 0) (vector 0 7)) 0)
(probar "vectores vacíos" (producto-escalar (vector) (vector)) 0)
(probar "máximo del tablero" (maximo-de-matriz tablero) 9)
(probar "máximo de una matriz de uno" (maximo-de-matriz (vector (vector -5))) -5)
(probar "máximo de los mínimos" (maximo-de-los-minimos tablero) 4)
(probar "máximo de los mínimos de una fila"
        (maximo-de-los-minimos (vector (vector 3 8 1)))
        8)
(probar "máximo de los mínimos de una columna"
        (maximo-de-los-minimos (vector (vector 3) (vector 8) (vector 1)))
        1)
(probar "el tablero es una matriz" (matriz? tablero) #t)
(probar "filas de distinto largo" (matriz? (vector (vector 1 2) (vector 3))) #f)
(probar "un elemento que no es número" (matriz? (vector (vector 1 'a))) #f)
(probar "una fila que no es vector" (matriz? (vector (vector 1 2) '(3 4))) #f)
(probar "una lista no es matriz" (matriz? '((1 2) (3 4))) #f)
(probar "sin filas" (matriz? (vector)) #f)
