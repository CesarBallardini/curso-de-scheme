; fuentes: HtDP2e-ej-483, HtDP2e-ej-481
;;; propuesto
; Las casillas son las del ejercicio 5-9-02: el par (columna . fila),
; numeradas desde 1.
;
; A. Otra representación del tablero de n por n: la lista de sus
;    casillas libres, donde todavía se puede poner una reina sin que la
;    amenace ninguna de las que ya están. Escribir:
;    - tablero-inicial: el tablero vacío de n por n, con todas sus
;      casillas, columna por columna, y en cada columna de la fila 1 a
;      la n;
;      (tablero-inicial 2) ; ⇒ ((1 . 1) (1 . 2) (2 . 1) (2 . 2))
;    - tablero-con-reina: el tablero después de poner una reina en una
;      de sus casillas libres: sin esa casilla y sin las que ella
;      amenaza, en el mismo orden;
;    - casillas-libres: la lista de las casillas libres de un tablero.
;
; B. verificador-de-reinas: recibe n y devuelve un predicado, que
;    recibe una lista de casillas y decide si resuelve las n reinas:
;    tiene n casillas, todas dentro del tablero de n por n, y ninguna
;    amenaza a otra. Usar todos? sobre los pares de casillas, que da
;    (combinaciones 2 casillas).
;    ((verificador-de-reinas 4) '((1 . 3) (2 . 1) (3 . 4) (4 . 2))) ; ⇒ #t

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

; Del ejemplo 5-2-combinaciones.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; Del ejercicio 5-9-02.
; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (= (cdr c1) (cdr c2))
      (= (abs (- (car c1) (car c2)))
         (abs (- (cdr c1) (cdr c2))))))

; firma: natural -> (lista-de casilla)
(define (tablero-inicial n)
  ...)

; firma: (lista-de casilla) casilla -> (lista-de casilla)
(define (tablero-con-reina tablero reina)
  ...)

; firma: (lista-de casilla) -> (lista-de casilla)
(define (casillas-libres tablero)
  ...)

; firma: natural -> ((lista-de casilla) -> booleano)
(define (verificador-de-reinas n)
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

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (= (cdr c1) (cdr c2))
      (= (abs (- (car c1) (car c2)))
         (abs (- (cdr c1) (cdr c2))))))

; Cada columna da su lista de n casillas, y mapeo-aplanado las junta.
; firma: natural -> (lista-de casilla)
(define (tablero-inicial n)
  (mapeo-aplanado (lambda (c) (map (lambda (f) (cons c f)) (intervalo 1 n)))
                  (intervalo 1 n)))

; La reina se amenaza a sí misma (comparte su fila), así que el mismo
; filtro quita su casilla.
; firma: (lista-de casilla) casilla -> (lista-de casilla)
(define (tablero-con-reina tablero reina)
  (filtrar (lambda (c) (not (amenaza? reina c))) tablero))

; El tablero ya es la lista de sus casillas libres.
; firma: (lista-de casilla) -> (lista-de casilla)
(define (casillas-libres tablero)
  tablero)

; firma: natural -> ((lista-de casilla) -> booleano)
(define (verificador-de-reinas n)
  (lambda (casillas)
    (and (= (length casillas) n)
         (todos? (lambda (c) (and (<= 1 (car c) n) (<= 1 (cdr c) n)))
                 casillas)
         (todos? (lambda (par) (not (amenaza? (car par) (cadr par))))
                 (combinaciones 2 casillas)))))
;;; alternativa sin-combinaciones
; Sin armar la lista de pares: la primera casilla no amenaza a ninguna
; de las que siguen, y el resto tampoco tiene amenazas. Cada par se mira
; una sola vez, como con combinaciones. El tablero inicial se arma con
; una recursión por columnas.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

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
  (let columnas ((c 1))
    (if (> c n)
        '()
        (append (map (lambda (f) (cons c f)) (intervalo 1 n))
                (columnas (+ c 1))))))

; firma: (lista-de casilla) casilla -> (lista-de casilla)
(define (tablero-con-reina tablero reina)
  (filtrar (lambda (c) (not (amenaza? reina c))) tablero))

; firma: (lista-de casilla) -> (lista-de casilla)
(define (casillas-libres tablero)
  tablero)

; firma: (lista-de casilla) -> booleano
(define (sin-amenazas? casillas)
  (or (null? casillas)
      (and (todos? (lambda (c) (not (amenaza? (car casillas) c)))
                   (cdr casillas))
           (sin-amenazas? (cdr casillas)))))

