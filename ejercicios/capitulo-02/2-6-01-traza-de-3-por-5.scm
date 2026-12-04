; fuentes: ML-1.5
;;; propuesto
; La torre del ejemplo 2-6-producto-por-sumas.
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; La traza de (producto-por-sumas 3 5), como una lista de expresiones
; citadas: una línea por cada llamada a producto-por-sumas que se
; desarrolla, y una por cada suma que se resuelve. Cada paso se puede
; comprobar: sin la comilla, tiene que valer 15.
(define traza
  '((producto-por-sumas 3 5)
    (suma-por-sucesor 3 (producto-por-sumas 3 4))
    ...
    15))
;;; solucion
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

(define traza
  '((producto-por-sumas 3 5)
    (suma-por-sucesor 3 (producto-por-sumas 3 4))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 3)))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 2))))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 1)))))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 0))))))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 0)))))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 3))))
    (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 6)))
    (suma-por-sucesor 3 (suma-por-sucesor 3 9))
    (suma-por-sucesor 3 12)
    15))
;;; pruebas
(probar "la traza empieza en (producto-por-sumas 3 5)"
        (car traza)
        '(producto-por-sumas 3 5))
(probar "la traza termina en 15"
        (list-ref traza (- (length traza) 1))
        15)
(probar "pasa por (producto-por-sumas 3 4), con una suma pendiente"
        (if (member '(suma-por-sucesor 3 (producto-por-sumas 3 4)) traza) #t #f)
        #t)
(probar "pasa por (producto-por-sumas 3 3), con dos sumas pendientes"
        (if (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 3))) traza) #t #f)
        #t)
(probar "pasa por (producto-por-sumas 3 2), con tres sumas pendientes"
        (if (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 2)))) traza) #t #f)
        #t)
(probar "pasa por (producto-por-sumas 3 1), con cuatro sumas pendientes"
        (if (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 1))))) traza) #t #f)
        #t)
(probar "pasa por (producto-por-sumas 3 0), con cinco sumas pendientes"
        (if (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (producto-por-sumas 3 0)))))) traza) #t #f)
        #t)
(probar "el caso base deja 0 en el lugar de la última llamada"
        (if (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 0))))) traza) #t #f)
        #t)
(probar "las sumas se resuelven de adentro hacia afuera: 3, 6, 9, 12"
        (if (and (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 3)))) traza)
                 (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 6))) traza)
                 (member '(suma-por-sucesor 3 (suma-por-sucesor 3 9)) traza)
                 (member '(suma-por-sucesor 3 12) traza))
            #t
            #f)
        #t)
(probar "las llamadas a producto-por-sumas aparecen en orden"
        (let ((desde-4 (member '(suma-por-sucesor 3 (producto-por-sumas 3 4)) traza)))
          (if (and desde-4
                   (member '(suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 (suma-por-sucesor 3 0))))) desde-4))
              #t
              #f))
        #t)
