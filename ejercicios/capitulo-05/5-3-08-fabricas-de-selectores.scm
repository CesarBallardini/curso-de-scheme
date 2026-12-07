; fuentes: 61A-F1.P1, PY-sp21-ep07.get-slicer
;;; propuesto
; A. selector-de-posicion: recibe n y devuelve la función que, de una
;    lista, da su elemento de la posición n, contando desde 0, como
;    list-ref. Precondición: la lista tiene más de n elementos.
; B. cortador: recibe dos posiciones, desde y hasta, y devuelve la
;    función que, de una lista, da sus elementos de la posición desde a
;    la posición hasta, las dos incluidas, contando desde 1, como tramo
;    del ejercicio 3-3-14. Si desde es mayor que hasta, la vacía; si
;    hasta pasa el largo, hasta el final. Precondición: desde >= 1.
;    primeros y sin-los-primeros, de la sección 3.3, ya están escritas.
; ((selector-de-posicion 2) '(a b c d))            ; ⇒ c
; ((cortador 3 5) '(a b c d e f g))                ; ⇒ (c d e)
; ((cortador 2 9) '(a b c))                        ; ⇒ (b c)

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: natural -> ((lista-de a) -> a)
(define (selector-de-posicion n)
  ...)

; firma: natural-positivo natural -> ((lista-de a) -> (lista-de a))
(define (cortador desde hasta)
  ...)
;;; solucion
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: natural -> ((lista-de a) -> a)
(define (selector-de-posicion n)
  (lambda (l) (list-ref l n)))

; Se saltean los desde - 1 primeros, y de lo que queda se toman
; hasta - desde + 1.
; firma: natural-positivo natural -> ((lista-de a) -> (lista-de a))
(define (cortador desde hasta)
  (lambda (l)
    (if (> desde hasta)
        '()
        (primeros (+ (- hasta desde) 1) (sin-los-primeros (- desde 1) l)))))
;;; alternativa con-secciones
; El selector es list-ref con su segundo argumento fijo: una sección
; derecha. El cortador fija los dos últimos argumentos de tramo, del
; ejercicio 3-3-14, y para eso hace falta una lambda.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) natural-positivo natural -> (lista-de a)
(define (tramo l i k)
  (if (> i k)
      '()
      (primeros (+ (- k i) 1) (sin-los-primeros (- i 1) l))))

; firma: natural -> ((lista-de a) -> a)
(define (selector-de-posicion n)
  (seccion-derecha list-ref n))

; firma: natural-positivo natural -> ((lista-de a) -> (lista-de a))
(define (cortador desde hasta)
  (lambda (l) (tramo l desde hasta)))
;;; alternativa recursiva
; Cada fábrica se usa a sí misma: el elemento n de l es el n - 1 de su
; cdr, y el tramo de l, si no empieza en el primero, es un tramo del
; cdr con las dos posiciones corridas en uno.
; firma: natural -> ((lista-de a) -> a)
(define (selector-de-posicion n)
  (lambda (l)
    (if (= n 0)
        (car l)
        ((selector-de-posicion (- n 1)) (cdr l)))))

; firma: natural-positivo natural -> ((lista-de a) -> (lista-de a))
(define (cortador desde hasta)
  (lambda (l)
    (cond ((or (null? l) (> desde hasta)) '())
          ((> desde 1) ((cortador (- desde 1) (- hasta 1)) (cdr l)))
          (else (cons (car l) ((cortador 1 (- hasta 1)) (cdr l)))))))
;;; pruebas
(define notas '(a b c d e f g))

(probar "A: el primero" ((selector-de-posicion 0) '(a b c)) 'a)
(probar "A: el último" ((selector-de-posicion 2) '(a b c)) 'c)
(probar "A: una columna" (map (selector-de-posicion 1) '((ana 7) (luis 9) (eva 8)))
        '(7 9 8))
(probar "A: dos selectores a la vez"
        (let ((primero (selector-de-posicion 0)) (tercero (selector-de-posicion 2)))
          (list (primero notas) (tercero notas)))
        '(a c))
(probar-error "A: una posición que no está" ((selector-de-posicion 3) '(a b c)))
(probar "B: en el medio" ((cortador 3 5) notas) '(c d e))
(probar "B: desde el principio" ((cortador 1 2) notas) '(a b))
(probar "B: hasta el final" ((cortador 6 7) notas) '(f g))
(probar "B: un solo elemento" ((cortador 4 4) notas) '(d))
(probar "B: desde mayor que hasta" ((cortador 5 3) notas) '())
(probar "B: hasta pasa el largo" ((cortador 2 9) '(a b c)) '(b c))
(probar "B: desde pasa el largo" ((cortador 5 7) '(a b c)) '())
(probar "B: de la vacía" ((cortador 1 3) '()) '())
(probar "B: sobre varias listas" (map (cortador 2 3) '((1 2 3 4) (5 6) (7)))
        '((2 3) (6) ()))
(probar "B: dos cortadores a la vez"
        (let ((comienzo (cortador 1 2)) (final (cortador 6 7)))
          (list (comienzo notas) (final notas)))
        '((a b) (f g)))
