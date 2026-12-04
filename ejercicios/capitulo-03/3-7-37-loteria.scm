; fuentes: L99-P24, HtDP2e-ej-432, HtDP2e-ej-436
;;; propuesto
; loteria: n números distintos entre 1 y m, sorteados con la semilla dada,
; y la semilla que sigue, como el par (lista . semilla). Se arma con
; intervalo y elegidos-al-azar (ejemplos de la sección), que ya están
; escritas.
; otra-posicion: una posición al azar entre 0 y m - 1 que no sea actual, y
; la semilla que sigue: se sortea, y si sale actual, se vuelve a sortear
; con la semilla nueva. m es al menos 2.
; (length (car (loteria 6 45 2026))) ; ⇒ 6

; firma: entero entero (lista-de entero) -> (lista-de entero)
(define (intervalo-sobre m n hechos)
  (if (> m n)
      hechos
      (intervalo-sobre m (- n 1) (cons n hechos))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (intervalo-sobre m n '()))

; firma: (lista-de a) natural -> a
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))

; firma: (lista-de a) natural -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (= k 1)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))

; firma: (lista-de a) natural semilla (lista-de a)
;        -> (par-de (lista-de a) semilla)
(define (elegidos-sobre l n semilla elegidos)
  (if (= n 0)
      (cons elegidos semilla)
      (let* ((sorteo (aleatorio semilla (length l)))
             (k (+ 1 (car sorteo))))
        (elegidos-sobre (sin-el-k-esimo l k)
                        (- n 1)
                        (cdr sorteo)
                        (cons (k-esimo l k) elegidos)))))

; firma: (lista-de a) natural semilla -> (par-de (lista-de a) semilla)
(define (elegidos-al-azar l n semilla)
  (elegidos-sobre l n semilla '()))

; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (loteria n m semilla)
  ...)

; firma: natural natural semilla -> (par-de natural semilla)
(define (otra-posicion actual m semilla)
  ...)
;;; solucion
; firma: entero entero (lista-de entero) -> (lista-de entero)
(define (intervalo-sobre m n hechos)
  (if (> m n)
      hechos
      (intervalo-sobre m (- n 1) (cons n hechos))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (intervalo-sobre m n '()))

; firma: (lista-de a) natural -> a
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))

; firma: (lista-de a) natural -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (= k 1)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))

; firma: (lista-de a) natural semilla (lista-de a)
;        -> (par-de (lista-de a) semilla)
(define (elegidos-sobre l n semilla elegidos)
  (if (= n 0)
      (cons elegidos semilla)
      (let* ((sorteo (aleatorio semilla (length l)))
             (k (+ 1 (car sorteo))))
        (elegidos-sobre (sin-el-k-esimo l k)
                        (- n 1)
                        (cdr sorteo)
                        (cons (k-esimo l k) elegidos)))))

; firma: (lista-de a) natural semilla -> (par-de (lista-de a) semilla)
(define (elegidos-al-azar l n semilla)
  (elegidos-sobre l n semilla '()))

; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (loteria n m semilla)
  (elegidos-al-azar (intervalo 1 m) n semilla))

; La llamada recursiva recibe la semilla nueva: con la misma, el sorteo
; daría otra vez actual, y no terminaría.
; firma: natural natural semilla -> (par-de natural semilla)
(define (otra-posicion actual m semilla)
  (let ((sorteo (aleatorio semilla m)))
    (if (= (car sorteo) actual)
        (otra-posicion actual m (cdr sorteo))
        sorteo)))
;;; pruebas
(define (todos-entre? l menor mayor)
  (or (null? l)
      (and (<= menor (car l) mayor)
           (todos-entre? (cdr l) menor mayor))))
(define (sin-repetidos? l)
  (or (null? l)
      (and (not (member (car l) (cdr l)))
           (sin-repetidos? (cdr l)))))
(define sorteo (loteria 6 45 2026))
(probar "seis números" (length (car sorteo)) 6)
(probar "entre 1 y 45" (todos-entre? (car sorteo) 1 45) #t)
(probar "distintos" (sin-repetidos? (car sorteo)) #t)
(probar "la misma semilla, el mismo sorteo" (loteria 6 45 2026) sorteo)
(probar "todos los números" (sort (car (loteria 5 5 7)) <) '(1 2 3 4 5))
(probar "ninguno" (car (loteria 0 10 7)) '())
(probar "como elegidos-al-azar" (loteria 3 9 99) (elegidos-al-azar '(1 2 3 4 5 6 7 8 9) 3 99))
(probar "otra posición, distinta" (= (car (otra-posicion 2 4 2026)) 2) #f)
(probar "otra posición, en rango" (< (car (otra-posicion 2 4 2026)) 4) #t)
(probar "con dos posiciones" (car (otra-posicion 0 2 31)) 1)
(probar "con dos posiciones, al revés" (car (otra-posicion 1 2 31)) 0)
(probar "otra posición, la misma semilla" (otra-posicion 5 10 77) (otra-posicion 5 10 77))
