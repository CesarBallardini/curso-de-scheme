; fuentes: FRBA-M1
;;; propuesto
; 1. aprobo? recibe una nota de 0 a 10 y responde si es 6 o más.
(define (aprobo? nota)
  ...)
; 2. doble recibe un número y devuelve el doble.
(define (doble x)
  ...)
; 3. maximo recibe dos números y devuelve el mayor. Escribirlo con cond.
(define (maximo a b)
  ...)
;;; solucion
(define (aprobo? nota)
  (>= nota 6))

(define (doble x)
  (* 2 x))

(define (maximo a b)
  (cond ((>= a b) a)
        (else b)))
;;; pruebas
(probar "un 6 aprueba" (aprobo? 6) #t)
(probar "un 9 aprueba" (aprobo? 9) #t)
(probar "un 5.99 no aprueba" (aprobo? 5.99) #f)
(probar "doble de 7" (doble 7) 14)
(probar "doble de -1/2" (doble -1/2) -1)
(probar "máximo de 3 y 8" (maximo 3 8) 8)
(probar "máximo de 8 y 3" (maximo 8 3) 8)
(probar "máximo de 5 y 5" (maximo 5 5) 5)
(probar "máximo de -2 y -7" (maximo -2 -7) -2)
