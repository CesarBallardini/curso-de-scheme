; fuentes: CS3-sp93-mt2-P1a, CS3-sp93-mt2-P1b, CS2500-F14-Ex1-3c
;;; propuesto
; con-dos-al-final: la lista l con x y después y agregados al final, con
; concatenada, de la sección.
; con-dos-al-final-sin-concatenar: lo mismo, sin concatenada, sin append y
; sin con-ultimo: dar vuelta l con reverse, poner adelante los dos nuevos con
; cons, y dar vuelta otra vez.
; (con-dos-al-final '(do re) 'mi 'fa) ; ⇒ (do re mi fa)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) a a -> (lista-de a)
(define (con-dos-al-final l x y)
  ...)

; firma: (lista-de a) a a -> (lista-de a)
(define (con-dos-al-final-sin-concatenar l x y)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) a a -> (lista-de a)
(define (con-dos-al-final l x y)
  (concatenada l (list x y)))

; firma: (lista-de a) a a -> (lista-de a)
(define (con-dos-al-final-sin-concatenar l x y)
  (reverse (cons y (cons x (reverse l)))))
;;; alternativa con-con-ultimo
; con-ultimo, del ejercicio 1-8-11, dos veces.
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) a a -> (lista-de a)
(define (con-dos-al-final l x y)
  (con-ultimo (con-ultimo l x) y))

; firma: (lista-de a) a a -> (lista-de a)
(define (con-dos-al-final-sin-concatenar l x y)
  (reverse (cons y (cons x (reverse l)))))
;;; pruebas
(probar "con concatenada" (con-dos-al-final '(do re) 'mi 'fa) '(do re mi fa))
(probar "con concatenada, en la vacía" (con-dos-al-final '() 'mi 'fa) '(mi fa))
(probar "con concatenada, el orden de los dos"
        (con-dos-al-final '(1) 3 2)
        '(1 3 2))
(probar "sin concatenar" (con-dos-al-final-sin-concatenar '(do re) 'mi 'fa) '(do re mi fa))
(probar "sin concatenar, en la vacía" (con-dos-al-final-sin-concatenar '() 'mi 'fa) '(mi fa))
(probar "sin concatenar, el orden de los dos"
        (con-dos-al-final-sin-concatenar '(1) 3 2)
        '(1 3 2))
(probar "los dos agregan una lista como elemento"
        (con-dos-al-final-sin-concatenar '(a) '(b) 'c)
        (con-dos-al-final '(a) '(b) 'c))
