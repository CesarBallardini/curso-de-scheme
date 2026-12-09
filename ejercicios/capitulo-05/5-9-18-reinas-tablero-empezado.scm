; fuentes: HtDP2e-ej-482, HtDP1e-ext-14
;;; propuesto
; Un tablero de n por n ya tiene algunas reinas puestas, que no se
; amenazan entre sí, y algunas casillas prohibidas, donde no se puede
; poner ninguna. Se trata de completar las n reinas. Las casillas y el
; tablero de casillas libres son los del ejercicio 5-9-03.
;
; A. tablero-empezado: el tablero de casillas libres de n por n con las
;    reinas puestas: sin las casillas que ellas amenazan (ni las suyas)
;    y sin las prohibidas, en el orden de tablero-inicial.
;    (tablero-empezado 4 '((1 . 1)) '((2 . 4)))
;    ; ⇒ ((2 . 3) (3 . 2) (3 . 4) (4 . 2) (4 . 3))
;
; B. todas-las-completadas: la lista de éxitos, con todas las maneras de
;    completar las n reinas; cada una es la lista de las n casillas, las
;    puestas incluidas. Cada columna lleva una reina, así que la
;    siguiente va en la columna de la primera casilla libre: si esa
;    columna no tuviera ninguna, no habría solución. Se prueban las
;    casillas libres de esa columna, de la fila 1 a la n.
;    (length (todas-las-completadas 6 '() '())) ; ⇒ 4
;
; C. reinas-completadas: la primera solución, en el orden de B, o #f si
;    no hay ninguna, sin armar la lista de todas: se prueba cada
;    candidata en orden y se para en la primera que lleva a una solución.
;    (reinas-completadas 4 '((1 . 1)) '()) ; ⇒ #f
;
; En HtDP la búsqueda se llama place-queens: aquí se nombra por lo que
; devuelve. Las pruebas usan tableros de 4 por 4 a 6 por 6.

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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; Del ejercicio 5-9-02.
; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (= (cdr c1) (cdr c2))
      (= (abs (- (car c1) (car c2)))
         (abs (- (cdr c1) (cdr c2))))))

; Del ejercicio 5-9-03.
; firma: natural -> (lista-de casilla)
(define (tablero-inicial n)
  (mapeo-aplanado (lambda (c) (map (lambda (f) (cons c f)) (intervalo 1 n)))
                  (intervalo 1 n)))

; firma: (lista-de casilla) casilla -> (lista-de casilla)
(define (tablero-con-reina tablero reina)
  (filtrar (lambda (c) (not (amenaza? reina c))) tablero))

; firma: natural (lista-de casilla) (lista-de casilla) -> (lista-de casilla)
(define (tablero-empezado n puestas prohibidas)
  ...)

; firma: natural (lista-de casilla) (lista-de casilla) -> (lista-de (lista-de casilla))
(define (todas-las-completadas n puestas prohibidas)
  ...)

; firma: natural (lista-de casilla) (lista-de casilla) -> (o-falso (lista-de casilla))
(define (reinas-completadas n puestas prohibidas)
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (= (cdr c1) (cdr c2))
      (= (abs (- (car c1) (car c2)))
         (abs (- (cdr c1) (cdr c2))))))

; firma: natural -> (lista-de casilla)
(define (tablero-inicial n)
  (mapeo-aplanado (lambda (c) (map (lambda (f) (cons c f)) (intervalo 1 n)))
                  (intervalo 1 n)))

; firma: (lista-de casilla) casilla -> (lista-de casilla)
(define (tablero-con-reina tablero reina)
  (filtrar (lambda (c) (not (amenaza? reina c))) tablero))

; Una casilla queda libre si no está prohibida y ninguna reina puesta
; la amenaza.
; firma: natural (lista-de casilla) (lista-de casilla) -> (lista-de casilla)
(define (tablero-empezado n puestas prohibidas)
  (filtrar (lambda (c)
             (and (not (member c prohibidas))
                  (todos? (lambda (r) (not (amenaza? r c))) puestas)))
           (tablero-inicial n)))

; Las casillas libres de la columna de la primera casilla libre: el
; tablero está ordenado por columnas.
; firma: (lista-de casilla) -> (lista-de casilla)
(define (de-la-primera-columna tablero)
  (if (null? tablero)
      '()
      (filtrar (lambda (c) (= (car c) (car (car tablero)))) tablero)))

