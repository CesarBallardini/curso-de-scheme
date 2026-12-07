; fuentes: FRBA08-G3-1.25, HtDP2e-ej-176, UCO13-P4-E1..E7
;;; propuesto
; Una matriz es una lista de filas, y cada fila es una lista de números,
; todas del mismo largo. Las filas y las columnas se numeran desde 1:
; el elemento (i, j) está en la fila i y en la columna j.
;
; Parte A. cantidad-de-filas, cantidad-de-columnas, dimension (el par
; (filas . columnas)), cuadrada?, fila (la fila i), columna (la columna
; j, como lista) y elemento (el elemento (i, j)).
; (dimension '((1 2 3) (7 3 4))) ; ⇒ (2 . 3)
; (elemento '((1 2 3) (7 3 4)) 2 1) ; ⇒ 7
; (columna '((1 2 9) (7 3 4)) 3) ; ⇒ (9 4)
;
; Parte B. diagonal (los elementos (i, i), hasta donde alcancen las filas
; o las columnas); triangulo-superior y triangulo-inferior (los
; elementos de arriba y de abajo de la diagonal, en cualquier orden);
; identidad? (cuadrada, con unos en la diagonal y ceros en el resto);
; traspuesta (las columnas como filas).
; (diagonal '((1 2 3) (4 5 6) (7 8 9))) ; ⇒ (1 5 9)
; (triangulo-superior '((1 2 3) (4 5 6) (7 8 9))) ; ⇒ (2 3 6), en algún orden
;
; Parte C. Un vector puede tener vectores adentro, a cualquier
; profundidad. lista-del-vector: el mismo dato con cada vector cambiado
; por una lista; vector-de-la-lista: con cada lista cambiada por un
; vector, también la lista vacía.
; (lista-del-vector '#(1 #(2 #(3)) 4)) ; ⇒ (1 (2 (3)) 4)
; (vector-de-la-lista '((1 2) (3))) ; ⇒ #(#(1 2) #(3))

; primeros-de-cada-una y restos-de-cada-una, del ejercicio 3-5-24.
; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l)) (primeros-de-cada-una (cdr l)))))

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de (lista-de a))
(define (restos-de-cada-una l)
  (if (null? l)
      '()
      (cons (cdr (car l)) (restos-de-cada-una (cdr l)))))

; firma: matriz -> natural
(define (cantidad-de-filas m)
  ...)

; firma: matriz -> natural
(define (cantidad-de-columnas m)
  ...)

; firma: matriz -> (par-de natural natural)
(define (dimension m)
  ...)

; firma: matriz -> booleano
(define (cuadrada? m)
  ...)

; firma: matriz natural -> (lista-de numero)
(define (fila m i)
  ...)

; firma: matriz natural -> (lista-de numero)
(define (columna m j)
  ...)

; firma: matriz natural natural -> numero
(define (elemento m i j)
  ...)

; firma: matriz -> (lista-de numero)
(define (diagonal m)
  ...)

; firma: matriz -> (lista-de numero)
(define (triangulo-superior m)
  ...)

; firma: matriz -> (lista-de numero)
(define (triangulo-inferior m)
  ...)

; firma: matriz -> booleano
(define (identidad? m)
  ...)

; firma: matriz -> matriz
(define (traspuesta m)
  ...)

; firma: vector -> (lista-de s-expresion)
(define (lista-del-vector v)
  ...)

; firma: (lista-de s-expresion) -> vector
(define (vector-de-la-lista l)
  ...)
;;; solucion
; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l)) (primeros-de-cada-una (cdr l)))))

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de (lista-de a))
(define (restos-de-cada-una l)
  (if (null? l)
      '()
      (cons (cdr (car l)) (restos-de-cada-una (cdr l)))))

; firma: matriz -> natural
(define (cantidad-de-filas m)
  (length m))

; Una matriz sin filas tampoco tiene columnas.
; firma: matriz -> natural
(define (cantidad-de-columnas m)
  (if (null? m)
      0
      (length (car m))))

; firma: matriz -> (par-de natural natural)
(define (dimension m)
  (cons (cantidad-de-filas m) (cantidad-de-columnas m)))

; firma: matriz -> booleano
(define (cuadrada? m)
  (= (cantidad-de-filas m) (cantidad-de-columnas m)))

