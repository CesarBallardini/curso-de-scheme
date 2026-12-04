; fuentes: 6090-HW2-1, 6037-rec1a
;;; propuesto
; Parte C. Reescribir esta definición sin el define corto, con un
; lambda explícito:
;   (define (area-trapecio mayor menor altura)
;     (/ (* (+ mayor menor) altura) 2))
(define area-trapecio
  ...)
;;; solucion
(define area-trapecio
  (lambda (mayor menor altura)
    (/ (* (+ mayor menor) altura) 2)))
;;; pruebas
(probar "C: area-trapecio es un procedimiento" (procedure? area-trapecio) #t)
(probar "C: bases 6 y 4, altura 5" (area-trapecio 6 4 5) 25)
(probar "C: bases 3 y 2, altura 1" (area-trapecio 3 2 1) 5/2)
;;; predecir
; Parte A.
((lambda (x) (* x 3)) 4)                 ; ⇒ 12
(lambda (x) (* x 3))                     ; ⇒ procedimiento
((lambda (x y) (- y x)) 2 10)            ; ⇒ 8
((lambda (n) 'n) 5)                      ; ⇒ n
((lambda (n) n) 'cinco)                  ; ⇒ cinco
((lambda () 'listo))                     ; ⇒ listo
((lambda (x) (* x 3)))                   ; ⇒ error
((lambda (a b) (list b a)) 'primero 'segundo) ; ⇒ (segundo primero)
((lambda (f) (f 3)) (lambda (x) (+ x 1))) ; ⇒ 4
(((lambda () +)) 2 3)                    ; ⇒ 5
;;; predecir
; Parte B. Con estas dos definiciones:
(define (triple x) (* 3 x))
(define cuatro 4)
(triple cuatro)                          ; ⇒ 12
((lambda (cuatro) (+ cuatro cuatro)) 10) ; ⇒ 20
triple                                   ; ⇒ procedimiento
(triple 'cuatro)                         ; ⇒ error
