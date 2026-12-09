; fuentes: HtDP2e-ej-479, HtDP2e-ej-480
;;; propuesto
; Una casilla de un tablero de n por n es el par (columna . fila), con
; columnas y filas numeradas desde 1: (3 . 1) es la casilla de la
; columna 3 en la fila 1.
;
; A. amenaza?: dos reinas en dos casillas distintas se amenazan si están
;    en la misma fila, en la misma columna o en la misma diagonal.
;    (amenaza? '(1 . 1) '(3 . 3)) ; ⇒ #t
;    (amenaza? '(1 . 1) '(2 . 3)) ; ⇒ #f
;
; B. dibujo-del-tablero: el tablero de n por n con reinas en las casillas
;    dadas, como una lista de n cadenas, una por fila, empezando por la
;    fila 1. En cada cadena, el carácter de la columna c es #\Q si hay
;    una reina en esa casilla y #\. si no. Escribirlo con map sobre
;    intervalo y list->string, sin recursión.
;    (dibujo-del-tablero 3 '((2 . 1) (3 . 3)))
;    ; ⇒ (".Q." "..." "..Q")

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  ...)

; firma: natural (lista-de casilla) -> (lista-de cadena)
(define (dibujo-del-tablero n reinas)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; En la misma diagonal, la diferencia de columnas y la de filas son
; iguales en valor absoluto.
; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (= (cdr c1) (cdr c2))
      (= (abs (- (car c1) (car c2)))
         (abs (- (cdr c1) (cdr c2))))))

; Un map por las filas arma la lista de cadenas; adentro, un map por las
; columnas arma los caracteres de una fila.
; firma: natural (lista-de casilla) -> (lista-de cadena)
(define (dibujo-del-tablero n reinas)
  (map (lambda (f)
         (list->string
          (map (lambda (c) (if (member (cons c f) reinas) #\Q #\.))
               (intervalo 1 n))))
       (intervalo 1 n)))
;;; alternativa con-se-amenazan
; La amenaza de dos casillas con se-amenazan?, del ejemplo
; 5-9-ocho-reinas, que recibe las dos filas y la distancia entre las
; columnas. Con la misma columna la distancia es 0, y se-amenazan? solo
; ve la misma fila: la columna se pregunta aparte. La fila de cada
; cadena se arma con una función con nombre.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural-positivo natural-positivo natural-positivo -> booleano
(define (se-amenazan? f g d)
  (or (= f g)
      (= (abs (- f g)) d)))

; firma: casilla casilla -> booleano
(define (amenaza? c1 c2)
  (or (= (car c1) (car c2))
      (se-amenazan? (cdr c1) (cdr c2) (abs (- (car c1) (car c2))))))

; firma: natural natural-positivo (lista-de casilla) -> cadena
(define (fila-dibujada n f reinas)
  (list->string
   (map (lambda (c) (if (member (cons c f) reinas) #\Q #\.))
        (intervalo 1 n))))

; firma: natural (lista-de casilla) -> (lista-de cadena)
(define (dibujo-del-tablero n reinas)
  (map (lambda (f) (fila-dibujada n f reinas)) (intervalo 1 n)))
;;; pruebas
(probar "A: misma fila" (amenaza? '(1 . 4) '(5 . 4)) #t)
(probar "A: misma columna" (amenaza? '(2 . 1) '(2 . 5)) #t)
(probar "A: diagonal que baja" (amenaza? '(1 . 1) '(4 . 4)) #t)
(probar "A: diagonal que sube" (amenaza? '(5 . 1) '(2 . 4)) #t)
(probar "A: a un salto de caballo" (amenaza? '(3 . 3) '(4 . 5)) #f)
(probar "A: lejos" (amenaza? '(1 . 2) '(4 . 3)) #f)
(probar "A: el orden no importa"
        (map (lambda (par) (amenaza? (cdr par) (car par)))
             '(((1 . 4) . (5 . 4)) ((1 . 1) . (4 . 4)) ((3 . 3) . (4 . 5))))
        '(#t #t #f))
(probar "A: una solución de 4 por 4, de a pares"
        (map (lambda (c) (amenaza? '(1 . 3) c)) '((2 . 1) (3 . 4) (4 . 2)))
        '(#f #f #f))
(probar "B: una solución de 4 por 4"
        (dibujo-del-tablero 4 '((1 . 3) (2 . 1) (3 . 4) (4 . 2)))
        '(".Q.." "...Q" "Q..." "..Q."))
(probar "B: el orden de las reinas no importa"
        (dibujo-del-tablero 4 '((4 . 2) (3 . 4) (2 . 1) (1 . 3)))
        '(".Q.." "...Q" "Q..." "..Q."))
(probar "B: una solución de 5 por 5"
        (dibujo-del-tablero 5 '((1 . 1) (2 . 3) (3 . 5) (4 . 2) (5 . 4)))
        '("Q...." "...Q." ".Q..." "....Q" "..Q.."))
(probar "B: sin reinas" (dibujo-del-tablero 3 '()) '("..." "..." "..."))
(probar "B: dos reinas que se amenazan también se dibujan"
        (dibujo-del-tablero 2 '((1 . 1) (2 . 2)))
        '("Q." ".Q"))
(probar "B: el tablero de 0 por 0" (dibujo-del-tablero 0 '()) '())