; list-ref cuenta desde 0, y las filas, desde 1.
; firma: matriz natural -> (lista-de numero)
(define (fila m i)
  (list-ref m (- i 1)))

; El elemento j de cada fila.
; firma: matriz natural -> (lista-de numero)
(define (columna m j)
  (if (null? m)
      '()
      (cons (list-ref (car m) (- j 1))
            (columna (cdr m) j))))

; firma: matriz natural natural -> numero
(define (elemento m i j)
  (list-ref (fila m i) (- j 1)))

; Sin la primera fila y sin la primera columna queda una matriz más
; chica, cuya diagonal sigue a la del primer elemento.
; firma: matriz -> (lista-de numero)
(define (diagonal m)
  (if (or (null? m) (null? (car m)))
      '()
      (cons (car (car m))
            (diagonal (restos-de-cada-una (cdr m))))))

; Arriba de la diagonal: el resto de la primera fila, y lo que está
; arriba de la diagonal en la matriz más chica.
; firma: matriz -> (lista-de numero)
(define (triangulo-superior m)
  (if (or (null? m) (null? (car m)))
      '()
      (append (cdr (car m))
              (triangulo-superior (restos-de-cada-una (cdr m))))))

; Lo que está abajo de la diagonal de m está arriba de la diagonal de su
; traspuesta.
; firma: matriz -> (lista-de numero)
(define (triangulo-inferior m)
  (triangulo-superior (traspuesta m)))

