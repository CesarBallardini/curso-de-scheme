; fuentes: L99-P97
;;; propuesto
; Un sudoku es una grilla de 9 por 9 dividida en nueve bloques de 3 por
; 3. Se completa con números del 1 al 9 de manera que ninguno se repita
; en una fila, en una columna ni en un bloque. El tablero es la lista de
; sus 81 números, fila por fila, con 0 en las casillas vacías; la
; posición de una casilla en la lista, de 0 a 80, da su fila (quotient
; posicion 9) y su columna (remainder posicion 9), las dos desde 0.
;
; A. candidatos: los números del 1 al 9 que se pueden poner en una
;    casilla vacía: los que no están en su fila, en su columna ni en su
;    bloque, de menor a mayor. Escribirla con filtrar.
;    (candidatos sudoku-con-dos-soluciones 6) ; ⇒ (3 5)
;
; B. primera-vacia: la posición de la primera casilla vacía del
;    tablero, o #f si no hay ninguna.
;    (primera-vacia sudoku-facil) ; ⇒ 2
;
; C. soluciones-del-sudoku: la lista de éxitos, con todos los tableros
;    completos que se obtienen llenando las casillas vacías. Se busca así:
;    si no hay ninguna vacía, el tablero es la única solución; si no, se
;    prueba cada candidato en la primera vacía y se siguen buscando las
;    soluciones del tablero que queda.
;    (length (soluciones-del-sudoku sudoku-con-dos-soluciones)) ; ⇒ 2
;
; Los tableros de abajo tienen seis casillas vacías cada uno, para que
; la búsqueda termine enseguida en el navegador.

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 3-2-12: la lista l con x en la posición n.
; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))

; Los tableros de las pruebas, una fila por renglón.
(define sudoku-resuelto
  '(9 7 8 1 2 6 3 5 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 8 7 1 2 9 5
    8 9 5 6 4 2 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 5 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 6 4 5 3 7))

; El resuelto con seis casillas vacías.
(define sudoku-facil
  '(9 7 0 1 2 6 3 5 4
    4 2 6 0 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 0 7 1 2 9 5
    8 9 5 6 0 2 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 0 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 0 4 5 3 7))

; Otras seis vacías: tiene dos soluciones.
(define sudoku-con-dos-soluciones
  '(9 7 8 1 2 6 0 0 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 0 7 6 2 9
    6 3 4 8 7 1 2 9 5
    8 9 5 6 4 2 7 1 3
    7 1 2 9 3 0 4 6 8
    2 4 7 3 5 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 6 4 0 0 7))

; Seis vacías y una pista cambiada: ningún número se repite, pero no
; tiene solución.
(define sudoku-sin-solucion
  '(9 7 8 1 2 6 3 5 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 8 7 1 2 0 5
    8 9 5 6 4 0 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 5 0 1 8 6
    0 6 0 7 1 8 9 4 2
    1 8 3 2 6 4 5 0 7))

; firma: (lista-de natural) natural -> (lista-de natural-positivo)
(define (candidatos tablero i)
  ...)

; firma: (lista-de natural) -> (o-falso natural)
(define (primera-vacia tablero)
  ...)

; firma: (lista-de natural) -> (lista-de (lista-de natural))
(define (soluciones-del-sudoku tablero)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))

; Los tableros de las pruebas, una fila por renglón.
(define sudoku-resuelto
  '(9 7 8 1 2 6 3 5 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 8 7 1 2 9 5
    8 9 5 6 4 2 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 5 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 6 4 5 3 7))

; El resuelto con seis casillas vacías.
(define sudoku-facil
  '(9 7 0 1 2 6 3 5 4
    4 2 6 0 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 0 7 1 2 9 5
    8 9 5 6 0 2 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 0 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 0 4 5 3 7))

; Otras seis vacías: tiene dos soluciones.
(define sudoku-con-dos-soluciones
  '(9 7 8 1 2 6 0 0 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 0 7 6 2 9
    6 3 4 8 7 1 2 9 5
    8 9 5 6 4 2 7 1 3
    7 1 2 9 3 0 4 6 8
    2 4 7 3 5 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 6 4 0 0 7))

