; fuentes: TLS-menor, TLS-igual, TLS-even?
; Comparar naturales con la plantilla y el predecesor, sin <, >, <= ni =.
;;; propuesto
; menor?: responde si el natural n es menor que el natural m, bajando los
; dos de a uno hasta que alguno llegue a 0.
; mayor?: por composición, con menor?.
; igual?: con menor? y mayor?.
; par?: con quotient, * e igual?.
; (menor? 4 6) ; ⇒ #t
; (par? 10) ; ⇒ #t

; firma: numero numero -> booleano
(define (menor? n m)
  ...)

; firma: numero numero -> booleano
(define (mayor? n m)
  ...)

; firma: numero numero -> booleano
(define (igual? n m)
  ...)

; firma: numero -> booleano
(define (par? n)
  ...)
;;; solucion
; firma: numero numero -> booleano
(define (menor? n m)
  (cond ((zero? m) #f)
        ((zero? n) #t)
        (else (menor? (- n 1) (- m 1)))))

; firma: numero numero -> booleano
(define (mayor? n m)
  (menor? m n))

; firma: numero numero -> booleano
(define (igual? n m)
  (cond ((menor? n m) #f)
        ((mayor? n m) #f)
        (else #t)))

; firma: numero -> booleano
(define (par? n)
  (igual? (* 2 (quotient n 2)) n))
;;; alternativa igual-sin-cond
; firma: numero numero -> booleano
(define (menor? n m)
  (cond ((zero? m) #f)
        ((zero? n) #t)
        (else (menor? (- n 1) (- m 1)))))

; firma: numero numero -> booleano
(define (mayor? n m)
  (menor? m n))

; firma: numero numero -> booleano
(define (igual? n m)
  (not (or (menor? n m) (mayor? n m))))

; firma: numero -> booleano
(define (par? n)
  (igual? (* 2 (quotient n 2)) n))
;;; pruebas
(probar "(menor? 4 6)" (menor? 4 6) #t)
(probar "(menor? 8 3)" (menor? 8 3) #f)
(probar "(menor? 6 6)" (menor? 6 6) #f)
(probar "(menor? 0 1)" (menor? 0 1) #t)
(probar "(menor? 0 0)" (menor? 0 0) #f)
(probar "(mayor? 8 3)" (mayor? 8 3) #t)
(probar "(mayor? 5 5)" (mayor? 5 5) #f)
(probar "(igual? 7 7)" (igual? 7 7) #t)
(probar "(igual? 7 9)" (igual? 7 9) #f)
(probar "(igual? 0 0)" (igual? 0 0) #t)
(probar "(par? 10)" (par? 10) #t)
(probar "(par? 7)" (par? 7) #f)
(probar "(par? 0)" (par? 0) #t)
;;; predecir
(< 4 6)                                        ; ⇒ #t
; 4 está antes que 6.
(< 8 3)                                        ; ⇒ #f
; 8 está después de 3.
(< 6 6)                                        ; ⇒ #f
; Un número no es menor que sí mismo: es el caso que hay que cuidar al escribir menor?.
