; fuentes: ML-1-ej3
; Con a y b fijos, (+ a b) vale siempre lo mismo: se puede reemplazar
; por su valor en cualquier lugar donde aparece.
(define a 3)
(define b 4)

(* (+ a b) (+ a b))                            ; ⇒ 49
; Una de las dos copias, reemplazada por su valor.
(* 7 (+ a b))                                  ; ⇒ 49
(* 7 7)                                        ; ⇒ 49

; La subexpresión repetida, con un nombre: se calcula una sola vez.
(let ((s (+ a b)))
  (* s s))                                     ; ⇒ 49

; Tres apariciones de la misma subexpresión, y una sola cuenta.
(+ (* (+ a b) (+ a b)) (- (+ a b) 1))          ; ⇒ 55
(let ((s (+ a b)))
  (+ (* s s) (- s 1)))                         ; ⇒ 55

; Un nombre por su definición, y al revés.
(define (cuadrado x)
  (* x x))

(cuadrado 7)                                   ; ⇒ 49
(* 7 7)                                        ; ⇒ 49
(cuadrado (+ a b))                             ; ⇒ 49
(+ (cuadrado (+ a b)) (- (+ a b) 1))           ; ⇒ 55

; Con listas, lo mismo.
(append (cdr '(sol luna mar))
        (cdr '(sol luna mar)))                 ; ⇒ (luna mar luna mar)
(let ((resto (cdr '(sol luna mar))))
  (append resto resto))                        ; ⇒ (luna mar luna mar)
