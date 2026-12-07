; fuentes: ML-6-ej4, FRC-U4-c, FRBA-M6, MK-AP-1..13, DP-ej-currificar-y-tipos, DP-Q2.1-5, DP-ej-aplicar-a-lista, MIC-ej-curry, MIC-ej-aplicacion-parcial
; La suma de dos argumentos, que los recibe juntos.
; firma: numero numero -> numero
(define (suma x y)
  (+ x y))

; La misma suma, currificada: recibe x y devuelve la función que espera
; a y. Los dos argumentos llegan de a uno.
; firma: numero -> (numero -> numero)
(define (suma-c x)
  (lambda (y) (+ x y)))

(suma 2 3)                                     ; ⇒ 5
((suma-c 2) 3)                                 ; ⇒ 5
(suma-c 2 3)                                   ; ⇒ error

; Con un solo argumento, suma-c da una función: aplicación parcial.
(map (suma-c 10) '(1 2 3))                     ; ⇒ (11 12 13)

; empieza-con, currificada: recibe un prefijo y devuelve el predicado
; «la cadena empieza con ese prefijo».
; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

(map (empieza-con "con") '("contar" "cantar" "con" "co"))
                                               ; ⇒ (#t #f #t #f)

; currificar: de una función de dos argumentos, su versión currificada.
; Dos lambda, una dentro de la otra: la de afuera recibe x, la de
; adentro recibe y, y solo entonces se llama a f.
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

(((currificar +) 2) 3)                         ; ⇒ 5
(define suma-currificada (currificar +))
((suma-currificada 2) 3)                       ; ⇒ 5
(map ((currificar expt) 2) '(0 1 2 3 10))      ; ⇒ (1 2 4 8 1024)
(map ((currificar list-ref) '(cero uno dos tres)) '(2 0 3))
                                               ; ⇒ (dos cero tres)

; Una lista de funciones: la suma currificada aplicada a cada número.
; Cada elemento espera todavía su segundo argumento.
(define sumadores (map (currificar +) '(1 10 100)))
(map (lambda (g) (g 5)) sumadores)             ; ⇒ (6 15 105)

; ((currificar f) x) fija el primer argumento, como una sección
; izquierda. Para fijar el segundo hace falta otra lambda.
(map ((currificar -) 10) '(1 2 3))             ; ⇒ (9 8 7)
(map (lambda (x) (- x 10)) '(1 2 3))           ; ⇒ (-9 -8 -7)
