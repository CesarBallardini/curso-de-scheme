; fuentes: ML-3.59, ML-3.61
;;; propuesto
; intervalo-al-final: los enteros de m a n, como intervalo, pero definido
; de otra manera: el intervalo de m a n - 1 con n agregado al final.
; concatenada ya está escrita.
; (intervalo-al-final 1 4) ; ⇒ (1 2 3 4)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: entero entero -> (lista-de entero)
(define (intervalo-al-final m n)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; La recursión baja n en lugar de subir m. El caso base es el mismo: un
; intervalo con m mayor que n es vacío.
; firma: entero entero -> (lista-de entero)
(define (intervalo-al-final m n)
  (if (> m n)
      '()
      (concatenada (intervalo-al-final m (- n 1)) (list n))))
;;; pruebas
(probar "de 1 a 4" (intervalo-al-final 1 4) '(1 2 3 4))
(probar "negativos" (intervalo-al-final -2 2) '(-2 -1 0 1 2))
(probar "uno" (intervalo-al-final 4 4) '(4))
(probar "vacío" (intervalo-al-final 5 1) '())
(probar "contiguos" (concatenada (intervalo-al-final 1 3) (intervalo-al-final 4 6))
        (intervalo-al-final 1 6))
;;; contexto
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))
;;; predecir
(concatenada (intervalo 1 3) (intervalo 4 6))  ; ⇒ (1 2 3 4 5 6)
; Dos intervalos contiguos: el segundo empieza justo después de donde termina el primero.
(equal? (concatenada (intervalo 1 3) (intervalo 4 6)) (intervalo 1 6)) ; ⇒ #t
; La propiedad: concatenar el intervalo de m a k con el de k + 1 a n da el de m a n.
(equal? (concatenada (intervalo 1 3) (intervalo 5 6)) (intervalo 1 6)) ; ⇒ #f
; Falta el 4: los intervalos no son contiguos.
(concatenada (intervalo 1 0) (intervalo 1 2))  ; ⇒ (1 2)
; El primero es vacío, y la propiedad vale con k = m - 1.
