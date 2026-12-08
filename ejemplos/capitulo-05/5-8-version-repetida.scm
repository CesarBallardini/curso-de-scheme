; fuentes: CA-ej-version-repetida, L7-ej11
; El producto como suma repetida y la potencia como producto repetido
; tienen la misma forma: aplicar un paso n veces a un valor de partida.
; version-repetida abstrae esa forma: recibe el paso f y devuelve el
; procedimiento que aplica f n veces a un valor.

; a por b es a sumado b veces, a partir de 0.
; firma: natural natural -> natural
(define (producto-por-sumas a b)
  (if (= b 0)
      0
      (+ a (producto-por-sumas a (- b 1)))))

; base a la n es base multiplicada n veces, a partir de 1.
; firma: numero natural -> numero
(define (potencia-por-productos base n)
  (if (= n 0)
      1
      (* base (potencia-por-productos base (- n 1)))))

(producto-por-sumas 6 4)                       ; ⇒ 24
(potencia-por-productos 2 10)                  ; ⇒ 1024

; La fábrica: el define interno le da nombre al procedimiento que se
; devuelve, para que pueda llamarse a sí mismo.
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

(define cuadrado-repetido (version-repetida cuadrado))
cuadrado-repetido                              ; ⇒ #<procedure>
(cuadrado-repetido 2 3)                        ; ⇒ 256
(cuadrado-repetido 3 0)                        ; ⇒ 3
((version-repetida doble) 1 10)                ; ⇒ 1024
((version-repetida cdr) '(a b c d e) 2)        ; ⇒ (c d e)

; El paso del producto suma a, y el de la potencia multiplica por base:
; cada llamada arma su paso con una sección de la 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: natural natural -> natural
(define (multiplicado a b)
  ((version-repetida (seccion-izquierda + a)) 0 b))

; firma: numero natural -> numero
(define (elevado-a base n)
  ((version-repetida (seccion-izquierda * base)) 1 n))

(multiplicado 6 4)                             ; ⇒ 24
(elevado-a 2 10)                               ; ⇒ 1024
(elevado-a 1/2 3)                              ; ⇒ 1/8

; repetida recibe f y n, y devuelve la función de un argumento que
; aplica f n veces: fija n, como la currificación de la sección 5.3.
; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

((repetida doble 3) 1)                         ; ⇒ 8
((repetida cuadrado 2) 3)                      ; ⇒ 81
(map (repetida doble 2) '(1 2 3))              ; ⇒ (4 8 12)
((repetida (seccion-izquierda + 6) 4) 0)       ; ⇒ 24
