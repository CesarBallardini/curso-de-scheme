; fuentes: L99-P35, UCO-P4-E7, TSPL-3.2-ej9, DP-ej-entero-a-caracteres
;;; propuesto
; factores-primos: los factores primos de un natural n mayor que 0, de
; menor a mayor y con repetición. Su producto es n.
; factores-desde: los factores primos de n que son mayores o iguales que d,
; sabiendo que n no tiene ningún factor menor que d. d es el candidato a
; divisor: si divide a n, es un factor, y se sigue con el cociente y el
; mismo d; si no, se sigue con n y el siguiente candidato.
; (factores-primos 315) ; ⇒ (3 3 5 7)

; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  ...)

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  ...)
;;; solucion
; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (cond ((= n 1) '())
        ((= (remainder n d) 0)
         (cons d (factores-desde (quotient n d) d)))
        (else (factores-desde n (+ d 1)))))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))
;;; alternativa con-acumulador
; Con un acumulador, los factores salen de mayor a menor (como en 3-7-al-reves)
; y se invierten al final. Invariante: el resultado son los factores de n
; desde d, al revés, delante de hallados.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: natural natural (lista-de natural) -> (lista-de natural)
(define (factores-invertidos-sobre n d hallados)
  (cond ((= n 1) hallados)
        ((= (remainder n d) 0)
         (factores-invertidos-sobre (quotient n d) d (cons d hallados)))
        (else (factores-invertidos-sobre n (+ d 1) hallados))))

; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (invertida-sobre (factores-invertidos-sobre n d '()) '()))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))
;;; pruebas
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))
(probar "315" (factores-primos 315) '(3 3 5 7))
(probar "un primo" (factores-primos 97) '(97))
(probar "el 2" (factores-primos 2) '(2))
(probar "el 1 no tiene factores" (factores-primos 1) '())
(probar "una potencia de 2" (factores-primos 1024) '(2 2 2 2 2 2 2 2 2 2))
(probar "360" (factores-primos 360) '(2 2 2 3 3 5))
(probar "dos primos grandes" (factores-primos 9991) '(97 103))
(probar "el producto es n" (producto (factores-primos 123456)) 123456)
(probar "desde un candidato" (factores-desde 35 5) '(5 7))
