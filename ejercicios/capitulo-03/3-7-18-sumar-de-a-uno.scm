; fuentes: HtDP2e-ej-501, DP-5.2-14
;;; propuesto
; sumado-de-a-uno: x más el natural n, sin sumar n de una vez: se suma 1, n
; veces. n es el contador, que baja hasta 0, y x es el acumulador. La
; llamada recursiva tiene que estar en posición de cola.
; Invariante: n + x vale lo mismo en todas las llamadas.
; sumadas-sobre: las sumas posición a posición de dos listas del mismo
; largo, al revés, delante de hechas.
; sumadas: las sumas posición a posición, en orden, con sumadas-sobre e
; invertida, que ya está escrita.
; (sumado-de-a-uno 3 2.5) ; ⇒ 5.5
; (sumadas '(1 2 3) '(10 20 30)) ; ⇒ (11 22 33)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: natural numero -> numero
(define (sumado-de-a-uno n x)
  ...)

; firma: (lista-de numero) (lista-de numero) (lista-de numero)
;        -> (lista-de numero)
(define (sumadas-sobre l1 l2 hechas)
  ...)

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (sumadas l1 l2)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; Invariante: n + x vale lo mismo en todas las llamadas.
; firma: natural numero -> numero
(define (sumado-de-a-uno n x)
  (if (= n 0)
      x
      (sumado-de-a-uno (- n 1) (+ x 1))))

; Invariante: el resultado es hechas, al revés, seguida de las sumas de
; lo que queda de l1 y l2.
; firma: (lista-de numero) (lista-de numero) (lista-de numero)
;        -> (lista-de numero)
(define (sumadas-sobre l1 l2 hechas)
  (if (null? l1)
      (invertida hechas)
      (sumadas-sobre (cdr l1) (cdr l2) (cons (+ (car l1) (car l2)) hechas))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (sumadas l1 l2)
  (sumadas-sobre l1 l2 '()))
;;; pruebas
(probar "tres veces uno" (sumado-de-a-uno 3 2.5) 5.5)
(probar "cero veces" (sumado-de-a-uno 0 7) 7)
(probar "con un racional" (sumado-de-a-uno 4 1/2) 9/2)
(probar "un contador grande" (sumado-de-a-uno 100000 -100000) 0)
(probar "sumadas" (sumadas '(1 2 3) '(10 20 30)) '(11 22 33))
(probar "sumadas de vacías" (sumadas '() '()) '())
(probar "sumadas de uno" (sumadas '(5) '(-5)) '(0))
(probar "sumadas-sobre invierte las hechas" (sumadas-sobre '(1) '(1) '(9 8)) '(8 9 2))
