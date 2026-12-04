; fuentes: NAV-9.9, DP-3.2-1, DP-5.2-7
;;; propuesto
; suma-de-pares: la suma de los números pares de una lista de enteros, en
; un solo recorrido y sin armar la lista de los pares.
; (suma-de-pares '(3 8 5 2 10)) ; ⇒ 20

; firma: (lista-de numero) -> numero
(define (suma-de-pares l)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (suma-de-pares l)
  (cond ((null? l) 0)
        ((even? (car l)) (+ (car l) (suma-de-pares (cdr l))))
        (else (suma-de-pares (cdr l)))))
;;; alternativa sumando-cero
; Un impar suma 0, el neutro: la suma siempre se hace.
; firma: (lista-de numero) -> numero
(define (suma-de-pares l)
  (if (null? l)
      0
      (+ (if (even? (car l)) (car l) 0)
         (suma-de-pares (cdr l)))))
;;; pruebas
(probar "tres pares" (suma-de-pares '(3 8 5 2 10)) 20)
(probar "ningún par" (suma-de-pares '(1 3 5)) 0)
(probar "la vacía" (suma-de-pares '()) 0)
(probar "el cero es par" (suma-de-pares '(0 7)) 0)
(probar "negativos" (suma-de-pares '(-4 3 6)) 2)
(probar "todos pares" (suma-de-pares '(2 4 6)) 12)
