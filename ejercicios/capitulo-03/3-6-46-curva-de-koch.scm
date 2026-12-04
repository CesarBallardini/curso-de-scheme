; fuentes: COMP210-S03-Ex2-3
;;; propuesto
; Un punto es una lista (x y), y un segmento, una lista (p q) de dos
; puntos. La curva de Koch de nivel 0 entre p y q es el segmento (p q). La
; de nivel n reemplaza el segmento por cuatro: se lo divide en tercios, de
; p a a y de b a q, y en el tercio del medio se levanta un triángulo
; equilátero con vértice c; cada uno de los cuatro segmentos (p a), (a c),
; (c b) y (b q) es a su vez una curva de nivel n - 1.
; Si el tercio va de a con el desplazamiento (dx, dy), el vértice c está
; en a más (dx/2 - dy * raiz(3)/2, dx * raiz(3)/2 + dy/2).
; curva-de-koch: la lista de segmentos de la curva de nivel n entre p y q.
; (length (curva-de-koch 2 '(0.0 0.0) '(9.0 0.0))) ; ⇒ 16

; firma: numero numero -> punto
(define (punto x y)
  (list x y))

; firma: punto -> numero
(define (coord-x p)
  (car p))

; firma: punto -> numero
(define (coord-y p)
  (car (cdr p)))

; firma: natural punto punto -> (lista-de segmento)
(define (curva-de-koch n p q)
  ...)
;;; solucion
; firma: numero numero -> punto
(define (punto x y)
  (list x y))

; firma: punto -> numero
(define (coord-x p)
  (car p))

; firma: punto -> numero
(define (coord-y p)
  (car (cdr p)))

; La recursión no va sobre una parte del dato: genera cuatro segmentos
; nuevos y sigue con cada uno, con un nivel menos.
; firma: natural punto punto -> (lista-de segmento)
(define (curva-de-koch n p q)
  (if (= n 0)
      (list (list p q))
      (let* ((dx (/ (- (coord-x q) (coord-x p)) 3))
             (dy (/ (- (coord-y q) (coord-y p)) 3))
             (a (punto (+ (coord-x p) dx) (+ (coord-y p) dy)))
             (b (punto (+ (coord-x a) dx) (+ (coord-y a) dy)))
             (h (/ (sqrt 3) 2))
             (c (punto (+ (coord-x a) (- (/ dx 2) (* dy h)))
                       (+ (coord-y a) (+ (* dx h) (/ dy 2))))))
        (append (curva-de-koch (- n 1) p a)
                (curva-de-koch (- n 1) a c)
                (curva-de-koch (- n 1) c b)
                (curva-de-koch (- n 1) b q)))))
;;; pruebas
(probar "nivel 0" (curva-de-koch 0 '(0.0 0.0) '(3.0 0.0)) '(((0.0 0.0) (3.0 0.0))))
(probar "cuatro segmentos" (length (curva-de-koch 1 '(0.0 0.0) '(3.0 0.0))) 4)
(probar "dieciséis segmentos" (length (curva-de-koch 2 '(0.0 0.0) '(9.0 0.0))) 16)
(probar "empieza en p" (car (car (curva-de-koch 3 '(0.0 0.0) '(27.0 0.0)))) '(0.0 0.0))
(probar "el primer tercio" (car (curva-de-koch 1 '(0.0 0.0) '(3.0 0.0))) '((0.0 0.0) (1.0 0.0)))
(probar "el último tercio" (car (reverse (curva-de-koch 1 '(0.0 0.0) '(3.0 0.0))))
        '((2.0 0.0) (3.0 0.0)))
(probar-aprox "el vértice, x" (coord-x (car (cdr (car (cdr (curva-de-koch 1 '(0.0 0.0) '(3.0 0.0)))))))
              1.5 1e-9)
(probar-aprox "el vértice, y" (coord-y (car (cdr (car (cdr (curva-de-koch 1 '(0.0 0.0) '(3.0 0.0)))))))
              0.8660254037844386 1e-9)
