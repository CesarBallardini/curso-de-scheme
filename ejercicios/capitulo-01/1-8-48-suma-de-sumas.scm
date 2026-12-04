; fuentes: CA-2.17
;;; propuesto
; Una pila triangular de latas tiene k latas en su fila de abajo, k - 1 en la
; siguiente, y así hasta 1 arriba. Por ejemplo, la pila de 3 filas tiene
; 3 + 2 + 1 = 6 latas.
; A. latas-de-la-pila: cuántas latas tiene la pila de k filas.
; (latas-de-la-pila 3) ; ⇒ 6
(define (latas-de-la-pila k)
  ...)
; B. latas-en-las-primeras: cuántas latas hay en total en las pilas de 1, 2,
; ..., n filas. Usar latas-de-la-pila.
; (latas-en-las-primeras 3) ; ⇒ 10, porque 1 + 3 + 6
(define (latas-en-las-primeras n)
  ...)
;;; solucion
(define (latas-de-la-pila k)
  (if (= k 0)
      0
      (+ k (latas-de-la-pila (- k 1)))))
(define (latas-en-las-primeras n)
  (if (= n 0)
      0
      (+ (latas-de-la-pila n) (latas-en-las-primeras (- n 1)))))
;;; pruebas
(probar "A: (latas-de-la-pila 3)" (latas-de-la-pila 3) 6)
(probar "A: (latas-de-la-pila 1)" (latas-de-la-pila 1) 1)
(probar "A: (latas-de-la-pila 0)" (latas-de-la-pila 0) 0)
(probar "B: (latas-en-las-primeras 3)" (latas-en-las-primeras 3) 10)
(probar "B: (latas-en-las-primeras 4)" (latas-en-las-primeras 4) 20)
(probar "B: (latas-en-las-primeras 0)" (latas-en-las-primeras 0) 0)
(probar "B: (latas-en-las-primeras 10)" (latas-en-las-primeras 10) 220)
