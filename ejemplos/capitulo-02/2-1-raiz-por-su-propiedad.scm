; fuentes: L1-ej1
; Qué es la raíz cuadrada: un número y no negativo cuyo cuadrado es x.
(define (raiz? y x)
  (and (>= y 0)
       (= (* y y) x)))

(raiz? 3 9)                                    ; ⇒ #t
(raiz? -3 9)                                   ; ⇒ #f
(raiz? 4 9)                                    ; ⇒ #f
(raiz? 3/2 9/4)                                ; ⇒ #t

; La propiedad comprueba una respuesta, pero no dice cómo encontrarla.
(raiz? (sqrt 16) 16)                           ; ⇒ #t

; Ningún racional es raíz de 2. Los pasos de Herón, desde 1, dan
; aproximaciones cada vez mejores, pero ninguna cumple la propiedad.
(raiz? 3/2 2)                                  ; ⇒ #f
(raiz? 17/12 2)                                ; ⇒ #f
(raiz? 577/408 2)                              ; ⇒ #f
(* 577/408 577/408)                            ; ⇒ 332929/166464
(- (* 577/408 577/408) 2)                      ; ⇒ 1/166464

; Con números inexactos tampoco: el cuadrado de (sqrt 2) no es 2.
(* (sqrt 2) (sqrt 2))                          ; ⇒ 2.0000000000000004
(raiz? (sqrt 2) 2)                             ; ⇒ #f

; Lo que un cálculo puede cumplir: la propiedad, con una tolerancia.
(define (raiz-aproximada? y x)
  (and (>= y 0)
       (< (abs (- (* y y) x)) 1/1000)))

(raiz-aproximada? 17/12 2)                     ; ⇒ #f
(raiz-aproximada? 577/408 2)                   ; ⇒ #t
(raiz-aproximada? (sqrt 2) 2)                  ; ⇒ #t
