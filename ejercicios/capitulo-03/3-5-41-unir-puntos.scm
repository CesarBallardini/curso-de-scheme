; fuentes: HtDP2e-mp-11.4, HtDP2e-mp-11.4-b, HtDP2e-ej-191, HtDP2e-ej-194, HtDP2e-ej-258
;;; propuesto
; Un punto es una lista (x y) y un segmento, una lista de dos puntos.
; segmentos: los segmentos que unen cada punto de una lista no vacía con
; el siguiente.
; cerrado-en: los segmentos de una lista no vacía de puntos, más el que
; une el último con el punto dado.
; lados: los lados del polígono que tiene esos vértices, en orden: el
; último lado vuelve al primer vértice.
; (lados '((0 0) (4 0) (0 3))) ; ⇒ (((0 0) (4 0)) ((4 0) (0 3)) ((0 3) (0 0)))

; firma: (lista-no-vacia-de punto) -> (lista-de segmento)
(define (segmentos puntos)
  ...)

; firma: punto (lista-no-vacia-de punto) -> (lista-de segmento)
(define (cerrado-en inicio puntos)
  ...)

; firma: (lista-no-vacia-de punto) -> (lista-de segmento)
(define (lados poligono)
  ...)
;;; solucion
; firma: (lista-no-vacia-de punto) -> (lista-de segmento)
(define (segmentos puntos)
  (if (null? (cdr puntos))
      '()
      (cons (list (car puntos) (car (cdr puntos)))
            (segmentos (cdr puntos)))))

; Como segmentos, pero el último punto no se queda sin segmento: se une
; con inicio.
; firma: punto (lista-no-vacia-de punto) -> (lista-de segmento)
(define (cerrado-en inicio puntos)
  (if (null? (cdr puntos))
      (list (list (car puntos) inicio))
      (cons (list (car puntos) (car (cdr puntos)))
            (cerrado-en inicio (cdr puntos)))))

; firma: (lista-no-vacia-de punto) -> (lista-de segmento)
(define (lados poligono)
  (cerrado-en (car poligono) poligono))
;;; alternativa con-define-interno
; firma: (lista-no-vacia-de punto) -> (lista-de segmento)
(define (segmentos puntos)
  (if (null? (cdr puntos))
      '()
      (cons (list (car puntos) (car (cdr puntos)))
            (segmentos (cdr puntos)))))

; firma: punto (lista-no-vacia-de punto) -> (lista-de segmento)
(define (cerrado-en inicio puntos)
  (if (null? (cdr puntos))
      (list (list (car puntos) inicio))
      (cons (list (car puntos) (car (cdr puntos)))
            (cerrado-en inicio (cdr puntos)))))

; El auxiliar va adentro de lados: ve el primer vértice sin recibirlo.
; firma: (lista-no-vacia-de punto) -> (lista-de segmento)
(define (lados poligono)
  (define (hasta-el-inicio puntos)
    (if (null? (cdr puntos))
        (list (list (car puntos) (car poligono)))
        (cons (list (car puntos) (car (cdr puntos)))
              (hasta-el-inicio (cdr puntos)))))
  (hasta-el-inicio poligono))
;;; pruebas
(probar "segmentos" (segmentos '((0 0) (4 0) (0 3))) '(((0 0) (4 0)) ((4 0) (0 3))))
(probar "segmentos de un punto" (segmentos '((1 1))) '())
(probar "cerrado en" (cerrado-en '(9 9) '((0 0) (1 1))) '(((0 0) (1 1)) ((1 1) (9 9))))
(probar "lados" (lados '((0 0) (4 0) (0 3))) '(((0 0) (4 0)) ((4 0) (0 3)) ((0 3) (0 0))))
(probar "lados de dos" (lados '((0 0) (1 0))) '(((0 0) (1 0)) ((1 0) (0 0))))
(probar "cantidad de lados" (length (lados '((0 0) (1 0) (1 1) (0 1)))) 4)
