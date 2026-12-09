; fuentes: COMP210-S03-Ex3-4
;;; propuesto
; Un laberinto es una lista de cadenas del mismo largo, una por fila:
; #\# es una pared y #\. un pasillo. Una casilla es un par
; (fila . columna), contando desde 0. Se sale del laberinto llegando a
; un pasillo del borde. Escribir:
; A. libre?: la casilla está dentro del laberinto y es un pasillo.
; B. vecinas: las casillas libres de al lado, con map y filtrar, en el
;    orden arriba, abajo, izquierda, derecha.
; C. camino-de-salida: un camino de casillas libres vecinas, del inicio a
;    una casilla del borde, sin pasar dos veces por la misma; #f si no
;    hay ninguno. Se prueban las vecinas en el orden de vecinas, y la
;    primera que lleva a la salida da el camino. Si el inicio está en el
;    borde, el camino es solo el inicio.
; D. hay-salida?: si hay un camino de salida.
; Los laberintos de las pruebas son de 5 por 5 a 7 por 7.
; (camino-de-salida '("#####" "#...#" "#.#.#" "#.#.." "#####") '(1 . 1))
; ⇒ ((1 . 1) (1 . 2) (1 . 3) (2 . 3) (3 . 3) (3 . 4))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> casilla
(define (crea-casilla fila columna)
  (cons fila columna))

; firma: casilla -> entero
(define (casilla-fila c)
  (car c))

; firma: casilla -> entero
(define (casilla-columna c)
  (cdr c))

; en-el-borde?: la casilla está en la primera o la última fila, o en la
; primera o la última columna.
; firma: (lista-de cadena) casilla -> booleano
(define (en-el-borde? laberinto casilla)
  (or (= (casilla-fila casilla) 0)
      (= (casilla-fila casilla) (- (length laberinto) 1))
      (= (casilla-columna casilla) 0)
      (= (casilla-columna casilla) (- (string-length (car laberinto)) 1))))

(define laberinto-chico
  '("#####"
    "#...#"
    "#.#.#"
    "#.#.."
    "#####"))

; firma: (lista-de cadena) casilla -> booleano
(define (libre? laberinto casilla)
  ...)

; firma: (lista-de cadena) casilla -> (lista-de casilla)
(define (vecinas laberinto casilla)
  ...)

; firma: (lista-de cadena) casilla -> (o-falso (lista-de casilla))
(define (camino-de-salida laberinto inicio)
  ...)

; firma: (lista-de cadena) casilla -> booleano
(define (hay-salida? laberinto inicio)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> casilla
(define (crea-casilla fila columna)
  (cons fila columna))

; firma: casilla -> entero
(define (casilla-fila c)
  (car c))

; firma: casilla -> entero
(define (casilla-columna c)
  (cdr c))

; firma: (lista-de cadena) casilla -> booleano
(define (en-el-borde? laberinto casilla)
  (or (= (casilla-fila casilla) 0)
      (= (casilla-fila casilla) (- (length laberinto) 1))
      (= (casilla-columna casilla) 0)
      (= (casilla-columna casilla) (- (string-length (car laberinto)) 1))))

(define laberinto-chico
  '("#####"
    "#...#"
    "#.#.#"
    "#.#.."
    "#####"))

