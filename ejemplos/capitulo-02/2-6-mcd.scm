; fuentes: L99-P32, CS017-F07-HW4-6, COMP210-S03-Lab10, RFSE-ej-mcd, DP-ej-diagrama-de-proceso, DP-Q3.2-3, DP-Q3.3-2
; El máximo común divisor de dos naturales, por el método de Euclides:
; el mcd de a y 0 es a, y el de a y b es el de b y el resto de a por b.
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

(mcd 252 105)                                  ; ⇒ 21

; La traza, de a una llamada por línea: la expresión no crece.
(mcd 105 (remainder 252 105))                  ; ⇒ 21
(mcd 105 42)                                   ; ⇒ 21
(mcd 42 21)                                    ; ⇒ 21
(mcd 21 0)                                     ; ⇒ 21

; Los restos de cada paso: bajan, y no son negativos.
(list (remainder 252 105) (remainder 105 42) (remainder 42 21)) ; ⇒ (42 21 0)

; Con el menor primero, la primera llamada los da vuelta.
(mcd 105 252)                                  ; ⇒ 21
(mcd 252 (remainder 105 252))                  ; ⇒ 21
(remainder 105 252)                            ; ⇒ 105

; Dos números sin divisores comunes, y el mcd con 0.
(mcd 35 64)                                    ; ⇒ 1
(mcd 9 0)                                      ; ⇒ 9

; R5RS ya trae el mcd: gcd (greatest common divisor).
(gcd 252 105)                                  ; ⇒ 21
(map (lambda (par) (= (mcd (car par) (cdr par)) (gcd (car par) (cdr par))))
     '((252 . 105) (105 . 252) (35 . 64) (1071 . 462))) ; ⇒ (#t #t #t #t)
