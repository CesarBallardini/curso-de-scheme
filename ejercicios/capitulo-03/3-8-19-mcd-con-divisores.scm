; fuentes: HtDP2e-ej-444
;;; propuesto
; mcd-por-divisores: el máximo común divisor de dos naturales mayores que
; 0, como el mayor de los divisores comunes: el máximo de la intersección
; de sus listas de divisores.
; divisores (3-6-08), interseccion (de la sección) y maximo (3.4) ya
; están escritas.
; (mcd-por-divisores 84 36) ; ⇒ 12

; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: natural natural -> natural
(define (mcd-por-divisores a b)
  ...)
;;; solucion
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; La intersección nunca es vacía: 1 divide a los dos.
; firma: natural natural -> natural
(define (mcd-por-divisores a b)
  (maximo (interseccion (divisores a) (divisores b))))
;;; alternativa el-ultimo
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; divisores da una lista creciente, y la intersección conserva el orden
; de la primera: el mayor común es el último.
; firma: natural natural -> natural
(define (mcd-por-divisores a b)
  (ultimo (interseccion (divisores a) (divisores b))))
;;; pruebas
(probar "84 y 36" (mcd-por-divisores 84 36) 12)
(probar "coprimos" (mcd-por-divisores 35 18) 1)
(probar "uno divide al otro" (mcd-por-divisores 15 45) 15)
(probar "iguales" (mcd-por-divisores 28 28) 28)
(probar "con el uno" (mcd-por-divisores 1 50) 1)
(probar "como gcd" (mcd-por-divisores 120 252) (gcd 120 252))
