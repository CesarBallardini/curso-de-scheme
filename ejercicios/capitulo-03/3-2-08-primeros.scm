; fuentes: HtDP2e-ej-395, CHI-EJ-2.4/2.5, PY-sp21-ep08.skip
;;; propuesto
; primeros: la lista de los primeros n elementos de l. Si l tiene menos de n
; elementos, la lista entera. sin-los-primeros, del ejercicio 1-8-49, ya
; está escrita: hace lo contrario.
; (primeros 2 '(a b c d)) ; ⇒ (a b)
; (primeros 9 '(a b c d)) ; ⇒ (a b c d)

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  ...)
;;; solucion
; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))
;;; alternativa con-cond
; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (cond ((null? l) '())
        ((= n 0) '())
        (else (cons (car l) (primeros (- n 1) (cdr l))))))
;;; pruebas
(probar "dos de cuatro" (primeros 2 '(a b c d)) '(a b))
(probar "ninguno" (primeros 0 '(a b c d)) '())
(probar "todos" (primeros 4 '(a b c d)) '(a b c d))
(probar "más de los que hay" (primeros 9 '(a b c d)) '(a b c d))
(probar "de la vacía" (primeros 3 '()) '())
(probar "los primeros y el resto rearman la lista"
        (append (primeros 3 '(1 2 3 4 5)) (sin-los-primeros 3 '(1 2 3 4 5)))
        '(1 2 3 4 5))
(probar "también con n más grande que el largo"
        (append (primeros 7 '(1 2)) (sin-los-primeros 7 '(1 2)))
        '(1 2))
