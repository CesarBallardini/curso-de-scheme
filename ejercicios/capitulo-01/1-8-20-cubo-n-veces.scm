; fuentes: PY-sp23-hw08.repeatedly-cube
;;; propuesto
; cubo-n-veces eleva x al cubo n veces seguidas: con n = 2, el cubo del
; cubo de x. Completar con un let que nombre el resultado de n − 1 veces.
; (cubo-n-veces 2 2) ; ⇒ 512
(define (cubo-n-veces x n)
  (if (= n 0)
      x
      (let ((cubo-anterior ...))
        ...)))
;;; solucion
(define (cubo-n-veces x n)
  (if (= n 0)
      x
      (let ((cubo-anterior (cubo-n-veces x (- n 1))))
        (* cubo-anterior cubo-anterior cubo-anterior))))
;;; pruebas
(probar "(cubo-n-veces 2 0)" (cubo-n-veces 2 0) 2)
(probar "(cubo-n-veces 2 1)" (cubo-n-veces 2 1) 8)
(probar "(cubo-n-veces 2 2)" (cubo-n-veces 2 2) 512)
(probar "(cubo-n-veces 3 2)" (cubo-n-veces 3 2) 19683)
(probar "(cubo-n-veces 1 5)" (cubo-n-veces 1 5) 1)