; Seis vacías y una pista cambiada: ningún número se repite, pero no
; tiene solución.
(define sudoku-sin-solucion
  '(9 7 8 1 2 6 3 5 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 8 7 1 2 0 5
    8 9 5 6 4 0 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 5 0 1 8 6
    0 6 0 7 1 8 9 4 2
    1 8 3 2 6 4 5 0 7))

; Dos posiciones están en la misma zona si comparten la fila, la columna
; o el bloque. El bloque de una fila f es (quotient f 3), y lo mismo con
; las columnas.
; firma: natural natural -> booleano
(define (misma-zona? i j)
  (let ((fi (quotient i 9)) (ci (remainder i 9))
        (fj (quotient j 9)) (cj (remainder j 9)))
    (or (= fi fj)
        (= ci cj)
        (and (= (quotient fi 3) (quotient fj 3))
             (= (quotient ci 3) (quotient cj 3))))))

; Los números de la zona de i (el 0 de la propia casilla no molesta), y
; de 1 a 9 se quedan los que no están entre ellos.
; firma: (lista-de natural) natural -> (lista-de natural-positivo)
(define (candidatos tablero i)
  (let ((usados (map (lambda (j) (list-ref tablero j))
                     (filtrar (lambda (j) (misma-zona? i j)) (intervalo 0 80)))))
    (filtrar (lambda (d) (not (member d usados))) (intervalo 1 9))))

; firma: (lista-de natural) -> (o-falso natural)
(define (primera-vacia tablero)
  (let buscar ((resto tablero) (i 0))
    (cond ((null? resto) #f)
          ((= (car resto) 0) i)
          (else (buscar (cdr resto) (+ i 1))))))

; firma: (lista-de natural) -> (lista-de (lista-de natural))
(define (soluciones-del-sudoku tablero)
  (let ((i (primera-vacia tablero)))
    (if (not i)
        (list tablero)
        (mapeo-aplanado (lambda (d)
                          (soluciones-del-sudoku (reemplazado-en tablero i d)))
                        (candidatos tablero i)))))
;;; alternativa por-fila-columna-y-bloque
; Los candidatos, con la fila, la columna y el bloque armados por
; separado: cada uno es la lista de sus nueve números, tomados con
; list-ref en las posiciones que les corresponden. primera-vacia, con
; recursión común.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))

; Los tableros de las pruebas, una fila por renglón.
(define sudoku-resuelto
  '(9 7 8 1 2 6 3 5 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 8 7 1 2 9 5
    8 9 5 6 4 2 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 5 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 6 4 5 3 7))

; El resuelto con seis casillas vacías.
(define sudoku-facil
  '(9 7 0 1 2 6 3 5 4
    4 2 6 0 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 0 7 1 2 9 5
    8 9 5 6 0 2 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 0 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 0 4 5 3 7))

; Otras seis vacías: tiene dos soluciones.
(define sudoku-con-dos-soluciones
  '(9 7 8 1 2 6 0 0 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 0 7 6 2 9
    6 3 4 8 7 1 2 9 5
    8 9 5 6 4 2 7 1 3
    7 1 2 9 3 0 4 6 8
    2 4 7 3 5 9 1 8 6
    5 6 3 7 1 8 9 4 2
    1 8 9 2 6 4 0 0 7))

; Seis vacías y una pista cambiada: ningún número se repite, pero no
; tiene solución.
(define sudoku-sin-solucion
  '(9 7 8 1 2 6 3 5 4
    4 2 6 5 9 3 8 7 1
    3 5 1 4 8 7 6 2 9
    6 3 4 8 7 1 2 0 5
    8 9 5 6 4 0 7 1 3
    7 1 2 9 3 5 4 6 8
    2 4 7 3 5 0 1 8 6
    0 6 0 7 1 8 9 4 2
    1 8 3 2 6 4 5 0 7))

