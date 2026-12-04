; fuentes: FRBA-G4-OSL7, COMP210-S03-Ex1-3
;;; propuesto
; divisores: los divisores de n (un natural mayor que 0), de menor a mayor.
; divisores-hasta: los divisores de n que no pasan de la cota k.
; (divisores 12) ; ⇒ (1 2 3 4 6 12)
; (divisores-hasta 12 5) ; ⇒ (1 2 3 4)

; firma: natural -> (lista-de natural)
(define (divisores n)
  ...)

; firma: natural natural -> (lista-de natural)
(define (divisores-hasta n k)
  ...)
;;; solucion
; divisores-entre: los divisores de n entre d y k. Se prueba cada d, como
; en primos-entre: generar y filtrar a la vez.
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural natural -> (lista-de natural)
(define (divisores-hasta n k)
  (divisores-entre n 1 k))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-hasta n n))
;;; pruebas
(probar "doce" (divisores 12) '(1 2 3 4 6 12))
(probar "un primo" (divisores 13) '(1 13))
(probar "uno" (divisores 1) '(1))
(probar "un cuadrado" (divisores 16) '(1 2 4 8 16))
(probar "hasta 5" (divisores-hasta 12 5) '(1 2 3 4))
(probar "hasta 1" (divisores-hasta 30 1) '(1))
(probar "cota mayor que n" (divisores-hasta 6 10) '(1 2 3 6))
