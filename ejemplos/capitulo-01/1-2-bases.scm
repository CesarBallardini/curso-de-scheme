; fuentes: L1-ej2, TYS-2.1.2-ej2
; Un prefijo dice en qué base está escrito un entero.
#b1100                     ; ⇒ 12
#o17                       ; ⇒ 15
#xff                       ; ⇒ 255
#d99                       ; ⇒ 99
99                         ; ⇒ 99

; Un binario es una suma de potencias de 2.
#b101101                   ; ⇒ 45
(+ (* 1 32) (* 0 16) (* 1 8) (* 1 4) (* 0 2) (* 1 1))  ; ⇒ 45
(+ (expt 2 5) (expt 2 3) (expt 2 2) (expt 2 0))        ; ⇒ 45

; Dos binarios sumados a mano: 1011 + 110 = 10001.
(+ #b1011 #b110)           ; ⇒ 17
#b10001                    ; ⇒ 17
(= (+ #b1011 #b110) #b10001)  ; ⇒ #t

; El camino inverso: escribir un número en base 2.
(number->string 17 2)      ; ⇒ "10001"