; firma: numero (lista-de numero) -> booleano
(define (todos-iguales-a? x l)
  (cond ((null? l) #t)
        ((= (car l) x) (todos-iguales-a? x (cdr l)))
        (else #f)))

; firma: matriz -> booleano
(define (identidad? m)
  (and (cuadrada? m)
       (todos-iguales-a? 1 (diagonal m))
       (todos-iguales-a? 0 (triangulo-superior m))
       (todos-iguales-a? 0 (triangulo-inferior m))))

; La de 3-5-24: la primera columna es la primera fila de la traspuesta.
; firma: matriz -> matriz
(define (traspuesta m)
  (if (or (null? m) (null? (car m)))
      '()
      (cons (primeros-de-cada-una m)
            (traspuesta (restos-de-cada-una m)))))

; Los elementos de un vector, con cada vector de adentro hecho lista. Es
; la plantilla de tres preguntas, con vector? en lugar de atomo?.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (elementos-como-listas l)
  (cond ((null? l) '())
        ((vector? (car l))
         (cons (lista-del-vector (car l))
               (elementos-como-listas (cdr l))))
        (else (cons (car l) (elementos-como-listas (cdr l))))))

; firma: vector -> (lista-de s-expresion)
(define (lista-del-vector v)
  (elementos-como-listas (vector->list v)))

; La vuelta: la pregunta es list?, así que una () de adentro también se
; vuelve un vector, #().
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (elementos-como-vectores l)
  (cond ((null? l) '())
        ((list? (car l))
         (cons (vector-de-la-lista (car l))
               (elementos-como-vectores (cdr l))))
        (else (cons (car l) (elementos-como-vectores (cdr l))))))

; firma: (lista-de s-expresion) -> vector
(define (vector-de-la-lista l)
  (list->vector (elementos-como-vectores l)))
;;; alternativa por-indices
; firma: matriz -> natural
(define (cantidad-de-filas m)
  (length m))

; firma: matriz -> natural
(define (cantidad-de-columnas m)
  (if (null? m)
      0
      (length (car m))))

; firma: matriz -> (par-de natural natural)
(define (dimension m)
  (cons (cantidad-de-filas m) (cantidad-de-columnas m)))

; firma: matriz -> booleano
(define (cuadrada? m)
  (= (cantidad-de-filas m) (cantidad-de-columnas m)))

; firma: matriz natural -> (lista-de numero)
(define (fila m i)
  (list-ref m (- i 1)))

; firma: matriz natural -> (lista-de numero)
(define (columna m j)
  (if (null? m)
      '()
      (cons (list-ref (car m) (- j 1))
            (columna (cdr m) j))))

; firma: matriz natural natural -> numero
(define (elemento m i j)
  (list-ref (fila m i) (- j 1)))

; firma: natural natural -> natural
(define (menor a b)
  (if (< a b) a b))

; Los elementos (k, k) desde k hasta n.
; firma: matriz natural natural -> (lista-de numero)
(define (diagonal-desde m k n)
  (if (> k n)
      '()
      (cons (elemento m k k) (diagonal-desde m (+ k 1) n))))

; firma: matriz -> (lista-de numero)
(define (diagonal m)
  (diagonal-desde m 1 (menor (cantidad-de-filas m) (cantidad-de-columnas m))))

; Los primeros k elementos de l.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros k l)
  (if (or (= k 0) (null? l))
      '()
      (cons (car l) (primeros (- k 1) (cdr l)))))

; La fila i tiene arriba de la diagonal lo que sigue a sus i primeros
; elementos (list-tail, de R5RS), y abajo, sus i - 1 primeros. Las
; filas se recorren con su número.
; firma: (lista-de (lista-de numero)) natural -> (lista-de numero)
(define (arriba-desde filas i)
  (if (null? filas)
      '()
      (append (if (< i (length (car filas)))
                  (list-tail (car filas) i)
                  '())
              (arriba-desde (cdr filas) (+ i 1)))))

; firma: (lista-de (lista-de numero)) natural -> (lista-de numero)
(define (abajo-desde filas i)
  (if (null? filas)
      '()
      (append (primeros (- i 1) (car filas))
              (abajo-desde (cdr filas) (+ i 1)))))

; firma: matriz -> (lista-de numero)
(define (triangulo-superior m)
  (arriba-desde m 1))

; firma: matriz -> (lista-de numero)
(define (triangulo-inferior m)
  (abajo-desde m 1))

; firma: numero (lista-de numero) -> booleano
(define (todos-iguales-a? x l)
  (cond ((null? l) #t)
        ((= (car l) x) (todos-iguales-a? x (cdr l)))
        (else #f)))

; firma: matriz -> booleano
(define (identidad? m)
  (and (cuadrada? m)
       (todos-iguales-a? 1 (diagonal m))
       (todos-iguales-a? 0 (triangulo-superior m))
       (todos-iguales-a? 0 (triangulo-inferior m))))

; Las columnas desde la j hasta la n, cada una como fila.
; firma: matriz natural natural -> matriz
(define (columnas-desde m j n)
  (if (> j n)
      '()
      (cons (columna m j) (columnas-desde m (+ j 1) n))))

; firma: matriz -> matriz
(define (traspuesta m)
  (columnas-desde m 1 (cantidad-de-columnas m)))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (elementos-como-listas l)
  (cond ((null? l) '())
        ((vector? (car l))
         (cons (lista-del-vector (car l))
               (elementos-como-listas (cdr l))))
        (else (cons (car l) (elementos-como-listas (cdr l))))))

; firma: vector -> (lista-de s-expresion)
(define (lista-del-vector v)
  (elementos-como-listas (vector->list v)))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (elementos-como-vectores l)
  (cond ((null? l) '())
        ((list? (car l))
         (cons (vector-de-la-lista (car l))
               (elementos-como-vectores (cdr l))))
        (else (cons (car l) (elementos-como-vectores (cdr l))))))

; firma: (lista-de s-expresion) -> vector
(define (vector-de-la-lista l)
  (list->vector (elementos-como-vectores l)))
;;; pruebas
(define m23 '((1 2 3) (7 3 4)))
(define m33 '((1 2 3) (4 5 6) (7 8 9)))
(define m44 '((1 2 3 4) (5 6 7 8) (9 10 11 12) (13 14 15 16)))
(define i3 '((1 0 0) (0 1 0) (0 0 1)))
(probar "filas" (cantidad-de-filas m23) 2)
(probar "columnas" (cantidad-de-columnas m23) 3)
(probar "filas y columnas sin filas" (dimension '()) '(0 . 0))
(probar "dimensión" (dimension m23) '(2 . 3))
(probar "dimensión de una columna" (dimension '((5) (6))) '(2 . 1))
(probar "no cuadrada" (cuadrada? m23) #f)
(probar "cuadrada" (cuadrada? m33) #t)
(probar "uno por uno" (cuadrada? '((8))) #t)
(probar "la fila 2" (fila m23 2) '(7 3 4))
(probar "la fila 1" (fila m33 1) '(1 2 3))
(probar "la columna 3" (columna '((1 2 9) (7 3 4)) 3) '(9 4))
(probar "la columna 1" (columna m33 1) '(1 4 7))
(probar "el elemento (2, 1)" (elemento m23 2 1) 7)
(probar "el elemento (1, 3)" (elemento m23 1 3) 3)
(probar "el elemento (3, 2)" (elemento m33 3 2) 8)
(probar-error "no hay fila 3" (elemento m23 3 1))
(probar "diagonal" (diagonal m33) '(1 5 9))
(probar "diagonal de 4 por 4" (diagonal m44) '(1 6 11 16))
(probar "diagonal de una no cuadrada" (diagonal m23) '(1 3))
(probar "diagonal de una fila" (diagonal '((4 5 6))) '(4))
(probar "superior" (sort (triangulo-superior m33) <) '(2 3 6))
(probar "inferior" (sort (triangulo-inferior m33) <) '(4 7 8))
(probar "superior de 4 por 4" (sort (triangulo-superior m44) <) '(2 3 4 7 8 12))
(probar "inferior de 4 por 4" (sort (triangulo-inferior m44) <) '(5 9 10 13 14 15))
(probar "superior de una no cuadrada" (sort (triangulo-superior m23) <) '(2 3 4))
(probar "inferior de una no cuadrada" (triangulo-inferior m23) '(7))
(probar "superior de uno por uno" (triangulo-superior '((8))) '())
(probar "la identidad" (identidad? i3) #t)
(probar "la identidad de uno" (identidad? '((1))) #t)
(probar "no es la identidad" (identidad? m33) #f)
(probar "un uno abajo" (identidad? '((1 0) (1 1))) #f)
(probar "un dos en la diagonal" (identidad? '((1 0) (0 2))) #f)
(probar "no cuadrada" (identidad? '((1 0 0) (0 1 0))) #f)
(probar "traspuesta" (traspuesta m23) '((1 7) (2 3) (3 4)))
(probar "traspuesta de una cuadrada" (traspuesta m33) '((1 4 7) (2 5 8) (3 6 9)))
(probar "traspuesta de una fila" (traspuesta '((1 2 3))) '((1) (2) (3)))
(probar "dos veces traspuesta" (traspuesta (traspuesta m44)) m44)
(probar "vector plano" (lista-del-vector '#(1 2 3)) '(1 2 3))
(probar "vector de vectores" (lista-del-vector '#(#(1 2 3) #(4 5))) '((1 2 3) (4 5)))
(probar "a cualquier profundidad"
        (lista-del-vector '#(1 #(2 #(3)) 4))
        '(1 (2 (3)) 4))
(probar "un vector vacío adentro" (lista-del-vector '#(a #())) '(a ()))
(probar "con símbolos y cadenas"
        (lista-del-vector '#(mate #("con" leche)))
        '(mate ("con" leche)))
(probar "lista plana" (vector-de-la-lista '(1 2 3)) '#(1 2 3))
(probar "lista de listas" (vector-de-la-lista '((1 2 3) (4 5))) '#(#(1 2 3) #(4 5)))
(probar "a cualquier profundidad, de vuelta"
        (vector-de-la-lista '(1 (2 (3)) 4))
        '#(1 #(2 #(3)) 4))
(probar "una lista vacía adentro" (vector-de-la-lista '(a ())) '#(a #()))
(probar "ida y vuelta"
        (vector-de-la-lista (lista-del-vector '#(#(1 #()) 2 #(#(3)))))
        '#(#(1 #()) 2 #(#(3))))
;;; contexto
(define m '((1 2 3) (4 5 6)))
;;; predecir
; Antes de escribir: cómo se ve una matriz con car y cdr, y qué hace vector->list con un vector que tiene vectores adentro.
(car m)                                ; ⇒ (1 2 3)
; La primera fila.
(car (cdr m))                          ; ⇒ (4 5 6)
; La segunda fila.
(car (car (cdr m)))                    ; ⇒ 4
; El elemento (2, 1): la fila se elige con el cdr de afuera, y la columna, adentro.
(list-ref (list-ref m 1) 2)            ; ⇒ 6
; list-ref cuenta desde 0: esta es la fila 2, columna 3.
(vector->list '#(1 #(2 3)))            ; ⇒ (1 #(2 3))
; vector->list convierte un solo nivel: el vector de adentro queda como vector.
