; fuentes: L99-P90, HtDP2e-ej-478, C211-24-Lec27, L13-ej15, DP-ej-sudoku
; Las n reinas: poner n reinas en un tablero de n por n sin que ninguna
; amenace a otra. Una reina amenaza a las de su fila, su columna y sus
; dos diagonales. Se colocan columna por columna, y la búsqueda devuelve
; la lista de todas las soluciones: la lista de éxitos.

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar y
; todos?, de la 5.4.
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

; Una colocación de k columnas es la lista de las filas de sus reinas,
; numeradas desde 1, con la de la última columna colocada adelante:
; (3 1) pone una reina en la fila 1 de la columna 1 y otra en la fila 3
; de la columna 2. Dos reinas de una colocación nunca comparten columna.

; se-amenazan?: dos reinas en las filas f y g, a d columnas de distancia,
; se amenazan si están en la misma fila o en la misma diagonal (la
; diferencia de filas es igual a la de columnas).
; firma: natural-positivo natural-positivo natural-positivo -> booleano
(define (se-amenazan? f g d)
  (or (= f g)
      (= (abs (- f g)) d)))

(se-amenazan? 2 2 3)                           ; ⇒ #t
(se-amenazan? 1 4 3)                           ; ⇒ #t
(se-amenazan? 1 3 1)                           ; ⇒ #f

; segura?: una reina nueva en la fila f, en la columna siguiente a las de
; la colocación, no amenaza a ninguna. La reina de adelante está a una
; columna; la que sigue, a dos. (map cons ...) arma los pares
; (fila . distancia).
; firma: natural-positivo (lista-de natural-positivo) -> booleano
(define (segura? f colocacion)
  (todos? (lambda (par) (not (se-amenazan? f (car par) (cdr par))))
          (map cons colocacion (intervalo 1 (length colocacion)))))

(map cons '(4 1) '(1 2))                       ; ⇒ ((4 . 1) (1 . 2))
(segura? 2 '(4 1))                             ; ⇒ #t
(segura? 3 '(4 1))                             ; ⇒ #f
(segura? 5 '())                                ; ⇒ #t

; extendidas: las n maneras de agregar la columna siguiente, una por
; fila, sin preguntar todavía si es segura.
; firma: (lista-de natural-positivo) natural -> (lista-de (lista-de natural-positivo))
(define (extendidas colocacion n)
  (map (lambda (f) (cons f colocacion)) (intervalo 1 n)))

(extendidas '(1) 4)                            ; ⇒ ((1 1) (2 1) (3 1) (4 1))

; colocaciones: todas las colocaciones seguras de k columnas en un
; tablero de n filas. Para 0 columnas hay una: la vacía. Para k, se
; extiende cada colocación segura de k - 1 columnas de todas las maneras
; (generar) y se quedan las que tienen segura la reina nueva (probar).
; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (colocaciones k n)
  (if (= k 0)
      '(())
      (filtrar (lambda (c) (segura? (car c) (cdr c)))
               (mapeo-aplanado (lambda (c) (extendidas c n))
                               (colocaciones (- k 1) n)))))

(colocaciones 1 4)                             ; ⇒ ((1) (2) (3) (4))
(colocaciones 2 4)                             ; ⇒ ((3 1) (4 1) (4 2) (1 3) (1 4) (2 4))

; reinas: las soluciones del tablero de n por n.
; firma: natural -> (lista-de (lista-de natural-positivo))
(define (reinas n)
  (colocaciones n n))

(reinas 3)                                     ; ⇒ ()
(reinas 4)                                     ; ⇒ ((3 1 4 2) (2 4 1 3))

; Cuántas soluciones hay de 4 a 8 reinas.
(map (lambda (n) (length (reinas n))) '(4 5 6 7 8)) ; ⇒ (2 10 4 40 92)

; La primera solución de las ocho reinas, leída desde la columna 8.
(car (reinas 8))                               ; ⇒ (4 2 7 3 6 8 5 1)

; Cuántas colocaciones seguras quedan después de cada columna, de 0 a 6,
; en el tablero de 6 por 6.
(map (lambda (k) (length (colocaciones k 6))) (intervalo 0 6))
                                               ; ⇒ (1 6 20 36 46 40 4)