; firma: natural -> ((lista-de casilla) -> booleano)
(define (verificador-de-reinas n)
  (lambda (casillas)
    (and (= (length casillas) n)
         (todos? (lambda (c) (and (<= 1 (car c) n) (<= 1 (cdr c) n)))
                 casillas)
         (sin-amenazas? casillas))))
;;; pruebas
(probar "A: el tablero inicial de 2"
        (tablero-inicial 2)
        '((1 . 1) (1 . 2) (2 . 1) (2 . 2)))
(probar "A: el tablero inicial de 3"
        (tablero-inicial 3)
        '((1 . 1) (1 . 2) (1 . 3) (2 . 1) (2 . 2) (2 . 3) (3 . 1) (3 . 2) (3 . 3)))
(probar "A: el de 5 tiene 25 casillas" (length (tablero-inicial 5)) 25)
(probar "A: el de 0 no tiene ninguna" (tablero-inicial 0) '())
(probar "A: una reina en una esquina de 4 por 4"
        (tablero-con-reina (tablero-inicial 4) '(1 . 1))
        '((2 . 3) (2 . 4) (3 . 2) (3 . 4) (4 . 2) (4 . 3)))
(probar "A: dos reinas: queda una casilla"
        (tablero-con-reina (tablero-con-reina (tablero-inicial 4) '(1 . 1)) '(2 . 3))
        '((4 . 2)))
(probar "A: una reina en el centro de 3 por 3 no deja nada"
        (tablero-con-reina (tablero-inicial 3) '(2 . 2))
        '())
(probar "A: las libres del inicial son todas"
        (casillas-libres (tablero-inicial 2))
        '((1 . 1) (1 . 2) (2 . 1) (2 . 2)))
(probar "A: las libres después de dos reinas de 5 por 5"
        (casillas-libres
         (tablero-con-reina (tablero-con-reina (tablero-inicial 5) '(1 . 1)) '(2 . 3)))
        '((3 . 5) (4 . 2) (5 . 2) (5 . 4)))
(probar "A: la solución de 4 por 4, reina por reina"
        (map length
             (list (tablero-con-reina (tablero-inicial 4) '(2 . 1))
                   (tablero-con-reina (tablero-con-reina (tablero-inicial 4) '(2 . 1)) '(4 . 2))
                   (tablero-con-reina
                    (tablero-con-reina (tablero-con-reina (tablero-inicial 4) '(2 . 1)) '(4 . 2))
                    '(1 . 3))))
        '(6 3 1))
(probar "B: una solución de 4 por 4"
        ((verificador-de-reinas 4) '((1 . 3) (2 . 1) (3 . 4) (4 . 2)))
        #t)
(probar "B: la misma, en otro orden"
        ((verificador-de-reinas 4) '((4 . 2) (2 . 1) (1 . 3) (3 . 4)))
        #t)
(probar "B: dos reinas en la misma diagonal"
        ((verificador-de-reinas 4) '((1 . 1) (2 . 3) (3 . 4) (4 . 2)))
        #f)
(probar "B: faltan reinas"
        ((verificador-de-reinas 4) '((1 . 3) (2 . 1) (3 . 4)))
        #f)
(probar "B: una casilla fuera del tablero"
        ((verificador-de-reinas 4) '((1 . 3) (2 . 1) (3 . 4) (5 . 2)))
        #f)
(probar "B: una casilla repetida"
        ((verificador-de-reinas 4) '((1 . 3) (1 . 3) (2 . 1) (3 . 4)))
        #f)
(probar "B: dos verificadores guardados a la vez"
        (let ((de-4 (verificador-de-reinas 4))
              (de-5 (verificador-de-reinas 5))
              (sol-4 '((1 . 2) (2 . 4) (3 . 1) (4 . 3)))
              (sol-5 '((1 . 1) (2 . 3) (3 . 5) (4 . 2) (5 . 4))))
          (list (de-4 sol-4) (de-5 sol-4) (de-5 sol-5) (de-4 sol-5)))
        '(#t #f #t #f))
(probar "B: con varios n, en un map"
        (map (lambda (n) ((verificador-de-reinas n) '((1 . 1))))
             '(1 2 3))
        '(#t #f #f))
(probar "B: el tablero de 0 se resuelve sin reinas"
        ((verificador-de-reinas 0) '())
        #t)
(probar "B: el verificador es un procedimiento"
        (procedure? (verificador-de-reinas 6))
        #t)
