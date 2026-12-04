; fuentes: CA-12.21
;;; propuesto
; en-lineas: las palabras de l repartidas en líneas, según la lista de
; cantidades: la primera línea lleva tantas palabras como dice la primera
; cantidad, y así. Precondición: las cantidades suman el largo de l.
; partida-en-dos, del ejercicio 3-3-06, ya está escrita.
; (en-lineas '(el mate esta listo y caliente) '(2 3 1)) ; ⇒ ((el mate) (esta listo y) (caliente))

; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) (lista-de numero) -> (lista-de (lista-de a))
(define (en-lineas l cantidades)
  ...)
;;; solucion
; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) (lista-de numero) -> (lista-de (lista-de a))
(define (en-lineas l cantidades)
  (if (null? cantidades)
      '()
      (let ((partes (partida-en-dos l (car cantidades))))
        (cons (car partes) (en-lineas (cdr partes) (cdr cantidades))))))
;;; pruebas
(probar "tres líneas"
        (en-lineas '(el mate esta listo y caliente) '(2 3 1))
        '((el mate) (esta listo y) (caliente)))
(probar "una sola línea" (en-lineas '(a b c) '(3)) '((a b c)))
(probar "una palabra por línea" (en-lineas '(a b c) '(1 1 1)) '((a) (b) (c)))
(probar "una línea vacía en el medio" (en-lineas '(a b c) '(1 0 2)) '((a) () (b c)))
(probar "sin palabras ni líneas" (en-lineas '() '()) '())
(probar "juntar las líneas devuelve las palabras"
        (apply append (en-lineas '(1 2 3 4 5 6 7) '(3 2 2)))
        '(1 2 3 4 5 6 7))
