; fuentes: FRBA08-G3-1.23
;;; propuesto
; Una ficha parte de la casilla i y avanza s casillas en cada salto. Se
; detiene en la primera casilla que es múltiplo de m, contando la casilla
; de partida.
; ficha-que-salta devuelve esa casilla, o #f si no la alcanza en tope
; saltos. Usar un let con nombre.
; (ficha-que-salta 2 3 7 10) ; ⇒ 14, que es 2, 5, 8, 11, 14
(define (ficha-que-salta i s m tope)
  ...)
;;; solucion
(define (ficha-que-salta i s m tope)
  (let saltar ((casilla i) (saltos 0))
    (cond ((= (remainder casilla m) 0) casilla)
          ((= saltos tope) #f)
          (else (saltar (+ casilla s) (+ saltos 1))))))
;;; pruebas
(probar "(ficha-que-salta 2 3 7 10)" (ficha-que-salta 2 3 7 10) 14)
(probar "(ficha-que-salta 2 3 7 3)" (ficha-que-salta 2 3 7 3) #f)
(probar "(ficha-que-salta 2 3 7 4)" (ficha-que-salta 2 3 7 4) 14)
(probar "(ficha-que-salta 14 3 7 0)" (ficha-que-salta 14 3 7 0) 14)
(probar "(ficha-que-salta 1 2 4 50)" (ficha-que-salta 1 2 4 50) #f)
