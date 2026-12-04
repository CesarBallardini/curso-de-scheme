; fuentes: UVA-TB-4, PF-1..7
;;; propuesto
; factoriales: la lista de los factoriales de 0, 1, ..., n.
; factoriales-de-pares: los factoriales de los pares menores que n:
; 0!, 2!, 4!, ...
; factorial, de la sección 1.8, ya está escrita.
; (factoriales 4) ; ⇒ (1 1 2 6 24)
; (factoriales-de-pares 7) ; ⇒ (1 2 24 720)

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural -> (lista-de natural)
(define (factoriales n)
  ...)

; firma: natural -> (lista-de natural)
(define (factoriales-de-pares n)
  ...)
;;; solucion
; Primero, llamando a factorial para cada k.
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> (lista-de natural)
(define (factoriales-desde k n)
  (if (> k n)
      '()
      (cons (factorial k) (factoriales-desde (+ k 1) n))))

; firma: natural -> (lista-de natural)
(define (factoriales n)
  (factoriales-desde 0 n))

; firma: natural natural -> (lista-de natural)
(define (factoriales-de-pares-desde k n)
  (if (>= k n)
      '()
      (cons (factorial k) (factoriales-de-pares-desde (+ k 2) n))))

; firma: natural -> (lista-de natural)
(define (factoriales-de-pares n)
  (factoriales-de-pares-desde 0 n))
;;; alternativa llevando-el-anterior
; El factorial de k + 1 es el de k por k + 1: cada llamada recibe el
; factorial de su k ya calculado, y lo pasa multiplicado a la siguiente.
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; f es el factorial de k.
; firma: natural natural natural -> (lista-de natural)
(define (factoriales-desde k f n)
  (if (> k n)
      '()
      (cons f (factoriales-desde (+ k 1) (* f (+ k 1)) n))))

; firma: natural -> (lista-de natural)
(define (factoriales n)
  (factoriales-desde 0 1 n))

; De k! a (k + 2)! se multiplica por k + 1 y por k + 2.
; firma: natural natural natural -> (lista-de natural)
(define (factoriales-de-pares-desde k f n)
  (if (>= k n)
      '()
      (cons f (factoriales-de-pares-desde (+ k 2) (* f (+ k 1) (+ k 2)) n))))

; firma: natural -> (lista-de natural)
(define (factoriales-de-pares n)
  (factoriales-de-pares-desde 0 1 n))
;;; pruebas
(probar "hasta 4" (factoriales 4) '(1 1 2 6 24))
(probar "hasta 0" (factoriales 0) '(1))
(probar "el último de 10" (car (reverse (factoriales 10))) 3628800)
(probar "largo" (length (factoriales 20)) 21)
(probar "pares menores que 7" (factoriales-de-pares 7) '(1 2 24 720))
(probar "pares menores que 6" (factoriales-de-pares 6) '(1 2 24))
(probar "pares menores que 0" (factoriales-de-pares 0) '())
