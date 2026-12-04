; fuentes: 61A-L1a.2a
; Las formas son las de una sesión, en ese orden: los dos define se
; evalúan sin pregunta, y las filas siguientes ven lo que definen.
; Predecir el valor de cada una y escribirlo como lo escribe el
; intérprete.
;;; predecir
(+ (+ 1 2) (+ 3 4))                    ; ⇒ 10
(+ 10 (+ 20 (+ 30 40)))                ; ⇒ 100
(+ 5)                                  ; ⇒ 5
(+)                                    ; ⇒ 0
(sqrt 144)                             ; ⇒ 12.0
+                                      ; ⇒ procedimiento
'+                                     ; ⇒ +
'(+ 2 3)                               ; ⇒ (+ 2 3)
(define edad 20)
edad                                   ; ⇒ 20
'edad                                  ; ⇒ edad
(* edad 2)                             ; ⇒ 40
(define cuadrado (lambda (x) (* x x)))
(cuadrado 7)                           ; ⇒ 49
cuadrado                               ; ⇒ procedimiento
(cuadrado (cuadrado 3))                ; ⇒ 81
'(cuadrado 7)                          ; ⇒ (cuadrado 7)
