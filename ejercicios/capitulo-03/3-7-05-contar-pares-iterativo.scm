; fuentes: 61A-F1.P2
;;; propuesto
; cantidad-de-pares: cuántos números pares hay en l, con un proceso
; iterativo. Completar los cuatro huecos de cantidad-de-pares-desde, que
; lleva en n los pares ya contados.
; Invariante: (cantidad-de-pares-desde l n) = n + los pares de l
; (cantidad-de-pares '(3 8 5 2 10)) ; ⇒ 3

; firma: (lista-de entero) natural -> natural
(define (cantidad-de-pares-desde l n)
  (cond ((null? l) ...)
        ((even? (car l)) (cantidad-de-pares-desde (cdr l) ...))
        (else (cantidad-de-pares-desde ... ...))))

; firma: (lista-de entero) -> natural
(define (cantidad-de-pares l)
  (cantidad-de-pares-desde l ...))
;;; solucion
; Invariante: (cantidad-de-pares-desde l n) = n + los pares de l
; firma: (lista-de entero) natural -> natural
(define (cantidad-de-pares-desde l n)
  (cond ((null? l) n)
        ((even? (car l)) (cantidad-de-pares-desde (cdr l) (+ n 1)))
        (else (cantidad-de-pares-desde (cdr l) n))))

; firma: (lista-de entero) -> natural
(define (cantidad-de-pares l)
  (cantidad-de-pares-desde l 0))
;;; alternativa con-let-con-nombre
; firma: (lista-de entero) natural -> natural
(define (cantidad-de-pares-desde l n)
  (cond ((null? l) n)
        ((even? (car l)) (cantidad-de-pares-desde (cdr l) (+ n 1)))
        (else (cantidad-de-pares-desde (cdr l) n))))

; firma: (lista-de entero) -> natural
(define (cantidad-de-pares l)
  (let contar ((resto l) (n 0))
    (cond ((null? resto) n)
          ((even? (car resto)) (contar (cdr resto) (+ n 1)))
          (else (contar (cdr resto) n)))))
;;; pruebas
(define (desde-uno-sobre k hechos)
  (if (= k 0)
      hechos
      (desde-uno-sobre (- k 1) (cons k hechos))))
(probar "tres pares" (cantidad-de-pares '(3 8 5 2 10)) 3)
(probar "ninguno" (cantidad-de-pares '(1 3 5)) 0)
(probar "la vacía" (cantidad-de-pares '()) 0)
(probar "con negativos y el cero" (cantidad-de-pares '(-2 0 7)) 2)
(probar "el auxiliar suma n" (cantidad-de-pares-desde '(2 4) 5) 7)
(probar "cien mil números" (cantidad-de-pares (desde-uno-sobre 100000 '())) 50000)
