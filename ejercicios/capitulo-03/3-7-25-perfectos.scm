; fuentes: CA-ej-numeros-perfectos, CA-3.6, 61A-H3.2
;;; propuesto
; Un natural es perfecto si es igual a la suma de sus divisores propios,
; los que son menores que él: 6 = 1 + 2 + 3.
; divide?: si d divide a n, con remainder.
; suma-de-divisores-desde: s más la suma de los divisores de n que están
; entre d y n - 1. La llamada recursiva tiene que estar en posición de
; cola. Invariante: s es la suma de los divisores de n menores que d.
; suma-de-divisores-propios: la suma de los divisores de n menores que n,
; para n mayor que 0.
; perfecto?: si n es perfecto.
; clase-de-numero: deficiente si la suma de sus divisores propios es menor
; que n, perfecto si es igual, abundante si es mayor. Con un let, para
; calcular la suma una sola vez.
; siguiente-perfecto: el primer perfecto mayor que n.
; (suma-de-divisores-propios 12) ; ⇒ 16
; (siguiente-perfecto 6) ; ⇒ 28

; firma: natural natural -> booleano
(define (divide? d n)
  ...)

; firma: natural natural natural -> natural
(define (suma-de-divisores-desde n d s)
  ...)

; firma: natural -> natural
(define (suma-de-divisores-propios n)
  ...)

; firma: natural -> booleano
(define (perfecto? n)
  ...)

; firma: natural -> simbolo
(define (clase-de-numero n)
  ...)

; firma: natural -> natural
(define (siguiente-perfecto n)
  ...)
;;; solucion
; firma: natural natural -> booleano
(define (divide? d n)
  (= (remainder n d) 0))

; Invariante: s es la suma de los divisores de n menores que d.
; firma: natural natural natural -> natural
(define (suma-de-divisores-desde n d s)
  (cond ((>= d n) s)
        ((divide? d n) (suma-de-divisores-desde n (+ d 1) (+ s d)))
        (else (suma-de-divisores-desde n (+ d 1) s))))

; firma: natural -> natural
(define (suma-de-divisores-propios n)
  (suma-de-divisores-desde n 1 0))

; firma: natural -> booleano
(define (perfecto? n)
  (= (suma-de-divisores-propios n) n))

; firma: natural -> simbolo
(define (clase-de-numero n)
  (let ((s (suma-de-divisores-propios n)))
    (cond ((< s n) 'deficiente)
          ((= s n) 'perfecto)
          (else 'abundante))))

; firma: natural -> natural
(define (siguiente-perfecto n)
  (if (perfecto? (+ n 1))
      (+ n 1)
      (siguiente-perfecto (+ n 1))))
;;; alternativa hasta-la-raiz
; Los divisores vienen de a pares: si d divide a n, n / d también. Basta
; con probar los d cuyo cuadrado no pasa de n, y sumar los dos; si d · d
; es n, d se suma una sola vez. El 1 se suma de entrada (para n mayor que
; 1), y n, que es su pareja, no, porque no es propio.
; firma: natural natural -> booleano
(define (divide? d n)
  (= (remainder n d) 0))

; Invariante: s es la suma de los divisores propios de n que son menores
; que d o mayores que n / d.
; firma: natural natural natural -> natural
(define (suma-de-divisores-desde n d s)
  (cond ((> (* d d) n) s)
        ((= (* d d) n) (+ s d))
        ((divide? d n) (suma-de-divisores-desde n (+ d 1) (+ s d (quotient n d))))
        (else (suma-de-divisores-desde n (+ d 1) s))))

; firma: natural -> natural
(define (suma-de-divisores-propios n)
  (if (= n 1)
      0
      (suma-de-divisores-desde n 2 1)))

; firma: natural -> booleano
(define (perfecto? n)
  (= (suma-de-divisores-propios n) n))

; firma: natural -> simbolo
(define (clase-de-numero n)
  (let ((s (suma-de-divisores-propios n)))
    (cond ((< s n) 'deficiente)
          ((= s n) 'perfecto)
          (else 'abundante))))

; firma: natural -> natural
(define (siguiente-perfecto n)
  (if (perfecto? (+ n 1))
      (+ n 1)
      (siguiente-perfecto (+ n 1))))
;;; alternativa con-divisores
; Con divisores, del ejercicio 3-6-08: la lista de todos los divisores de n,
; sumada, menos n mismo.
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: (lista-de numero) numero -> numero
(define (suma-desde l s)
  (if (null? l)
      s
      (suma-desde (cdr l) (+ s (car l)))))

; firma: natural natural -> booleano
(define (divide? d n)
  (= (remainder n d) 0))

; firma: natural -> natural
(define (suma-de-divisores-propios n)
  (- (suma-desde (divisores n) 0) n))

; firma: natural -> booleano
(define (perfecto? n)
  (= (suma-de-divisores-propios n) n))

; firma: natural -> simbolo
(define (clase-de-numero n)
  (let ((s (suma-de-divisores-propios n)))
    (cond ((< s n) 'deficiente)
          ((= s n) 'perfecto)
          (else 'abundante))))

; firma: natural -> natural
(define (siguiente-perfecto n)
  (if (perfecto? (+ n 1))
      (+ n 1)
      (siguiente-perfecto (+ n 1))))
;;; pruebas
(probar "divide" (divide? 3 12) #t)
(probar "no divide" (divide? 5 12) #f)
(probar "suma de 12" (suma-de-divisores-propios 12) 16)
(probar "suma de un primo" (suma-de-divisores-propios 13) 1)
(probar "suma de un cuadrado" (suma-de-divisores-propios 49) 8)
(probar "suma de 36" (suma-de-divisores-propios 36) 55)
(probar "suma de 1" (suma-de-divisores-propios 1) 0)
(probar "220 y 284 son amigos" (suma-de-divisores-propios 220) 284)
(probar "6 es perfecto" (perfecto? 6) #t)
(probar "28 es perfecto" (perfecto? 28) #t)
(probar "12 no es perfecto" (perfecto? 12) #f)
(probar "1 no es perfecto" (perfecto? 1) #f)
(probar "deficiente" (clase-de-numero 10) 'deficiente)
(probar "perfecto" (clase-de-numero 496) 'perfecto)
(probar "abundante" (clase-de-numero 12) 'abundante)
(probar "el primer perfecto" (siguiente-perfecto 1) 6)
(probar "después de 6" (siguiente-perfecto 6) 28)
(probar "después de 28" (siguiente-perfecto 28) 496)
