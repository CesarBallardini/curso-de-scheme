; fuentes: L3-ej4
;;; propuesto
; Un borrador del factorial, sin caso base.
(define (factorial-sin-base n)
  (* n (factorial-sin-base (- n 1))))

; A. Los cinco primeros pasos de la traza de (factorial-sin-base 3), una
;    línea por llamada, como lista citada.
(define traza-cortada
  '((factorial-sin-base 3)
    ...))

; B. El factorial corregido, con la plantilla de un natural.
; (factorial 5) ; ⇒ 120
; firma: numero -> numero
(define (factorial n)
  ...)
;;; solucion
(define (factorial-sin-base n)
  (* n (factorial-sin-base (- n 1))))

(define traza-cortada
  '((factorial-sin-base 3)
    (* 3 (factorial-sin-base 2))
    (* 3 (* 2 (factorial-sin-base 1)))
    (* 3 (* 2 (* 1 (factorial-sin-base 0))))
    (* 3 (* 2 (* 1 (* 0 (factorial-sin-base -1)))))))

; firma: numero -> numero
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))
;;; pruebas
(probar "A: el segundo paso" (and (member '(* 3 (factorial-sin-base 2)) traza-cortada) #t) #t)
(probar "A: el tercero"
        (and (member '(* 3 (* 2 (factorial-sin-base 1))) traza-cortada) #t)
        #t)
(probar "A: la llamada con 0 no se detiene"
        (and (member '(* 3 (* 2 (* 1 (factorial-sin-base 0)))) traza-cortada) #t)
        #t)
(probar "A: sigue con -1"
        (and (member '(* 3 (* 2 (* 1 (* 0 (factorial-sin-base -1))))) traza-cortada) #t)
        #t)
(probar "B: (factorial 5)" (factorial 5) 120)
(probar "B: (factorial 0)" (factorial 0) 1)
(probar "B: (factorial 1)" (factorial 1) 1)
(probar "B: (factorial 10)" (factorial 10) 3628800)
;;; contexto
(define (factorial-sin-base n)
  (* n (factorial-sin-base (- n 1))))
;;; predecir
(factorial-sin-base 3)                         ; ⇒ no-termina
; Ninguna llamada deja de llamar: después de 0 vienen -1, -2, -3… La traza no termina, aunque desde la llamada con 0 el producto ya vale 0.
