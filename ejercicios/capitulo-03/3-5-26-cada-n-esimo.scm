; fuentes: L99-P16, 61A-MT1-2.P4
;;; propuesto
; sin-cada-n-esimo: la lista l sin el elemento n-ésimo, el 2n-ésimo, el
; 3n-ésimo y así, contando desde 1. n es mayor que 0.
; cada-n-esimo: solo esos elementos.
; Las dos usan un auxiliar que recibe además cuántos elementos faltan
; para el próximo n-ésimo, y que vuelve a empezar la cuenta en n.
; (sin-cada-n-esimo '(a b c d e f g) 3) ; ⇒ (a b d e g)
; (cada-n-esimo '(a b c d e f g) 3) ; ⇒ (c f)

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-cada-n-esimo l n)
  ...)

; firma: (lista-de a) numero -> (lista-de a)
(define (cada-n-esimo l n)
  ...)
;;; solucion
; k: cuántos elementos faltan para el próximo n-ésimo; 1 si es el primero.
; firma: (lista-de a) numero numero -> (lista-de a)
(define (sin-cada-n-esimo-desde l n k)
  (cond ((null? l) '())
        ((= k 1) (sin-cada-n-esimo-desde (cdr l) n n))
        (else (cons (car l) (sin-cada-n-esimo-desde (cdr l) n (- k 1))))))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-cada-n-esimo l n)
  (sin-cada-n-esimo-desde l n n))

; firma: (lista-de a) numero numero -> (lista-de a)
(define (cada-n-esimo-desde l n k)
  (cond ((null? l) '())
        ((= k 1) (cons (car l) (cada-n-esimo-desde (cdr l) n n)))
        (else (cada-n-esimo-desde (cdr l) n (- k 1)))))

; firma: (lista-de a) numero -> (lista-de a)
(define (cada-n-esimo l n)
  (cada-n-esimo-desde l n n))
;;; alternativa con-posicion
; El auxiliar lleva la posición del primero, desde 1, y pregunta si es
; múltiplo de n.
; firma: (lista-de a) numero numero -> (lista-de a)
(define (sin-multiplos-desde l n i)
  (cond ((null? l) '())
        ((= (remainder i n) 0) (sin-multiplos-desde (cdr l) n (+ i 1)))
        (else (cons (car l) (sin-multiplos-desde (cdr l) n (+ i 1))))))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-cada-n-esimo l n)
  (sin-multiplos-desde l n 1))

; firma: (lista-de a) numero numero -> (lista-de a)
(define (multiplos-desde l n i)
  (cond ((null? l) '())
        ((= (remainder i n) 0) (cons (car l) (multiplos-desde (cdr l) n (+ i 1))))
        (else (multiplos-desde (cdr l) n (+ i 1)))))

; firma: (lista-de a) numero -> (lista-de a)
(define (cada-n-esimo l n)
  (multiplos-desde l n 1))
;;; pruebas
(probar "sin cada tercero" (sin-cada-n-esimo '(a b c d e f g) 3) '(a b d e g))
(probar "cada tercero" (cada-n-esimo '(a b c d e f g) 3) '(c f))
(probar "sin cada uno" (sin-cada-n-esimo '(1 2 3) 1) '())
(probar "cada uno" (cada-n-esimo '(1 2 3) 1) '(1 2 3))
(probar "n más grande que la lista" (sin-cada-n-esimo '(1 2) 5) '(1 2))
(probar "la vacía" (cada-n-esimo '() 2) '())
(probar "se reparten todos"
        (+ (length (sin-cada-n-esimo '(1 2 3 4 5 6 7 8 9 10) 4))
           (length (cada-n-esimo '(1 2 3 4 5 6 7 8 9 10) 4)))
        10)