; Si no falta ninguna reina, las de ahora son una solución. Si no, cada
; candidata se pone y se completa lo que queda; mapeo-aplanado junta las
; soluciones de todas las candidatas. Si no hay candidatas, no hay
; ninguna.
; firma: (lista-de casilla) (lista-de casilla) natural -> (lista-de (lista-de casilla))
(define (completadas-desde reinas tablero faltan)
  (if (= faltan 0)
      (list reinas)
      (mapeo-aplanado (lambda (c)
                        (completadas-desde (cons c reinas)
                                           (tablero-con-reina tablero c)
                                           (- faltan 1)))
                      (de-la-primera-columna tablero))))

; firma: natural (lista-de casilla) (lista-de casilla) -> (lista-de (lista-de casilla))
(define (todas-las-completadas n puestas prohibidas)
  (completadas-desde puestas
                     (tablero-empezado n puestas prohibidas)
                     (- n (length puestas))))

; La misma búsqueda, pero con un or: la primera candidata que lleva a
; una solución corta la búsqueda; si ninguna lleva, #f.
; firma: (lista-de casilla) (lista-de casilla) natural -> (o-falso (lista-de casilla))
(define (completada-desde reinas tablero faltan)
  (if (= faltan 0)
      reinas
      (let probar ((candidatas (de-la-primera-columna tablero)))
        (if (null? candidatas)
            #f
            (or (completada-desde (cons (car candidatas) reinas)
                                  (tablero-con-reina tablero (car candidatas))
                                  (- faltan 1))
                (probar (cdr candidatas)))))))

; firma: natural (lista-de casilla) (lista-de casilla) -> (o-falso (lista-de casilla))
(define (reinas-completadas n puestas prohibidas)
  (completada-desde puestas
                    (tablero-empezado n puestas prohibidas)
                    (- n (length puestas))))
;;; alternativa la-primera-de-la-lista
; La primera solución es el car de la lista de éxitos, si no está vacía.
; Da lo mismo que C, porque mapeo-aplanado deja las soluciones en el
; orden en que se prueban las candidatas, pero arma la lista entera
; antes de mirar la primera.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (= (cdr c1) (cdr c2))
      (= (abs (- (car c1) (car c2)))
         (abs (- (cdr c1) (cdr c2))))))

; firma: natural -> (lista-de casilla)
(define (tablero-inicial n)
  (mapeo-aplanado (lambda (c) (map (lambda (f) (cons c f)) (intervalo 1 n)))
                  (intervalo 1 n)))

; firma: (lista-de casilla) casilla -> (lista-de casilla)
(define (tablero-con-reina tablero reina)
  (filtrar (lambda (c) (not (amenaza? reina c))) tablero))

; firma: natural (lista-de casilla) (lista-de casilla) -> (lista-de casilla)
(define (tablero-empezado n puestas prohibidas)
  (filtrar (lambda (c)
             (and (not (member c prohibidas))
                  (todos? (lambda (r) (not (amenaza? r c))) puestas)))
           (tablero-inicial n)))

; firma: (lista-de casilla) -> (lista-de casilla)
(define (de-la-primera-columna tablero)
  (if (null? tablero)
      '()
      (filtrar (lambda (c) (= (car c) (car (car tablero)))) tablero)))

; firma: (lista-de casilla) (lista-de casilla) natural -> (lista-de (lista-de casilla))
(define (completadas-desde reinas tablero faltan)
  (if (= faltan 0)
      (list reinas)
      (mapeo-aplanado (lambda (c)
                        (completadas-desde (cons c reinas)
                                           (tablero-con-reina tablero c)
                                           (- faltan 1)))
                      (de-la-primera-columna tablero))))

; firma: natural (lista-de casilla) (lista-de casilla) -> (lista-de (lista-de casilla))
(define (todas-las-completadas n puestas prohibidas)
  (completadas-desde puestas
                     (tablero-empezado n puestas prohibidas)
                     (- n (length puestas))))

; firma: natural (lista-de casilla) (lista-de casilla) -> (o-falso (lista-de casilla))
(define (reinas-completadas n puestas prohibidas)
  (let ((todas (todas-las-completadas n puestas prohibidas)))
    (if (null? todas)
        #f
        (car todas))))
