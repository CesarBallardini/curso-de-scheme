; fuentes: L99-P22, ML-3-ej5, ML-3.58, ML-3.62, CA-ej-integers-from-to, L5-ej12, C311-a1-1, CS2500-S23-Lab6-5, CS017-F17-HW5-2, DP-ej-adivinar
; Generar una lista a partir de números: los enteros de un intervalo.

; Escrita a mano, la lista de 1 a 3 es una cadena de cons. El primero es 1,
; y el resto es la lista de 2 a 3.
(cons 1 (cons 2 (cons 3 '())))                 ; ⇒ (1 2 3)

; intervalo: los enteros de m a n, en orden creciente. Si m es mayor que
; n, el intervalo es vacío.
; La recursión no va sobre una lista sino sobre m, que sube hasta pasar a n.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(intervalo 1 5)                                ; ⇒ (1 2 3 4 5)
(intervalo -2 2)                               ; ⇒ (-2 -1 0 1 2)
(intervalo 4 4)                                ; ⇒ (4)
(intervalo 5 1)                                ; ⇒ ()
(length (intervalo 1 100))                     ; ⇒ 100

; La traza de (intervalo 3 5): cada renglón vale lo mismo.
(cons 3 (intervalo 4 5))                       ; ⇒ (3 4 5)
(cons 3 (cons 4 (intervalo 5 5)))              ; ⇒ (3 4 5)
(cons 3 (cons 4 (cons 5 (intervalo 6 5))))     ; ⇒ (3 4 5)
(cons 3 (cons 4 (cons 5 '())))                 ; ⇒ (3 4 5)

; Con la plantilla de los naturales (caso 0, caso n), y cons como
; combinación: de n hasta 0, de mayor a menor.
; firma: natural -> (lista-de natural)
(define (cuenta-hasta-cero n)
  (if (= n 0)
      (list 0)
      (cons n (cuenta-hasta-cero (- n 1)))))

(cuenta-hasta-cero 5)                          ; ⇒ (5 4 3 2 1 0)
(cuenta-hasta-cero 0)                          ; ⇒ (0)

; consecutivos-desde: k enteros consecutivos, a partir de n. La recursión
; va sobre k, la cantidad que falta.
; firma: entero natural -> (lista-de entero)
(define (consecutivos-desde n k)
  (if (= k 0)
      '()
      (cons n (consecutivos-desde (+ n 1) (- k 1)))))

(consecutivos-desde 10 3)                      ; ⇒ (10 11 12)
(consecutivos-desde 10 0)                      ; ⇒ ()
(equal? (consecutivos-desde 7 4) (intervalo 7 10)) ; ⇒ #t

; La otra lectura: si m es mayor que n, el intervalo se recorre hacia
; abajo. Nunca es vacío: siempre tiene a m.
; firma: entero entero -> (lista-de entero)
(define (intervalo-en-cualquier-sentido m n)
  (cond ((= m n) (list m))
        ((< m n) (cons m (intervalo-en-cualquier-sentido (+ m 1) n)))
        (else (cons m (intervalo-en-cualquier-sentido (- m 1) n)))))

(intervalo-en-cualquier-sentido 4 9)           ; ⇒ (4 5 6 7 8 9)
(intervalo-en-cualquier-sentido 9 4)           ; ⇒ (9 8 7 6 5 4)
(intervalo-en-cualquier-sentido 3 3)           ; ⇒ (3)
