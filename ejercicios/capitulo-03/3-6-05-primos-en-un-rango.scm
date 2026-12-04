; fuentes: L99-P39, UCO-P4-E6, NAV-12.9, FRBA08-G3-1.15, CS017-F07-Lab04
;;; propuesto
; primos-entre: los primos de m a n, en orden.
; primos-hasta: los primos de 2 a n.
; primalidades: cada número entre dos cotas, en una lista (k primo) o
; (k no-primo); las cotas pueden venir en cualquier orden, y la lista va
; siempre de menor a mayor.
; siguiente-primo: el primer primo mayor que n.
; primo?, del ejercicio 2-5-02, ya está escrita.
; (primos-entre 10 20) ; ⇒ (11 13 17 19)
; (primalidades 6 4) ; ⇒ ((4 no-primo) (5 primo) (6 no-primo))
; (siguiente-primo 13) ; ⇒ 17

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

; firma: natural natural -> (lista-de natural)
(define (primos-entre m n)
  ...)

; firma: natural -> (lista-de natural)
(define (primos-hasta n)
  ...)

; firma: natural natural -> (lista-de (lista natural simbolo))
(define (primalidades a b)
  ...)

; firma: natural -> natural
(define (siguiente-primo n)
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

; Generar y filtrar a la vez: el intervalo, salteando los que no son
; primos.
; firma: natural natural -> (lista-de natural)
(define (primos-entre m n)
  (cond ((> m n) '())
        ((primo? m) (cons m (primos-entre (+ m 1) n)))
        (else (primos-entre (+ m 1) n))))

; firma: natural -> (lista-de natural)
(define (primos-hasta n)
  (primos-entre 2 n))

; etiquetadas: de m a n, cada uno con su etiqueta.
; firma: natural natural -> (lista-de (lista natural simbolo))
(define (etiquetadas m n)
  (if (> m n)
      '()
      (cons (list m (if (primo? m) 'primo 'no-primo))
            (etiquetadas (+ m 1) n))))

; firma: natural natural -> (lista-de (lista natural simbolo))
(define (primalidades a b)
  (etiquetadas (min a b) (max a b)))

; firma: natural -> natural
(define (siguiente-primo n)
  (if (primo? (+ n 1))
      (+ n 1)
      (siguiente-primo (+ n 1))))
;;; alternativa con-intervalo
; primos-entre en dos pasos: generar el intervalo, y después filtrarlo
; con primos-de del ejercicio 3-2-19.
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

; firma: (lista-de natural) -> (lista-de natural)
(define (primos-de l)
  (cond ((null? l) '())
        ((primo? (car l)) (cons (car l) (primos-de (cdr l))))
        (else (primos-de (cdr l)))))

; firma: natural natural -> (lista-de natural)
(define (primos-entre m n)
  (primos-de (intervalo m n)))

; firma: natural -> (lista-de natural)
(define (primos-hasta n)
  (primos-entre 2 n))

; firma: (lista-de natural) -> (lista-de (lista natural simbolo))
(define (con-etiquetas l)
  (if (null? l)
      '()
      (cons (list (car l) (if (primo? (car l)) 'primo 'no-primo))
            (con-etiquetas (cdr l)))))

; firma: natural natural -> (lista-de (lista natural simbolo))
(define (primalidades a b)
  (con-etiquetas (intervalo (min a b) (max a b))))

; firma: natural -> natural
(define (siguiente-primo n)
  (if (primo? (+ n 1))
      (+ n 1)
      (siguiente-primo (+ n 1))))
;;; pruebas
(probar "entre 10 y 20" (primos-entre 10 20) '(11 13 17 19))
(probar "con las cotas primas" (primos-entre 7 13) '(7 11 13))
(probar "ninguno" (primos-entre 24 28) '())
(probar "hasta 20" (primos-hasta 20) '(2 3 5 7 11 13 17 19))
(probar "hasta 1" (primos-hasta 1) '())
(probar "etiquetas" (primalidades 4 6) '((4 no-primo) (5 primo) (6 no-primo)))
(probar "cotas al revés" (primalidades 6 4) '((4 no-primo) (5 primo) (6 no-primo)))
(probar "el 1 y el 2" (primalidades 1 2) '((1 no-primo) (2 primo)))
(probar "siguiente de 13" (siguiente-primo 13) 17)
(probar "siguiente de 1" (siguiente-primo 1) 2)
(probar "siguiente de 89" (siguiente-primo 89) 97)