;;; pruebas
(probar "A: una reina y una casilla prohibida"
        (tablero-empezado 4 '((1 . 1)) '((2 . 4)))
        '((2 . 3) (3 . 2) (3 . 4) (4 . 2) (4 . 3)))
(probar "A: sin reinas ni prohibidas es el inicial"
        (tablero-empezado 2 '() '())
        '((1 . 1) (1 . 2) (2 . 1) (2 . 2)))
(probar "A: solo prohibidas"
        (tablero-empezado 2 '() '((1 . 2) (2 . 1)))
        '((1 . 1) (2 . 2)))
(probar "A: una reina en el centro de 5 por 5 deja 8"
        (length (tablero-empezado 5 '((3 . 3)) '()))
        8)
; Cada solución se lee como la lista de sus filas, de la columna 1 a la
; n: assv busca la casilla de cada columna, porque la casilla es el par
; (columna . fila).
(probar "B: las dos de 4 por 4, en cualquier orden"
        (let ((filas (map (lambda (s) (map (lambda (c) (cdr (assv c s))) '(1 2 3 4)))
                          (todas-las-completadas 4 '() '()))))
          (list (length filas)
                (if (member '(2 4 1 3) filas) #t #f)
                (if (member '(3 1 4 2) filas) #t #f)))
        '(2 #t #t))
(probar "B: con una reina en el centro de 5 por 5"
        (let ((filas (map (lambda (s) (map (lambda (c) (cdr (assv c s))) '(1 2 3 4 5)))
                          (todas-las-completadas 5 '((3 . 3)) '()))))
          (list (length filas)
                (if (member '(2 5 3 1 4) filas) #t #f)
                (if (member '(4 1 3 5 2) filas) #t #f)))
        '(2 #t #t))
(probar "B: cada solución lleva la reina puesta y no la prohibida"
        (map (lambda (s) (list (length s)
                               (if (member '(3 . 1) s) #t #f)
                               (if (member '(1 . 5) s) #t #f)))
             (todas-las-completadas 5 '((3 . 1)) '((1 . 5))))
        '((5 #t #f)))
(probar "B: las cuatro de 6 por 6" (length (todas-las-completadas 6 '() '())) 4)
(probar "B: una prohibida en la columna 1 de 6 por 6 quita una"
        (length (todas-las-completadas 6 '() '((1 . 2))))
        3)
(probar "B: una reina en una esquina de 4 por 4: ninguna"
        (todas-las-completadas 4 '((1 . 1)) '())
        '())
(probar "B: las prohibidas tapan las dos de 4 por 4"
        (todas-las-completadas 4 '() '((2 . 1) (3 . 1)))
        '())
(probar "B: un tablero ya completo tiene una sola"
        (map length (todas-las-completadas 4 '((1 . 2) (2 . 4) (3 . 1) (4 . 3)) '()))
        '(4))
(probar "C: la primera de 4 por 4"
        (let ((s (reinas-completadas 4 '() '())))
          (map (lambda (c) (cdr (assv c s))) '(1 2 3 4)))
        '(2 4 1 3))
(probar "C: la primera de 5 por 5 con una reina en una esquina"
        (let ((s (reinas-completadas 5 '((1 . 1)) '())))
          (map (lambda (c) (cdr (assv c s))) '(1 2 3 4 5)))
        '(1 3 5 2 4))
(probar "C: la única de 6 por 6 con una reina en (2 . 6)"
        (let ((s (reinas-completadas 6 '((2 . 6)) '())))
          (map (lambda (c) (cdr (assv c s))) '(1 2 3 4 5 6)))
        '(3 6 2 5 1 4))
(probar "C: con una prohibida, la primera de 6 por 6 es otra"
        (let ((s (reinas-completadas 6 '() '((1 . 2)))))
          (map (lambda (c) (cdr (assv c s))) '(1 2 3 4 5 6)))
        '(3 6 2 5 1 4))
(probar "C: una reina en una esquina de 4 por 4"
        (reinas-completadas 4 '((1 . 1)) '())
        #f)
(probar "C: la prohibida tapa la única de 6 por 6"
        (reinas-completadas 6 '((4 . 5)) '((1 . 3)))
        #f)
(probar "C: una reina en una esquina de 6 por 6"
        (reinas-completadas 6 '((1 . 1)) '())
        #f)
