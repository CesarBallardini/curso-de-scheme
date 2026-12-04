; fuentes: L99-P25, DP-1.3-7, DP-2.4-2, DP-2.4-3
;;; propuesto
; Cada función recibe una semilla y devuelve su resultado y la semilla que
; sigue, en un par.
; dado-de-pares: un número par al azar entre 2 y 12.
; dos-al-azar: la lista de dos números al azar entre 0 y tope - 1; el
; segundo sorteo usa la semilla que dejó el primero.
; permutacion-al-azar: los elementos de l en un orden al azar, con
; elegidos-al-azar (ejemplo de la sección), que ya está escrita.
; (car (dado-de-pares 2026)) ; ⇒ un par entre 2 y 12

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

; firma: semilla -> (par-de natural semilla)
(define (dado-de-pares semilla)
  ...)

; firma: natural semilla -> (par-de (lista natural natural) semilla)
(define (dos-al-azar tope semilla)
  ...)

; firma: (lista-de a) semilla -> (par-de (lista-de a) semilla)
(define (permutacion-al-azar l semilla)
  ...)
;;; solucion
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

; Seis pares posibles: 2, 4, ..., 12 son 2 + 2k con k de 0 a 5.
; firma: semilla -> (par-de natural semilla)
(define (dado-de-pares semilla)
  (let ((sorteo (aleatorio semilla 6)))
    (cons (+ 2 (* 2 (car sorteo))) (cdr sorteo))))

; firma: natural semilla -> (par-de (lista natural natural) semilla)
(define (dos-al-azar tope semilla)
  (let* ((primero (aleatorio semilla tope))
         (segundo (aleatorio (cdr primero) tope)))
    (cons (list (car primero) (car segundo)) (cdr segundo))))

; Una permutación es elegir todos los elementos, de a uno, al azar.
; firma: (lista-de a) semilla -> (par-de (lista-de a) semilla)
(define (permutacion-al-azar l semilla)
  (elegidos-al-azar l (length l) semilla))
;;; alternativa insertando
; Otra manera: cada elemento se inserta en una posición al azar de la
; permutación que se va armando. Invariante: hecha es una permutación de
; los elementos de la lista original que ya no están en l.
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

; firma: semilla -> (par-de natural semilla)
(define (dado-de-pares semilla)
  (let ((sorteo (aleatorio semilla 6)))
    (cons (+ 2 (* 2 (car sorteo))) (cdr sorteo))))

; firma: natural semilla -> (par-de (lista natural natural) semilla)
(define (dos-al-azar tope semilla)
  (let* ((primero (aleatorio semilla tope))
         (segundo (aleatorio (cdr primero) tope)))
    (cons (list (car primero) (car segundo)) (cdr segundo))))

; insertado-en: l con x en la posición k, contando desde 0.
; firma: a natural (lista-de a) -> (lista-de a)
(define (insertado-en x k l)
  (if (= k 0)
      (cons x l)
      (cons (car l) (insertado-en x (- k 1) (cdr l)))))

; firma: (lista-de a) semilla (lista-de a) -> (par-de (lista-de a) semilla)
(define (permutacion-sobre l semilla hecha)
  (if (null? l)
      (cons hecha semilla)
      (let ((sorteo (aleatorio semilla (+ 1 (length hecha)))))
        (permutacion-sobre (cdr l)
                           (cdr sorteo)
                           (insertado-en (car l) (car sorteo) hecha)))))

; firma: (lista-de a) semilla -> (par-de (lista-de a) semilla)
(define (permutacion-al-azar l semilla)
  (permutacion-sobre l semilla '()))
;;; pruebas
(define (pares-entre-2-y-12? semilla veces)
  (or (= veces 0)
      (let ((tirada (dado-de-pares semilla)))
        (and (even? (car tirada))
             (<= 2 (car tirada) 12)
             (pares-entre-2-y-12? (cdr tirada) (- veces 1))))))
(define letras '(a b c d e f g h))
(define (antes? x y)
  (string<? (symbol->string x) (symbol->string y)))
(probar "el dado da pares de 2 a 12" (pares-entre-2-y-12? 2026 50) #t)
(probar "el dado, la misma semilla" (dado-de-pares 9) (dado-de-pares 9))
(probar "dos números" (length (car (dos-al-azar 10 2026))) 2)
(probar "el primero con la semilla dada"
        (car (car (dos-al-azar 10 2026))) (car (aleatorio 2026 10)))
(probar "el segundo con la semilla siguiente"
        (car (cdr (car (dos-al-azar 10 2026))))
        (car (aleatorio (cdr (aleatorio 2026 10)) 10)))
(probar "es una permutación"
        (sort (car (permutacion-al-azar letras 2026)) antes?) letras)
(probar "otra semilla, también"
        (sort (car (permutacion-al-azar '(5 3 9 1 7) 41)) <) '(1 3 5 7 9))
(probar "la misma semilla, la misma permutación"
        (permutacion-al-azar letras 2026) (permutacion-al-azar letras 2026))
(probar "la vacía" (car (permutacion-al-azar '() 5)) '())
