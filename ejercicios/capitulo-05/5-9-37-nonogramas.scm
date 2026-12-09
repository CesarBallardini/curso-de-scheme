; fuentes: L99-P98
;;; propuesto
; Un nonograma es una grilla que se pinta a partir de pistas. Cada fila
; y cada columna tiene una pista: la lista de los largos de sus tramos
; de casillas pintadas, en orden, separados por al menos una casilla
; sin pintar. La grilla es una lista de cadenas, una por fila, con #\#
; en las casillas pintadas y #\. en las otras. En la fila "##.#." la
; pista es (2 1), y en "....." es ().
;
; A. filas-posibles: todas las cadenas de largo n que tienen la pista
;    dada, en cualquier orden. Escribirla con mapeo-aplanado: el primer
;    tramo empieza después de 0, 1, 2… casillas sin pintar, mientras el
;    resto todavía entre.
;    (filas-posibles '(2 1) 5) ; ⇒ ("##.#." "##..#" ".##.#")
;
; B. pista-de: la pista de una cadena.
;    (pista-de ".#..##") ; ⇒ (1 2)
;
; C. soluciones-del-nonograma: la lista de éxitos, con todas las
;    grillas que tienen las pistas de filas y de columnas dadas: generar
;    cada grilla que toma una fila posible por cada pista de fila (con
;    producto-de-listas) y quedarse con las que cumplen las pistas de
;    columna (con transpuesta).
;    (soluciones-del-nonograma '((1) (3) (1)) '((1) (3) (1)))
;    ; ⇒ ((".#." "###" ".#."))
;
; Las pruebas usan grillas de 2 por 2 a 5 por 5, con a lo sumo 270
; grillas candidatas.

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

; Del ejemplo 5-2-combinaciones.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; Del ejercicio 5-2-19: todas las listas que toman un elemento de cada
; lista de ll, en orden.
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (let ((del-resto (producto-de-listas (cdr ll))))
        (mapeo-aplanado (lambda (x) (antepuesto-a-cada-una x del-resto))
                        (car ll)))))

; Del ejercicio 5-1-15: las filas pasan a ser columnas.
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (apply map list m))

; firma: (lista-de natural-positivo) natural -> (lista-de cadena)
(define (filas-posibles pista n)
  ...)

; firma: cadena -> (lista-de natural-positivo)
(define (pista-de linea)
  ...)

; firma: (lista-de (lista-de natural-positivo)) (lista-de (lista-de natural-positivo)) -> (lista-de (lista-de cadena))
(define (soluciones-del-nonograma pistas-de-filas pistas-de-columnas)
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

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (let ((del-resto (producto-de-listas (cdr ll))))
        (mapeo-aplanado (lambda (x) (antepuesto-a-cada-una x del-resto))
                        (car ll)))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (apply map list m))

; Lo menos que ocupa una pista: sus tramos y un hueco entre cada dos.
; firma: (lista-de natural-positivo) -> natural
(define (largo-minimo pista)
  (if (null? pista)
      0
      (+ (apply + pista) (- (length pista) 1))))

