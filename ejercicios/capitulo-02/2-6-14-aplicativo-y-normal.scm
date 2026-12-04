; fuentes: UA-P02-E4a
;;; propuesto
; El par de a y de la suma de a y b.
; firma: numero numero -> (par-de numero numero)
(define (par-con-la-suma a b)
  (cons a (+ a b)))

; La traza de (par-con-la-suma (* 2 3) (car (cons 4 5))) en los dos
; órdenes, como listas citadas, de izquierda a derecha. Una primitiva
; (cons, car, +, *) se aplica solo cuando sus operandos son valores, en
; los dos órdenes. Un par que es un valor se escribe citado: '(4 . 5).
; A. Orden aplicativo: los operandos de par-con-la-suma, antes.
(define traza-aplicativa
  '((par-con-la-suma (* 2 3) (car (cons 4 5)))
    ...))
; B. Orden normal: par-con-la-suma se aplica con los operandos sin evaluar.
(define traza-normal
  '((par-con-la-suma (* 2 3) (car (cons 4 5)))
    ...))
;;; solucion
(define (par-con-la-suma a b)
  (cons a (+ a b)))

(define traza-aplicativa
  '((par-con-la-suma (* 2 3) (car (cons 4 5)))
    (par-con-la-suma 6 (car (cons 4 5)))
    (par-con-la-suma 6 (car '(4 . 5)))
    (par-con-la-suma 6 4)
    (cons 6 (+ 6 4))
    (cons 6 10)
    '(6 . 10)))
(define traza-normal
  '((par-con-la-suma (* 2 3) (car (cons 4 5)))
    (cons (* 2 3) (+ (* 2 3) (car (cons 4 5))))
    (cons 6 (+ (* 2 3) (car (cons 4 5))))
    (cons 6 (+ 6 (car (cons 4 5))))
    (cons 6 (+ 6 (car '(4 . 5))))
    (cons 6 (+ 6 4))
    (cons 6 10)
    '(6 . 10)))
;;; pruebas
(probar "A: aplica par-con-la-suma a 6 y 4"
        (and (member '(par-con-la-suma 6 4) traza-aplicativa) #t)
        #t)
(probar "A: pasa por (cons 6 (+ 6 4))"
        (and (member '(cons 6 (+ 6 4)) traza-aplicativa) #t)
        #t)
(probar "A: termina en el par '(6 . 10)"
        (list-ref traza-aplicativa (- (length traza-aplicativa) 1))
        ''(6 . 10))
(probar "B: sustituye los operandos sin evaluar"
        (and (member '(cons (* 2 3) (+ (* 2 3) (car (cons 4 5)))) traza-normal) #t)
        #t)
(probar "B: calcula (* 2 3) dos veces"
        (and (member '(cons 6 (+ (* 2 3) (car (cons 4 5)))) traza-normal)
             (member '(cons 6 (+ 6 (car (cons 4 5)))) traza-normal)
             #t)
        #t)
(probar "B: termina en el mismo par"
        (list-ref traza-normal (- (length traza-normal) 1))
        ''(6 . 10))
(probar "B tiene un paso más que A"
        (- (length traza-normal) (length traza-aplicativa))
        1)
