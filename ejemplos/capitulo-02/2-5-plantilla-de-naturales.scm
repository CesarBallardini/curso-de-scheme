; fuentes: COMP210-S03-Lab04, CS2500-S23-Lab6-1, TLS-mandamiento-1b, TLS-mandamiento-4b, TLS-4.1-4.11, CS2500-S23-Lab10-mp1
; Un natural es 0, o el sucesor de un natural: (+ n 1).

(+ 4 1)                                        ; ⇒ 5
(- 5 1)                                        ; ⇒ 4
(zero? 0)                                      ; ⇒ #t
(zero? 5)                                      ; ⇒ #f
; El predecesor de 0 es un número, pero no un natural.
(- 0 1)                                        ; ⇒ -1

; La plantilla de dos preguntas, llenada para la potencia de exponente
; natural: la base elevada a 0 es 1, y elevada al sucesor de n es la base
; por la potencia n.
; firma: numero numero -> numero
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))

(potencia 2 10)                                ; ⇒ 1024
(potencia 3 0)                                 ; ⇒ 1
(potencia 1/2 3)                               ; ⇒ 1/8
(potencia -3 3)                                ; ⇒ -27

; La misma plantilla, llenada de otra manera: la cadena repetida n veces.
; firma: cadena numero -> cadena
(define (repetida cadena n)
  (cond ((zero? n) "")
        (else (string-append cadena (repetida cadena (- n 1))))))

(repetida "ja" 3)                              ; ⇒ "jajaja"
(repetida "ja" 0)                              ; ⇒ ""
(string-length (repetida "abc" 10))            ; ⇒ 30