; Sin tramos, la única fila es toda sin pintar. Si no, el primer tramo
; empieza después de i casillas sin pintar, con i de 0 hasta lo que deja
; lugar para el resto. Si era el último tramo, la fila se completa sin
; pintar; si no, va un hueco y cada fila posible del resto.
; firma: (lista-de natural-positivo) natural -> (lista-de cadena)
(define (filas-posibles pista n)
  (if (null? pista)
      (list (make-string n #\.))
      (mapeo-aplanado
       (lambda (i)
         (let ((comienzo (string-append (make-string i #\.)
                                        (make-string (car pista) #\#)))
               (queda (- n i (car pista))))
           (if (null? (cdr pista))
               (list (string-append comienzo (make-string queda #\.)))
               (map (lambda (resto) (string-append comienzo "." resto))
                    (filas-posibles (cdr pista) (- queda 1))))))
       (intervalo 0 (- n (largo-minimo pista))))))

; Se recorren los caracteres con el largo del tramo en curso: un #\#
; lo alarga, y un #\. lo cierra si había uno.
; firma: cadena -> (lista-de natural-positivo)
(define (pista-de linea)
  (let contar ((resto (string->list linea)) (tramo 0))
    (cond ((null? resto) (if (> tramo 0) (list tramo) '()))
          ((char=? (car resto) #\#) (contar (cdr resto) (+ tramo 1)))
          ((> tramo 0) (cons tramo (contar (cdr resto) 0)))
          (else (contar (cdr resto) 0)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (columnas-de grilla)
  (map list->string (transpuesta (map string->list grilla))))

; Generar todas las grillas con filas posibles, y probar las columnas.
; firma: (lista-de (lista-de natural-positivo)) (lista-de (lista-de natural-positivo)) -> (lista-de (lista-de cadena))
(define (soluciones-del-nonograma pistas-de-filas pistas-de-columnas)
  (let ((ancho (length pistas-de-columnas)))
    (filtrar (lambda (grilla)
               (equal? (map pista-de (columnas-de grilla)) pistas-de-columnas))
             (producto-de-listas
              (map (lambda (pista) (filas-posibles pista ancho))
                   pistas-de-filas)))))
;;; alternativa podando
; Fila por fila, podando: cada columna de la grilla a medio hacer tiene
; que ser el comienzo de alguna columna posible para su pista. Las
; columnas posibles se calculan una sola vez, con filas-posibles y el
; alto de la grilla. Con todas las filas puestas, cada columna es una
; columna posible entera, y por eso tiene su pista.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (apply map list m))

; firma: (lista-de natural-positivo) -> natural
(define (largo-minimo pista)
  (if (null? pista)
      0
      (+ (apply + pista) (- (length pista) 1))))

; firma: (lista-de natural-positivo) natural -> (lista-de cadena)
(define (filas-posibles pista n)
  (if (null? pista)
      (list (make-string n #\.))
      (mapeo-aplanado
       (lambda (i)
         (let ((comienzo (string-append (make-string i #\.)
                                        (make-string (car pista) #\#)))
               (queda (- n i (car pista))))
           (if (null? (cdr pista))
               (list (string-append comienzo (make-string queda #\.)))
               (map (lambda (resto) (string-append comienzo "." resto))
                    (filas-posibles (cdr pista) (- queda 1))))))
       (intervalo 0 (- n (largo-minimo pista))))))

; firma: cadena -> (lista-de natural-positivo)
(define (pista-de linea)
  (let contar ((resto (string->list linea)) (tramo 0))
    (cond ((null? resto) (if (> tramo 0) (list tramo) '()))
          ((char=? (car resto) #\#) (contar (cdr resto) (+ tramo 1)))
          ((> tramo 0) (cons tramo (contar (cdr resto) 0)))
          (else (contar (cdr resto) 0)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (columnas-de grilla)
  (map list->string (transpuesta (map string->list grilla))))

; firma: cadena cadena -> booleano
(define (comienzo-de? parcial cadena)
  (string=? parcial (substring cadena 0 (string-length parcial))))

; firma: (lista-de (lista-de natural-positivo)) (lista-de (lista-de natural-positivo)) -> (lista-de (lista-de cadena))
(define (soluciones-del-nonograma pistas-de-filas pistas-de-columnas)
  (let ((ancho (length pistas-de-columnas))
        (columnas-posibles
         (map (lambda (pista) (filas-posibles pista (length pistas-de-filas)))
              pistas-de-columnas)))
    (let completadas ((grilla '()) (pistas pistas-de-filas))
      (if (null? pistas)
          (list grilla)
          (mapeo-aplanado
           (lambda (fila)
             (let ((nueva (append grilla (list fila))))
               (if (todos? (lambda (par)
                             (alguno? (lambda (c) (comienzo-de? (car par) c)) (cdr par)))
                           (map cons (columnas-de nueva) columnas-posibles))
                   (completadas nueva (cdr pistas))
                   '())))
           (filas-posibles (car pistas) ancho))))))
;;; pruebas
(probar "A: dos tramos en cinco, en cualquier orden"
        (sort (filas-posibles '(2 1) 5) string<?)
        (sort '("##.#." "##..#" ".##.#") string<?))
(probar "A: sin tramos" (filas-posibles '() 3) '("..."))
(probar "A: un tramo que llena la fila" (filas-posibles '(4) 4) '("####"))
(probar "A: un tramo de 1 en 3"
        (sort (filas-posibles '(1) 3) string<?)
        (sort '("#.." ".#." "..#") string<?))
(probar "A: no entra" (filas-posibles '(2 2) 4) '())
(probar "A: cuántas hay" (map (lambda (n) (length (filas-posibles '(1 1) n))) '(3 4 5 6)) '(1 3 6 10))
(probar "B: dos tramos" (pista-de "##.#.") '(2 1))
(probar "B: empieza sin pintar y termina pintada" (pista-de ".#..##") '(1 2))
(probar "B: nada pintado" (pista-de ".....") '())
(probar "B: todo pintado" (pista-de "###") '(3))
(probar "B: la pista de cada fila posible es la pedida"
        (map pista-de (filas-posibles '(1 2) 6))
        '((1 2) (1 2) (1 2) (1 2) (1 2) (1 2)))
(probar "C: la cruz de 3 por 3"
        (soluciones-del-nonograma '((1) (3) (1)) '((1) (3) (1)))
        '((".#." "###" ".#.")))
(probar "C: dos diagonales de 2 por 2"
        (let ((s (soluciones-del-nonograma '((1) (1)) '((1) (1)))))
          (list (length s)
                (if (member '("#." ".#") s) #t #f)
                (if (member '(".#" "#.") s) #t #f)))
        '(2 #t #t))
(probar "C: el anillo de 4 por 4 tiene tres"
        (length (soluciones-del-nonograma '((2) (1 1) (1 1) (2)) '((2) (1 1) (1 1) (2))))
        3)
(probar "C: una escalera de 4 por 4"
        (soluciones-del-nonograma '((1) (2) (3) (4)) '((4) (3) (2) (1)))
        '(("#..." "##.." "###." "####")))
(probar "C: una casa de 5 por 5"
        (soluciones-del-nonograma '((1) (3) (5) (1 1) (3)) '((1) (4) (3 1) (4) (1)))
        '(("..#.." ".###." "#####" ".#.#." ".###.")))
(probar "C: pistas que no tienen solución"
        (soluciones-del-nonograma '((2) (1) (2)) '((1 1) (3) (1)))
        '())
