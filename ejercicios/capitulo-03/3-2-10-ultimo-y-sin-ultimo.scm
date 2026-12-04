; fuentes: HtDP2e-ej-192, ML-3.70, MITP-ps4hnd-T1, FT98-PS2-T2, 61A-H4.2, FT96-PS3-T, DP-ej-despierta-mejorado, DP-2.1-5, DP-5.2-6
;;; propuesto
; ultimo: el último elemento de una lista no vacía (el elemento, no el par
; de ultimo-par de la sección 1.8).
; sin-ultimo: la lista no vacía l sin su último elemento.
; Solo con null?, car, cdr y cons. con-ultimo, del ejercicio 1-8-11, ya está
; escrita: agrega x al final de l.
; (ultimo '(a b c)) ; ⇒ c
; (sin-ultimo '(a b c)) ; ⇒ (a b)

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> a
(define (ultimo l)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  ...)
;;; solucion
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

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
;;; pruebas
(probar "ultimo de tres" (ultimo '(a b c)) 'c)
(probar "ultimo de uno" (ultimo '(a)) 'a)
(probar "ultimo que es una lista" (ultimo '(1 (2 3))) '(2 3))
(probar "como el car de ultimo-par" (ultimo '(4 5 6 7)) (car (list-tail '(4 5 6 7) 3)))
(probar "sin-ultimo de tres" (sin-ultimo '(a b c)) '(a b))
(probar "sin-ultimo de uno" (sin-ultimo '(a)) '())
(probar "sin-ultimo deja las repeticiones" (sin-ultimo '(a b a b)) '(a b a))
(probar "con-ultimo deshace la separación"
        (con-ultimo (sin-ultimo '(1 2 3 4)) (ultimo '(1 2 3 4)))
        '(1 2 3 4))
(probar-error "ultimo de la vacía" (ultimo '()))
