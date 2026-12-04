; fuentes: L99-P40
;;; propuesto
; La conjetura de Goldbach dice que todo número par mayor que 2 es la suma
; de dos primos. Nadie la demostró, pero vale para todos los pares que se
; probaron.
; goldbach: para un par n mayor que 2, la lista (p q) de dos primos que
; suman n, con el menor p posible: se prueba p = 2, 3, 4, ... hasta que p y
; n - p sean primos.
; primo?, del ejercicio 2-5-02, ya está escrita.
; (goldbach 28) ; ⇒ (5 23)

; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: natural -> (lista natural natural)
(define (goldbach n)
  ...)
;;; solucion
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; goldbach-desde: la primera composición (p q) con p desde el p dado.
; firma: natural natural -> (lista natural natural)
(define (goldbach-desde p n)
  (if (and (primo? p) (primo? (- n p)))
      (list p (- n p))
      (goldbach-desde (+ p 1) n)))

; firma: natural -> (lista natural natural)
(define (goldbach n)
  (goldbach-desde 2 n))
;;; alternativa con-intervalo
; Los candidatos se generan primero, con intervalo, de 2 a la mitad de n
; (si p pasa la mitad, n - p es menor que p y ya se probó). Después se
; busca el primero que sirve.
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; primera-composicion: la primera (p q) con p tomado de candidatos.
; firma: (lista-de natural) natural -> (lista natural natural)
(define (primera-composicion candidatos n)
  (cond ((null? candidatos) #f)
        ((and (primo? (car candidatos)) (primo? (- n (car candidatos))))
         (list (car candidatos) (- n (car candidatos))))
        (else (primera-composicion (cdr candidatos) n))))

; firma: natural -> (lista natural natural)
(define (goldbach n)
  (primera-composicion (intervalo 2 (quotient n 2)) n))
;;; pruebas
(probar "28" (goldbach 28) '(5 23))
(probar "el menor par" (goldbach 4) '(2 2))
(probar "100" (goldbach 100) '(3 97))
(probar "64" (goldbach 64) '(3 61))
(probar "dos primos iguales" (goldbach 10) '(3 7))
(probar "992" (goldbach 992) '(73 919))
(probar "suman n" (apply + (goldbach 1000)) 1000)