; Primero que esté dentro, y solo entonces mirar el carácter: and no
; evalúa lo que sigue a un #f, y list-ref fuera de la lista es un error.
; firma: (lista-de cadena) casilla -> booleano
(define (libre? laberinto casilla)
  (let ((f (casilla-fila casilla))
        (c (casilla-columna casilla)))
    (and (<= 0 f) (< f (length laberinto))
         (<= 0 c) (< c (string-length (list-ref laberinto f)))
         (char=? (string-ref (list-ref laberinto f) c) #\.))))

; Las cuatro de al lado, y se quedan las libres.
; firma: (lista-de cadena) casilla -> (lista-de casilla)
(define (vecinas laberinto casilla)
  (let ((f (casilla-fila casilla))
        (c (casilla-columna casilla)))
    (filtrar (lambda (v) (libre? laberinto v))
             (list (crea-casilla (- f 1) c)
                   (crea-casilla (+ f 1) c)
                   (crea-casilla f (- c 1))
                   (crea-casilla f (+ c 1))))))

; buscar recibe el camino hecho, al revés: la casilla actual adelante.
; Si está en el borde, se salió. Si no, probar recorre las vecinas que
; no están en el camino: la primera que lleva a la salida da la
; respuesta; si ninguna lleva, #f, y la búsqueda vuelve a la casilla
; anterior para probar con la vecina siguiente de esa.
; firma: (lista-de cadena) casilla -> (o-falso (lista-de casilla))
(define (camino-de-salida laberinto inicio)
  (let buscar ((camino (list inicio)))
    (if (en-el-borde? laberinto (car camino))
        (reverse camino)
        (let probar ((candidatas (vecinas laberinto (car camino))))
          (cond ((null? candidatas) #f)
                ((member (car candidatas) camino) (probar (cdr candidatas)))
                (else (or (buscar (cons (car candidatas) camino))
                          (probar (cdr candidatas)))))))))

; firma: (lista-de cadena) casilla -> booleano
(define (hay-salida? laberinto inicio)
  (if (camino-de-salida laberinto inicio) #t #f))
;;; alternativa con-visitadas
; Una pila de caminos pendientes y la lista de las casillas ya visitadas
; por cualquier camino, como el recorrido en profundidad de la sección
; 4.7: ninguna casilla se explora dos veces. El camino que da puede no
; ser el de la solución, pero también es un camino de salida.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> casilla
(define (crea-casilla fila columna)
  (cons fila columna))

; firma: casilla -> entero
(define (casilla-fila c)
  (car c))

; firma: casilla -> entero
(define (casilla-columna c)
  (cdr c))

; firma: (lista-de cadena) casilla -> booleano
(define (en-el-borde? laberinto casilla)
  (or (= (casilla-fila casilla) 0)
      (= (casilla-fila casilla) (- (length laberinto) 1))
      (= (casilla-columna casilla) 0)
      (= (casilla-columna casilla) (- (string-length (car laberinto)) 1))))

(define laberinto-chico
  '("#####"
    "#...#"
    "#.#.#"
    "#.#.."
    "#####"))

; firma: (lista-de cadena) casilla -> booleano
(define (libre? laberinto casilla)
  (let ((f (casilla-fila casilla))
        (c (casilla-columna casilla)))
    (and (<= 0 f) (< f (length laberinto))
         (<= 0 c) (< c (string-length (list-ref laberinto f)))
         (char=? (string-ref (list-ref laberinto f) c) #\.))))

; firma: (lista-de cadena) casilla -> (lista-de casilla)
(define (vecinas laberinto casilla)
  (let ((f (casilla-fila casilla))
        (c (casilla-columna casilla)))
    (filtrar (lambda (v) (libre? laberinto v))
             (list (crea-casilla (- f 1) c)
                   (crea-casilla (+ f 1) c)
                   (crea-casilla f (- c 1))
                   (crea-casilla f (+ c 1))))))

; firma: (lista-de cadena) casilla -> (o-falso (lista-de casilla))
(define (camino-de-salida laberinto inicio)
  (let buscar ((pendientes (list (list inicio)))
               (visitadas '()))
    (cond ((null? pendientes) #f)
          ((member (car (car pendientes)) visitadas)
           (buscar (cdr pendientes) visitadas))
          ((en-el-borde? laberinto (car (car pendientes)))
           (reverse (car pendientes)))
          (else
           (let ((camino (car pendientes)))
             (buscar (append (map (lambda (v) (cons v camino))
                                  (vecinas laberinto (car camino)))
                             (cdr pendientes))
                     (cons (car camino) visitadas)))))))

; firma: (lista-de cadena) casilla -> booleano
(define (hay-salida? laberinto inicio)
  (if (camino-de-salida laberinto inicio) #t #f))
;;; pruebas
(define pasillo-largo
  '("#######"
    "#.....#"
    "#.###.#"
    "#...#.#"
    "###.#.#"
    "#...#.."
    "#######"))

(define con-columnas
  '("###.###"
    "#.....#"
    "#.#.#.#"
    "#.....#"
    "#.#.#.#"
    "#......"
    "#######"))

(define sala-cerrada
  '("#####"
    "#...#"
    "#...#"
    "#...#"
    "#####"))

(define encerrado
  '("######"
    "#...##"
    "#.##.."
    "#...##"
    "######"))

(probar "libre: un pasillo" (libre? laberinto-chico '(1 . 1)) #t)
(probar "libre: una pared" (libre? laberinto-chico '(2 . 2)) #f)
(probar "libre: fuera del laberinto"
        (list (libre? laberinto-chico '(-1 . 0)) (libre? laberinto-chico '(1 . 5))
              (libre? laberinto-chico '(5 . 1)))
        '(#f #f #f))
(probar "vecinas: abajo y a la derecha" (vecinas laberinto-chico '(1 . 1)) '((2 . 1) (1 . 2)))
(probar "vecinas: arriba y a la derecha, en el borde" (vecinas laberinto-chico '(3 . 3)) '((2 . 3) (3 . 4)))
(probar "vecinas: ninguna" (vecinas '("###" "#.#" "###") '(1 . 1)) '())
(probar "camino: el del ejemplo"
        (camino-de-salida laberinto-chico '(1 . 1))
        '((1 . 1) (1 . 2) (1 . 3) (2 . 3) (3 . 3) (3 . 4)))
(probar "camino: un pasillo largo, después de un callejón sin salida"
        (camino-de-salida pasillo-largo '(3 . 3))
        '((3 . 3) (3 . 2) (3 . 1) (2 . 1) (1 . 1) (1 . 2) (1 . 3) (1 . 4) (1 . 5)
          (2 . 5) (3 . 5) (4 . 5) (5 . 5) (5 . 6)))
(probar "camino: el inicio en el borde" (camino-de-salida laberinto-chico '(3 . 4)) '((3 . 4)))
(probar "camino: una sala cerrada" (camino-de-salida sala-cerrada '(2 . 2)) #f)
(probar "camino: una salida que no se alcanza" (camino-de-salida encerrado '(3 . 2)) #f)
(probar "camino: con dos salidas, uno que vale"
        (let ((lab con-columnas)
              (camino (camino-de-salida con-columnas '(3 . 3))))
          (let ((libre (lambda (c)
                         (char=? (string-ref (list-ref lab (car c)) (cdr c)) #\.)))
                (al-lado (lambda (a b)
                           (= 1 (+ (abs (- (car a) (car b))) (abs (- (cdr a) (cdr b))))))))
            (list (car camino)
                  (if (member (car (reverse camino)) '((0 . 3) (5 . 6))) #t #f)
                  (let revisar ((resto camino))
                    (cond ((null? (cdr resto)) (libre (car resto)))
                          ((member (car resto) (cdr resto)) #f)
                          (else (and (libre (car resto))
                                     (al-lado (car resto) (cadr resto))
                                     (revisar (cdr resto)))))))))
        '((3 . 3) #t #t))
(probar "hay salida: sí"
        (list (hay-salida? laberinto-chico '(1 . 1)) (hay-salida? con-columnas '(1 . 1)))
        '(#t #t))
(probar "hay salida: no"
        (list (hay-salida? sala-cerrada '(1 . 1)) (hay-salida? encerrado '(1 . 1)))
        '(#f #f))
