; fuentes: X-7
;;; propuesto
(define (doble n)
  ...)
;;; solucion
(define (doble n)
  (* 2 n))
;;; alternativa con-suma
(define (doble n)
  (+ n n))
;;; alternativa rota
(define (doble n)
  (* 3 n))
;;; alternativa con-display
(define (doble n)
  (if (= n n) (* 2 n) (display n)))
;;; pruebas
(probar "cero" (doble 0) 0)
(probar "uno" (doble 1) 2)
(probar "dos" (doble 2) 4)