; firma: (lista-de natural) natural -> (lista-de natural)
(define (fila-del-tablero tablero f)
  (map (lambda (c) (list-ref tablero (+ (* 9 f) c))) (intervalo 0 8)))

; firma: (lista-de natural) natural -> (lista-de natural)
(define (columna-del-tablero tablero c)
  (map (lambda (f) (list-ref tablero (+ (* 9 f) c))) (intervalo 0 8)))

; El bloque que empieza en la fila f0 y la columna c0: k recorre sus
; nueve casillas, de a tres por fila.
; firma: (lista-de natural) natural natural -> (lista-de natural)
(define (bloque-del-tablero tablero f0 c0)
  (map (lambda (k) (list-ref tablero (+ (* 9 (+ f0 (quotient k 3)))
                                        (+ c0 (remainder k 3)))))
       (intervalo 0 8)))

; firma: (lista-de natural) natural -> (lista-de natural-positivo)
(define (candidatos tablero i)
  (let ((f (quotient i 9)) (c (remainder i 9)))
    (let ((usados (append (fila-del-tablero tablero f)
                          (columna-del-tablero tablero c)
                          (bloque-del-tablero tablero
                                              (* 3 (quotient f 3))
                                              (* 3 (quotient c 3))))))
      (filtrar (lambda (d) (not (member d usados))) (intervalo 1 9)))))

; firma: (lista-de natural) -> (o-falso natural)
(define (primera-vacia tablero)
  (cond ((null? tablero) #f)
        ((= (car tablero) 0) 0)
        (else (let ((resto (primera-vacia (cdr tablero))))
                (if resto (+ resto 1) #f)))))

; firma: (lista-de natural) -> (lista-de (lista-de natural))
(define (soluciones-del-sudoku tablero)
  (let ((i (primera-vacia tablero)))
    (if (not i)
        (list tablero)
        (mapeo-aplanado (lambda (d)
                          (soluciones-del-sudoku (reemplazado-en tablero i d)))
                        (candidatos tablero i)))))
;;; pruebas
(probar "A: dos candidatos" (candidatos sudoku-con-dos-soluciones 6) '(3 5))
(probar "A: en la misma fila, los mismos dos" (candidatos sudoku-con-dos-soluciones 79) '(3 5))
(probar "A: uno solo" (candidatos sudoku-con-dos-soluciones 22) '(8))
(probar "A: en el centro" (candidatos sudoku-facil 40) '(4))
(probar "A: la fila deja 3 y 5, y la columna ya tiene el 3" (candidatos sudoku-sin-solucion 63) '(5))
(probar "A: ninguno" (candidatos sudoku-sin-solucion 65) '())
(probar "B: la primera vacía" (primera-vacia sudoku-facil) 2)
(probar "B: en la fila 3" (primera-vacia sudoku-sin-solucion) 34)
(probar "B: un tablero completo no tiene" (primera-vacia sudoku-resuelto) #f)
(probar "B: una lista corta" (primera-vacia '(4 0 0)) 1)
(probar "C: un tablero completo es su única solución"
        (soluciones-del-sudoku sudoku-resuelto)
        (list sudoku-resuelto))
(probar "C: el fácil tiene una"
        (soluciones-del-sudoku sudoku-facil)
        (list sudoku-resuelto))
(probar "C: dos soluciones, en cualquier orden"
        (let ((s (soluciones-del-sudoku sudoku-con-dos-soluciones)))
          (let ((esquinas (map (lambda (t) (map (lambda (i) (list-ref t i)) '(6 7 78 79))) s)))
            (list (length s)
                  (if (member sudoku-resuelto s) #t #f)
                  (if (member '(3 5 5 3) esquinas) #t #f)
                  (if (member '(5 3 3 5) esquinas) #t #f))))
        '(2 #t #t #t))
(probar "C: sin solución" (soluciones-del-sudoku sudoku-sin-solucion) '())
