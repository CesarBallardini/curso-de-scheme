; fuentes: L99-P91
;;; propuesto
; Un recorrido del caballo en un tablero de ancho columnas por alto
; filas es una lista de todas sus casillas, cada una una sola vez, que
; empieza en una casilla dada, y en la que cada casilla está a un salto
; de caballo de la anterior. Las casillas son pares (columna . fila),
; numeradas desde 1. Los ocho saltos del caballo, como cambios de
; columna y de fila, se prueban en el orden de la lista
; desplazamientos-del-caballo.
;
; A. saltos-posibles: las casillas a las que el caballo puede saltar
;    desde una casilla: dentro del tablero y no visitadas todavía, en el
;    orden de desplazamientos-del-caballo. Escribirla con map y filtrar.
;    (saltos-posibles '(1 . 1) 5 5 '((1 . 1))) ; ⇒ ((2 . 3) (3 . 2))
;
; B. recorrido-del-caballo: el primer recorrido que encuentra una
;    búsqueda en profundidad desde la casilla de inicio, que prueba los
;    saltos posibles en orden y vuelve atrás cuando no puede seguir; o #f
;    si no hay ningún recorrido.
;    (recorrido-del-caballo 3 3 '(1 . 1)) ; ⇒ #f
;
; Las pruebas usan tableros de 5 por 5 o más chicos.

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Los saltos, como pares (cambio de columna . cambio de fila).
(define desplazamientos-del-caballo
  '((-2 . 1) (-1 . 2) (1 . 2) (2 . 1) (2 . -1) (1 . -2) (-1 . -2) (-2 . -1)))

; firma: casilla natural natural (lista-de casilla) -> (lista-de casilla)
(define (saltos-posibles casilla ancho alto visitadas)
  ...)

; firma: natural natural casilla -> (o-falso (lista-de casilla))
(define (recorrido-del-caballo ancho alto inicio)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define desplazamientos-del-caballo
  '((-2 . 1) (-1 . 2) (1 . 2) (2 . 1) (2 . -1) (1 . -2) (-1 . -2) (-2 . -1)))

; Generar las ocho casillas de destino con map, y quedarse con las que
; están en el tablero y no se visitaron, con filtrar.
; firma: casilla natural natural (lista-de casilla) -> (lista-de casilla)
(define (saltos-posibles casilla ancho alto visitadas)
  (filtrar (lambda (c)
             (and (<= 1 (car c) ancho)
                  (<= 1 (cdr c) alto)
                  (not (member c visitadas))))
           (map (lambda (d) (cons (+ (car casilla) (car d))
                                  (+ (cdr casilla) (cdr d))))
                desplazamientos-del-caballo)))

; El camino se guarda al revés: la casilla actual adelante. Cuando tiene
; todas las casillas, se da vuelta. Si no, se prueba cada salto posible
; en orden; or devuelve el primer camino que llega al final, y si
; ninguno llega, #f.
; firma: natural natural casilla -> (o-falso (lista-de casilla))
(define (recorrido-del-caballo ancho alto inicio)
  (let buscar ((camino (list inicio)) (largo 1))
    (if (= largo (* ancho alto))
        (reverse camino)
        (let probar ((saltos (saltos-posibles (car camino) ancho alto camino)))
          (if (null? saltos)
              #f
              (or (buscar (cons (car saltos) camino) (+ largo 1))
                  (probar (cdr saltos))))))))
;;; alternativa con-alguno
; alguno?, de la sección 5.4, está escrita con or: no devuelve #t, sino
; el primer valor verdadero de (p x). Con una p que devuelve el camino
; completo o #f, alguno? es la vuelta atrás.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> b) (lista-de a) -> (o-falso b)
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

(define desplazamientos-del-caballo
  '((-2 . 1) (-1 . 2) (1 . 2) (2 . 1) (2 . -1) (1 . -2) (-1 . -2) (-2 . -1)))

; firma: casilla natural natural (lista-de casilla) -> (lista-de casilla)
(define (saltos-posibles casilla ancho alto visitadas)
  (filtrar (lambda (c)
             (and (<= 1 (car c) ancho)
                  (<= 1 (cdr c) alto)
                  (not (member c visitadas))))
           (map (lambda (d) (cons (+ (car casilla) (car d))
                                  (+ (cdr casilla) (cdr d))))
                desplazamientos-del-caballo)))

; firma: natural natural casilla -> (o-falso (lista-de casilla))
(define (recorrido-del-caballo ancho alto inicio)
  (let buscar ((camino (list inicio)) (largo 1))
    (if (= largo (* ancho alto))
        (reverse camino)
        (alguno? (lambda (c) (buscar (cons c camino) (+ largo 1)))
                 (saltos-posibles (car camino) ancho alto camino)))))
;;; pruebas
(probar "A: desde una esquina de 5 por 5"
        (saltos-posibles '(1 . 1) 5 5 '((1 . 1)))
        '((2 . 3) (3 . 2)))
(probar "A: desde el centro de 5 por 5, los ocho en orden"
        (saltos-posibles '(3 . 3) 5 5 '())
        '((1 . 4) (2 . 5) (4 . 5) (5 . 4) (5 . 2) (4 . 1) (2 . 1) (1 . 2)))
(probar "A: sin las visitadas"
        (saltos-posibles '(3 . 3) 5 5 '((2 . 5) (5 . 2) (3 . 3)))
        '((1 . 4) (4 . 5) (5 . 4) (4 . 1) (2 . 1) (1 . 2)))
(probar "A: en un tablero de 3 por 4"
        (saltos-posibles '(2 . 2) 3 4 '())
        '((1 . 4) (3 . 4)))
(probar "A: el centro de 3 por 3 no tiene saltos"
        (saltos-posibles '(2 . 2) 3 3 '())
        '())
; Cada prueba de un recorrido revisa sus propiedades: el largo, la
; casilla de inicio, que todas estén en el tablero, que no se repita
; ninguna, y que cada par seguido esté a un salto de caballo (los
; cambios de columna y de fila son 1 y 2, en algún orden: su producto
; es 2).
(probar "B: un recorrido de 5 por 5 desde una esquina"
        (let ((r (recorrido-del-caballo 5 5 '(1 . 1))))
          (list (length r)
                (car r)
                (let dentro ((l r))
                  (cond ((null? l) #t)
                        ((and (<= 1 (car (car l)) 5) (<= 1 (cdr (car l)) 5)) (dentro (cdr l)))
                        (else #f)))
                (let distintas ((l r))
                  (cond ((null? l) #t)
                        ((member (car l) (cdr l)) #f)
                        (else (distintas (cdr l)))))
                (let saltos ((l r))
                  (cond ((null? (cdr l)) #t)
                        ((= (* (abs (- (car (car l)) (car (cadr l))))
                               (abs (- (cdr (car l)) (cdr (cadr l)))))
                            2)
                         (saltos (cdr l)))
                        (else #f)))))
        '(25 (1 . 1) #t #t #t))
(probar "B: un recorrido de 3 columnas por 4 filas"
        (let ((r (recorrido-del-caballo 3 4 '(1 . 1))))
          (list (length r)
                (car r)
                (let dentro ((l r))
                  (cond ((null? l) #t)
                        ((and (<= 1 (car (car l)) 3) (<= 1 (cdr (car l)) 4)) (dentro (cdr l)))
                        (else #f)))
                (let distintas ((l r))
                  (cond ((null? l) #t)
                        ((member (car l) (cdr l)) #f)
                        (else (distintas (cdr l)))))
                (let saltos ((l r))
                  (cond ((null? (cdr l)) #t)
                        ((= (* (abs (- (car (car l)) (car (cadr l))))
                               (abs (- (cdr (car l)) (cdr (cadr l)))))
                            2)
                         (saltos (cdr l)))
                        (else #f)))))
        '(12 (1 . 1) #t #t #t))
(probar "B: un recorrido de 4 columnas por 3 filas"
        (let ((r (recorrido-del-caballo 4 3 '(1 . 2))))
          (list (length r)
                (car r)
                (let dentro ((l r))
                  (cond ((null? l) #t)
                        ((and (<= 1 (car (car l)) 4) (<= 1 (cdr (car l)) 3)) (dentro (cdr l)))
                        (else #f)))
                (let distintas ((l r))
                  (cond ((null? l) #t)
                        ((member (car l) (cdr l)) #f)
                        (else (distintas (cdr l)))))
                (let saltos ((l r))
                  (cond ((null? (cdr l)) #t)
                        ((= (* (abs (- (car (car l)) (car (cadr l))))
                               (abs (- (cdr (car l)) (cdr (cadr l)))))
                            2)
                         (saltos (cdr l)))
                        (else #f)))))
        '(12 (1 . 2) #t #t #t))
(probar "B: el de 1 por 1 es la casilla sola"
        (recorrido-del-caballo 1 1 '(1 . 1))
        '((1 . 1)))
(probar "B: 3 por 3 no tiene: el centro no se alcanza"
        (recorrido-del-caballo 3 3 '(1 . 1))
        #f)
(probar "B: 4 por 4 no tiene recorrido"
        (recorrido-del-caballo 4 4 '(1 . 1))
        #f)
(probar "B: desde la segunda casilla de 4 por 3, tampoco"
        (recorrido-del-caballo 4 3 '(2 . 1))
        #f)
