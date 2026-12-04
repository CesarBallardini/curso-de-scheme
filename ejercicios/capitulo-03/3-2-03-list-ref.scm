; fuentes: TSPL-2.8.4, C311-a2-1, TEC-EX-15+17, 6037-rec2, MIC-ej-acceso-indexado
;;; propuesto
; n-esimo: el elemento de la posición n de l, contando desde 0, como
; list-ref, sin usar list-ref ni list-tail. Precondición: 0 <= n < (length l).
; n-esimo-o-menos-uno: lo mismo, pero si la lista no tiene posición n,
; devuelve -1.
; (n-esimo '(lunes martes miercoles) 1) ; ⇒ martes
; (n-esimo-o-menos-uno '(lunes martes miercoles) 3) ; ⇒ -1

; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  ...)

; firma: (lista-de a) numero -> a, o -1
(define (n-esimo-o-menos-uno l n)
  ...)
;;; solucion
; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  (if (= n 0)
      (car l)
      (n-esimo (cdr l) (- n 1))))

; firma: (lista-de a) numero -> a, o -1
(define (n-esimo-o-menos-uno l n)
  (cond ((null? l) -1)
        ((= n 0) (car l))
        (else (n-esimo-o-menos-uno (cdr l) (- n 1)))))
;;; alternativa con-auxiliar
; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  (define (sin-los-primeros k resto)
    (if (= k 0)
        resto
        (sin-los-primeros (- k 1) (cdr resto))))
  (car (sin-los-primeros n l)))

; firma: (lista-de a) numero -> a, o -1
(define (n-esimo-o-menos-uno l n)
  (cond ((null? l) -1)
        ((= n 0) (car l))
        (else (n-esimo-o-menos-uno (cdr l) (- n 1)))))
;;; pruebas
(define semana '(lunes martes miercoles jueves viernes))
(probar "el primero" (n-esimo semana 0) 'lunes)
(probar "como list-ref" (n-esimo semana 3) (list-ref semana 3))
(probar "el último" (n-esimo semana 4) 'viernes)
(probar "un elemento que es una lista" (n-esimo '(1 (2 3) 4) 1) '(2 3))
(probar-error "fuera de la lista" (n-esimo '(a b) 2))
(probar "o -1: dentro" (n-esimo-o-menos-uno semana 2) 'miercoles)
(probar "o -1: fuera" (n-esimo-o-menos-uno semana 5) -1)
(probar "o -1: la vacía" (n-esimo-o-menos-uno '() 0) -1)
(probar "o -1: muy lejos" (n-esimo-o-menos-uno '(a) 40) -1)
