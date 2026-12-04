; fuentes: ML-1-ej6, TLS-4.60-4.73
; La torre del ejercicio 1-8-05, como en el ejercicio 2-5-12: el sucesor,
; el predecesor, la suma con sucesores y el producto con sumas.
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; Los pasos de la primera llamada, uno por regla.
(producto-por-sumas 4 3)                       ; ⇒ 12
(if (zero? 3) 0 (suma-por-sucesor 4 (producto-por-sumas 4 (predecesor 3)))) ; ⇒ 12
(if #f 0 (suma-por-sucesor 4 (producto-por-sumas 4 (predecesor 3)))) ; ⇒ 12
(suma-por-sucesor 4 (producto-por-sumas 4 (predecesor 3))) ; ⇒ 12
(suma-por-sucesor 4 (producto-por-sumas 4 (- 3 1))) ; ⇒ 12
(suma-por-sucesor 4 (producto-por-sumas 4 2))  ; ⇒ 12

; La traza entera, de a una llamada a producto-por-sumas por línea.
(suma-por-sucesor 4 (suma-por-sucesor 4 (producto-por-sumas 4 1))) ; ⇒ 12
(suma-por-sucesor 4 (suma-por-sucesor 4 (suma-por-sucesor 4 (producto-por-sumas 4 0)))) ; ⇒ 12
(suma-por-sucesor 4 (suma-por-sucesor 4 (suma-por-sucesor 4 0))) ; ⇒ 12
(suma-por-sucesor 4 (suma-por-sucesor 4 4))    ; ⇒ 12
(suma-por-sucesor 4 8)                         ; ⇒ 12
12                                             ; ⇒ 12

; La misma traza, como cadena de igualdades con + y *.
(* 4 3)                                        ; ⇒ 12
(+ 4 (* 4 2))                                  ; ⇒ 12
(+ 4 (+ 4 (* 4 1)))                            ; ⇒ 12
(+ 4 (+ 4 (+ 4 (* 4 0))))                      ; ⇒ 12
(+ 4 (+ 4 (+ 4 0)))                            ; ⇒ 12

; Una capa: si la llamada recursiva da bien el producto de a y b - 1,
; sumarle a da el producto de a y b. Con a = 4 y b = 3:
(= (producto-por-sumas 4 2) (* 4 2))           ; ⇒ #t
(= (suma-por-sucesor 4 (* 4 2)) (* 4 3))       ; ⇒ #t
