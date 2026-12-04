; fuentes: ML-1-ej1, FRBA-S4, BB-1-reduccion, SS-ej-plomeria
; Una expresión con nombres, en un contexto que les da valor.
(let ((a 4) (b 1) (c 5))
  (* (+ (* 2 a) b) (- (* 3 a) c)))             ; ⇒ 63

; Los mismos valores, definidos, para poder evaluar cada paso de una
; reducción a mano: todos valen lo mismo que la expresión de partida.
(define a 4)
(define b 1)
(define c 5)

; De izquierda a derecha.
(* (+ (* 2 a) b) (- (* 3 a) c))                ; ⇒ 63
(* (+ (* 2 4) b) (- (* 3 a) c))                ; ⇒ 63
(* (+ 8 b) (- (* 3 a) c))                      ; ⇒ 63
(* (+ 8 1) (- (* 3 a) c))                      ; ⇒ 63
(* 9 (- (* 3 a) c))                            ; ⇒ 63
(* 9 (- (* 3 4) c))                            ; ⇒ 63
(* 9 (- 12 c))                                 ; ⇒ 63
(* 9 (- 12 5))                                 ; ⇒ 63
(* 9 7)                                        ; ⇒ 63

; De derecha a izquierda.
(* (+ (* 2 a) b) (- (* 3 a) 5))                ; ⇒ 63
(* (+ (* 2 a) b) (- (* 3 4) 5))                ; ⇒ 63
(* (+ (* 2 a) b) (- 12 5))                     ; ⇒ 63
(* (+ (* 2 a) b) 7)                            ; ⇒ 63
(* (+ (* 2 a) 1) 7)                            ; ⇒ 63
(* (+ (* 2 4) 1) 7)                            ; ⇒ 63
(* (+ 8 1) 7)                                  ; ⇒ 63
(* 9 7)                                        ; ⇒ 63

; Con listas pasa lo mismo.
(cons (car '(sol luna)) (cdr '(mar rio)))      ; ⇒ (sol rio)
(cons 'sol (cdr '(mar rio)))                   ; ⇒ (sol rio)
(cons (car '(sol luna)) '(rio))                ; ⇒ (sol rio)
(cons 'sol '(rio))                             ; ⇒ (sol rio)

; Una aplicación, reducida por tres caminos.
(define (cuadrado x)
  (* x x))

(cuadrado (+ 4 5))                             ; ⇒ 81
; El operando primero.
(cuadrado 9)                                   ; ⇒ 81
(* 9 9)                                        ; ⇒ 81
; El operando sin evaluar, sustituido en el cuerpo.
(* (+ 4 5) (+ 4 5))                            ; ⇒ 81
(* 9 (+ 4 5))                                  ; ⇒ 81
; Las dos copias de la suma, en el orden inverso.
(* (+ 4 5) 9)                                  ; ⇒ 81
