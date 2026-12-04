; fuentes: C311-a1-10
;;; propuesto
; lista-repetida: la lista l entera, k veces seguidas.
; concatenada ya está escrita.
; (lista-repetida '(a b) 3) ; ⇒ (a b a b a b)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) natural -> (lista-de a)
(define (lista-repetida l k)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; La recursión va sobre k, como copias; la combinación es concatenada.
; firma: (lista-de a) natural -> (lista-de a)
(define (lista-repetida l k)
  (if (= k 0)
      '()
      (concatenada l (lista-repetida l (- k 1)))))
;;; pruebas
(probar "tres veces" (lista-repetida '(a b) 3) '(a b a b a b))
(probar "una vez" (lista-repetida '(1 2 3) 1) '(1 2 3))
(probar "ninguna vez" (lista-repetida '(1 2 3) 0) '())
(probar "la vacía" (lista-repetida '() 5) '())
(probar "un cuadrado de la tortuga"
        (lista-repetida '((avanza 3) (gira derecha)) 2)
        '((avanza 3) (gira derecha) (avanza 3) (gira derecha)))
