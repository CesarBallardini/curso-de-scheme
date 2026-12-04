; fuentes: CA-7.44, ML-3.32
;;; propuesto
; largo, ultimo-con-largo y suma-con-largo ya están escritas. Las dos
; últimas preguntan el largo de lo que queda en cada paso.
; Contar cuántos cdr hace cada una, con una función gemela que tiene los
; mismos casos: cdr-de-largo, cdr-de-ultimo-con-largo y
; cdr-de-suma-con-largo. Cada (cdr l) que se evalúa es un paso, también
; los que hace largo por dentro.
; Después, escribir ultimo, que da el último elemento sin preguntar el
; largo (el resto es vacío cuando (null? (cdr l))), y su cuenta,
; cdr-de-ultimo.
; (cdr-de-largo '(a b c)) ; ⇒ 3
; (cdr-de-ultimo-con-largo '(a b c)) ; ⇒ 8

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo-con-largo l)
  (if (= (largo l) 1)
      (car l)
      (ultimo-con-largo (cdr l))))

; firma: (lista-de numero) -> numero
(define (suma-con-largo l)
  (if (= (largo l) 0)
      0
      (+ (car l) (suma-con-largo (cdr l)))))

; firma: (lista-de a) -> natural
(define (cdr-de-largo l)
  ...)

; firma: (lista-no-vacia-de a) -> natural
(define (cdr-de-ultimo-con-largo l)
  ...)

; firma: (lista-de numero) -> natural
(define (cdr-de-suma-con-largo l)
  ...)

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  ...)

; firma: (lista-no-vacia-de a) -> natural
(define (cdr-de-ultimo l)
  ...)
;;; solucion
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo-con-largo l)
  (if (= (largo l) 1)
      (car l)
      (ultimo-con-largo (cdr l))))

; firma: (lista-de numero) -> numero
(define (suma-con-largo l)
  (if (= (largo l) 0)
      0
      (+ (car l) (suma-con-largo (cdr l)))))

; Un cdr por elemento: n.
; firma: (lista-de a) -> natural
(define (cdr-de-largo l)
  (if (null? l)
      0
      (+ 1 (cdr-de-largo (cdr l)))))

; Cada paso cuenta los cdr de su largo; si sigue, uno más para pasar al
; resto, y los del resto.
; firma: (lista-no-vacia-de a) -> natural
(define (cdr-de-ultimo-con-largo l)
  (if (= (largo l) 1)
      (cdr-de-largo l)
      (+ (cdr-de-largo l) 1 (cdr-de-ultimo-con-largo (cdr l)))))

; firma: (lista-de numero) -> natural
(define (cdr-de-suma-con-largo l)
  (if (= (largo l) 0)
      (cdr-de-largo l)
      (+ (cdr-de-largo l) 1 (cdr-de-suma-con-largo (cdr l)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; La pregunta (null? (cdr l)) ya es un cdr; si sigue, otro para pasar al
; resto: dos por paso, y uno en el último.
; firma: (lista-no-vacia-de a) -> natural
(define (cdr-de-ultimo l)
  (if (null? (cdr l))
      1
      (+ 2 (cdr-de-ultimo (cdr l)))))
;;; alternativa casos-con-null
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo-con-largo l)
  (if (= (largo l) 1)
      (car l)
      (ultimo-con-largo (cdr l))))

; firma: (lista-de numero) -> numero
(define (suma-con-largo l)
  (if (= (largo l) 0)
      0
      (+ (car l) (suma-con-largo (cdr l)))))

; firma: (lista-de a) -> natural
(define (cdr-de-largo l)
  (if (null? l)
      0
      (+ 1 (cdr-de-largo (cdr l)))))

; Los mismos casos, distinguidos sin preguntar el largo: (= (largo l) 1)
; es lo mismo que (null? (cdr l)) en una lista no vacía. La cuenta no
; repite el trabajo que mide.
; firma: (lista-no-vacia-de a) -> natural
(define (cdr-de-ultimo-con-largo l)
  (if (null? (cdr l))
      (cdr-de-largo l)
      (+ (cdr-de-largo l) 1 (cdr-de-ultimo-con-largo (cdr l)))))

; (= (largo l) 0) es (null? l).
; firma: (lista-de numero) -> natural
(define (cdr-de-suma-con-largo l)
  (if (null? l)
      0
      (+ (cdr-de-largo l) 1 (cdr-de-suma-con-largo (cdr l)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de a) -> natural
(define (cdr-de-ultimo l)
  (if (null? (cdr l))
      1
      (+ 2 (cdr-de-ultimo (cdr l)))))
;;; pruebas
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define largos '(1 2 3 10 50))

(probar "largo: uno por elemento"
        (map (lambda (n) (cdr-de-largo (intervalo 1 n))) '(0 1 5 100))
        '(0 1 5 100))
(probar "ultimo-con-largo de tres" (cdr-de-ultimo-con-largo '(a b c)) 8)
(probar "ultimo-con-largo de uno" (cdr-de-ultimo-con-largo '(a)) 1)
(probar "ultimo-con-largo: n(n + 1)/2 + n - 1"
        (map (lambda (n) (cdr-de-ultimo-con-largo (intervalo 1 n))) largos)
        (map (lambda (n) (+ (/ (* n (+ n 1)) 2) n -1)) largos))
(probar "suma-con-largo de la vacía" (cdr-de-suma-con-largo '()) 0)
(probar "suma-con-largo de dos" (cdr-de-suma-con-largo '(4 6)) 5)
(probar "suma-con-largo: n(n + 3)/2"
        (map (lambda (n) (cdr-de-suma-con-largo (intervalo 1 n))) largos)
        (map (lambda (n) (/ (* n (+ n 3)) 2)) largos))
(probar "ultimo" (ultimo '(a b c)) 'c)
(probar "ultimo de uno" (ultimo '(7)) 7)
(probar "ultimo como ultimo-con-largo"
        (ultimo (intervalo 1 50))
        (ultimo-con-largo (intervalo 1 50)))
(probar "cdr de ultimo: 2n - 1"
        (map (lambda (n) (cdr-de-ultimo (intervalo 1 n))) largos)
        (map (lambda (n) (- (* 2 n) 1)) largos))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Los cdr de (largo l), según el largo de l." ; ⇒ lineal
; Uno por elemento.
"Los cdr de (ultimo-con-largo l), según el largo de l." ; ⇒ cuadrático
; Pregunta el largo de n, n − 1, ..., 1 elementos: n(n + 1)/2, más n − 1 para avanzar.
"Los cdr de (suma-con-largo l), según el largo de l." ; ⇒ cuadrático
; Lo mismo, hasta la lista vacía: n(n + 3)/2.
"Los cdr de (ultimo l), según el largo de l." ; ⇒ lineal
; Dos por paso: 2n − 1. El doble de cdr que largo, pero lineal.
