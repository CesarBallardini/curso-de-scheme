; fuentes: CA-ej-invariante-factorial, CA-ej-potencia-iterativa, 61A-H3.4, C211-24-Lec25, CS017-F07-HW9, C211-24-ps12, DP-ej-leer-entero, DP-ej-factorial-de-cola, DP-Q5.1-10, MIC-ej-cadena-a-numero
; El invariante de un acumulador: una igualdad entre los argumentos y el
; resultado, que vale en cada llamada.

; producto-por-factorial: a por el factorial de k.
; Invariante: (producto-por-factorial a k) = a · k!
; k baja hacia el caso base; a compensa lo que k pierde.
; firma: natural natural -> natural
(define (producto-por-factorial a k)
  (if (= k 0)
      a
      (producto-por-factorial (* a k) (- k 1))))

; Con a = 1, el invariante dice que el resultado es k!.
; firma: natural -> natural
(define (factorial n)
  (producto-por-factorial 1 n))

(factorial 6)                                  ; ⇒ 720

; Cada llamada de la traza cumple el invariante: a · k! vale 720.
(producto-por-factorial 1 6)                   ; ⇒ 720
(producto-por-factorial 6 5)                   ; ⇒ 720
(producto-por-factorial 30 4)                  ; ⇒ 720
(producto-por-factorial 120 3)                 ; ⇒ 720
(producto-por-factorial 360 2)                 ; ⇒ 720
(producto-por-factorial 720 1)                 ; ⇒ 720
(producto-por-factorial 720 0)                 ; ⇒ 720
(* 30 (factorial 4))                           ; ⇒ 720

; producto-por-potencia: a por b elevado a la e.
; Invariante: (producto-por-potencia a b e) = a · b^e
; El caso base sale del invariante: con e = 0, b^0 = 1, y queda a.
; El paso sale de despejar: a · b^e = (a · b) · b^(e - 1).
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; Con a = 1, el resultado es b^e.
; firma: numero natural -> numero
(define (potencia b e)
  (producto-por-potencia 1 b e))

(potencia 2 10)                                ; ⇒ 1024
(potencia 3 0)                                 ; ⇒ 1
(potencia 1/2 3)                               ; ⇒ 1/8
(= (potencia 7 5) (expt 7 5))                  ; ⇒ #t

; El invariante también sirve con otros valores iniciales de a.
(producto-por-potencia 5 2 3)                  ; ⇒ 40
