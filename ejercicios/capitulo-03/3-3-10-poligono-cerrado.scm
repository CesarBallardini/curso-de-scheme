; fuentes: HtDP2e-ej-193
;;; propuesto
; Un punto es una lista (x y), y un polígono, la lista de sus vértices en
; orden, con tres o más puntos. Un segmento es la lista de sus dos puntos.
; segmentos: la lista de los segmentos entre cada punto y el siguiente, sin
; cerrar: n puntos dan n - 1 segmentos.
; lados: los lados del polígono cerrado, el que une el último vértice con el
; primero incluido, al final. Con con-ultimo: el primero, agregado al final.
; lados-desde-el-ultimo: los mismos lados, empezando por el que une el
; último con el primero. Con ultimo: el último, puesto adelante.
; (segmentos '((0 0) (4 0) (4 3))) ; ⇒ (((0 0) (4 0)) ((4 0) (4 3)))
; (lados '((0 0) (4 0) (4 3))) ; ⇒ (((0 0) (4 0)) ((4 0) (4 3)) ((4 3) (0 0)))
; (lados-desde-el-ultimo '((0 0) (4 0) (4 3))) ; ⇒ (((4 3) (0 0)) ((0 0) (4 0)) ((4 0) (4 3)))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de punto) -> (lista-de segmento)
(define (segmentos puntos)
  ...)

; firma: (lista-de punto) -> (lista-de segmento)
(define (lados poligono)
  ...)

; firma: (lista-de punto) -> (lista-de segmento)
(define (lados-desde-el-ultimo poligono)
  ...)
;;; solucion
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de punto) -> (lista-de segmento)
(define (segmentos puntos)
  (if (null? (cdr puntos))
      '()
      (cons (list (car puntos) (car (cdr puntos)))
            (segmentos (cdr puntos)))))

; firma: (lista-de punto) -> (lista-de segmento)
(define (lados poligono)
  (segmentos (con-ultimo poligono (car poligono))))

; firma: (lista-de punto) -> (lista-de segmento)
(define (lados-desde-el-ultimo poligono)
  (segmentos (cons (ultimo poligono) poligono)))
;;; pruebas
(define triangulo '((0 0) (4 0) (4 3)))
(define cuadrado '((0 0) (1 0) (1 1) (0 1)))
(probar "segmentos de un triángulo abierto"
        (segmentos triangulo)
        '(((0 0) (4 0)) ((4 0) (4 3))))
(probar "segmentos de dos puntos" (segmentos '((1 1) (2 2))) '(((1 1) (2 2))))
(probar "segmentos de un punto" (segmentos '((1 1))) '())
(probar "lados de un triángulo"
        (lados triangulo)
        '(((0 0) (4 0)) ((4 0) (4 3)) ((4 3) (0 0))))
(probar "lados de un cuadrado: tantos como vértices" (length (lados cuadrado)) 4)
(probar "el último lado cierra el cuadrado"
        (ultimo (lados cuadrado))
        '((0 1) (0 0)))
(probar "desde el último, en un triángulo"
        (lados-desde-el-ultimo triangulo)
        '(((4 3) (0 0)) ((0 0) (4 0)) ((4 0) (4 3))))
(probar "desde el último: el primero es el lado que cierra"
        (car (lados-desde-el-ultimo cuadrado))
        '((0 1) (0 0)))
