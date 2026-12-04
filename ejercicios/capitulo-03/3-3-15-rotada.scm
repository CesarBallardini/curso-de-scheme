; fuentes: L99-P19, ML-3.71, FRSF-tp3-2C2025-A-1, FRSF-guia2-ej28
;;; propuesto
; Para calentar, sin escribir ninguna recursión nueva, con las funciones que
; ya están escritas:
; rotada-a-la-izquierda: la lista no vacía l con su primero pasado al final.
; rotada-a-la-derecha: la lista no vacía l con su último pasado adelante.
; Después, rotada: l rotada n lugares a la izquierda; si n es negativo, a la
; derecha. Con partida-en-dos, del ejercicio 3-3-06. n puede ser mayor que
; el largo: rotar tantos lugares como elementos deja la lista igual.
; (rotada-a-la-izquierda '(a b c d)) ; ⇒ (b c d a)
; (rotada-a-la-derecha '(a b c d)) ; ⇒ (d a b c)
; (rotada '(a b c d e f g h) 3) ; ⇒ (d e f g h a b c)
; (rotada '(a b c d e f g h) -2) ; ⇒ (g h a b c d e f)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) -> (lista-de a)
(define (rotada-a-la-izquierda l)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (rotada-a-la-derecha l)
  ...)

; firma: (lista-de a) numero -> (lista-de a)
(define (rotada l n)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) -> (lista-de a)
(define (rotada-a-la-izquierda l)
  (concatenada (cdr l) (list (car l))))

; firma: (lista-de a) -> (lista-de a)
(define (rotada-a-la-derecha l)
  (cons (ultimo l) (sin-ultimo l)))

; firma: (lista-de a) numero -> (lista-de a)
(define (rotada l n)
  (if (null? l)
      '()
      (let ((partes (partida-en-dos l (modulo n (length l)))))
        (concatenada (cdr partes) (car partes)))))
;;; pruebas
(probar "a la izquierda" (rotada-a-la-izquierda '(a b c d)) '(b c d a))
(probar "a la derecha" (rotada-a-la-derecha '(a b c d)) '(d a b c))
(probar "un elemento, a la izquierda" (rotada-a-la-izquierda '(a)) '(a))
(probar "una deshace la otra"
        (rotada-a-la-derecha (rotada-a-la-izquierda '(1 2 3 4 5)))
        '(1 2 3 4 5))
(probar "tres a la izquierda" (rotada '(a b c d e f g h) 3) '(d e f g h a b c))
(probar "dos a la derecha" (rotada '(a b c d e f g h) -2) '(g h a b c d e f))
(probar "cero" (rotada '(a b c) 0) '(a b c))
(probar "tantos como el largo" (rotada '(a b c) 3) '(a b c))
(probar "más que el largo" (rotada '(a b c) 4) '(b c a))
(probar "uno es rotar a la izquierda"
        (rotada '(1 2 3 4) 1)
        (rotada-a-la-izquierda '(1 2 3 4)))
(probar "la vacía" (rotada '() 5) '())
