; fuentes: HtDP2e-ej-158, CS2500-S23-Lab6-15, CS2500-S23-Lab6-16, HtDP1e-ext-5
;;; propuesto
; El paso de reloj de un juego, sin dibujo: cada función devuelve el
; estado siguiente.
; disparos-siguientes: cada disparo es su altura; en cada paso sube 5, y
; los que pasan de alto-del-cielo se descartan.
; anillos-con-clic: un anillo es una lista (x y radio); un clic en (x y)
; agrega adelante un anillo de radio 0.
; anillos-crecidos: cada anillo con 1 sumado a su radio.
; figuras-trasladadas: una figura es una lista (forma x y tamaño); cada
; figura movida dx a la derecha y dy hacia abajo.
; (disparos-siguientes '(10 98 50)) ; ⇒ (15 55)
; (anillos-crecidos '((1 2 0) (5 5 3))) ; ⇒ ((1 2 1) (5 5 4))

(define alto-del-cielo 100)

; firma: (lista-de numero) -> (lista-de numero)
(define (disparos-siguientes l)
  ...)

; firma: numero numero (lista-de anillo) -> (lista-de anillo)
(define (anillos-con-clic x y l)
  ...)

; firma: (lista-de anillo) -> (lista-de anillo)
(define (anillos-crecidos l)
  ...)

; firma: numero numero (lista-de figura) -> (lista-de figura)
(define (figuras-trasladadas dx dy l)
  ...)
;;; solucion
(define alto-del-cielo 100)

; firma: (lista-de numero) -> (lista-de numero)
(define (disparos-siguientes l)
  (cond ((null? l) '())
        ((<= (+ (car l) 5) alto-del-cielo)
         (cons (+ (car l) 5) (disparos-siguientes (cdr l))))
        (else (disparos-siguientes (cdr l)))))

; firma: numero numero (lista-de anillo) -> (lista-de anillo)
(define (anillos-con-clic x y l)
  (cons (list x y 0) l))

; firma: anillo -> anillo
(define (crecido a)
  (list (car a) (car (cdr a)) (+ 1 (car (cdr (cdr a))))))

; firma: (lista-de anillo) -> (lista-de anillo)
(define (anillos-crecidos l)
  (if (null? l)
      '()
      (cons (crecido (car l)) (anillos-crecidos (cdr l)))))

; firma: numero numero figura -> figura
(define (trasladada dx dy f)
  (list (car f)
        (+ dx (car (cdr f)))
        (+ dy (car (cdr (cdr f))))
        (car (cdr (cdr (cdr f))))))

; firma: numero numero (lista-de figura) -> (lista-de figura)
(define (figuras-trasladadas dx dy l)
  (if (null? l)
      '()
      (cons (trasladada dx dy (car l)) (figuras-trasladadas dx dy (cdr l)))))
;;; pruebas
(probar "disparos" (disparos-siguientes '(10 98 50)) '(15 55))
(probar "disparo en el borde" (disparos-siguientes '(95)) '(100))
(probar "sin disparos" (disparos-siguientes '()) '())
(probar "clic" (anillos-con-clic 3 4 '((1 2 5))) '((3 4 0) (1 2 5)))
(probar "primer clic" (anillos-con-clic 0 0 '()) '((0 0 0)))
(probar "crecidos" (anillos-crecidos '((1 2 0) (5 5 3))) '((1 2 1) (5 5 4)))
(probar "un clic y un paso" (anillos-crecidos (anillos-con-clic 7 7 '())) '((7 7 1)))
(probar "trasladadas" (figuras-trasladadas 10 -5 '((circulo 0 0 3) (cuadrado 4 9 2))) '((circulo 10 -5 3) (cuadrado 14 4 2)))
(probar "trasladadas, ninguna" (figuras-trasladadas 1 1 '()) '())
