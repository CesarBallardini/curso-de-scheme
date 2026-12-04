; fuentes: UCO-T4-EJ1
;;; propuesto
; Torres de Hanoi: mover n discos de una varilla de origen a una de destino,
; usando una auxiliar, de a un disco por vez y sin poner uno grande sobre
; uno chico. hanoi devuelve la lista de los movimientos, cada uno como un
; par (de . a).
; (hanoi 2 'a 'c 'b) ; ⇒ ((a . b) (a . c) (b . c))
(define (hanoi n origen destino auxiliar)
  ...)
;;; solucion
(define (hanoi n origen destino auxiliar)
  (if (= n 0)
      '()
      (append (hanoi (- n 1) origen auxiliar destino)
              (list (cons origen destino))
              (hanoi (- n 1) auxiliar destino origen))))
;;; pruebas
(probar "(hanoi 0 'a 'c 'b)" (hanoi 0 'a 'c 'b) '())
(probar "(hanoi 1 'a 'c 'b)" (hanoi 1 'a 'c 'b) '((a . c)))
(probar "(hanoi 2 'a 'c 'b)" (hanoi 2 'a 'c 'b) '((a . b) (a . c) (b . c)))
(probar "(hanoi 3 'a 'c 'b)" (hanoi 3 'a 'c 'b) '((a . c) (a . b) (c . b) (a . c) (b . a) (b . c) (a . c)))
(probar "(length (hanoi 8 'a 'c 'b))" (length (hanoi 8 'a 'c 'b)) 255)
