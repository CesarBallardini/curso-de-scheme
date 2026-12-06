; fuentes: UCO-P5-E4
;;; propuesto
; Un polígono es la lista de sus vértices, en el orden en que se
; recorre el borde, con la etiqueta poligono: el triángulo de vértices
; (0, 0), (4, 0) y (1, 3) es (poligono (punto 0 0) (punto 4 0) (punto 1 3)).
; El borde vuelve del último vértice al primero.
; Ya están escritos el punto de la sección 4.1, distancia, el
; constructor, el selector y el predicado del polígono, e insertado-en y
; sin-el-k-esimo de los ejercicios 3-2-11 y 3-2-01 (las posiciones se
; cuentan desde 1). Escribir, sin car ni cdr sobre un polígono o un
; punto fuera de sus selectores:
; - poligono-con-vertice: el polígono con el vértice v en la posición k;
; - poligono-sin-vertice: el polígono sin el vértice de la posición k;
; - perimetro: el largo del borde;
; - area: el área, con la fórmula de Gauss: la mitad del valor absoluto
;   de la suma, para cada lado del borde de (x1, y1) a (x2, y2), de
;   x1·y2 - x2·y1.
; (area (crea-poligono (list (crea-punto 0 0) (crea-punto 4 0) (crea-punto 1 3))))
; ; ⇒ 6

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> numero
(define (distancia p q)
  (let ((dx (- (punto-x q) (punto-x p)))
        (dy (- (punto-y q) (punto-y p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: (lista-de punto) -> poligono
(define (crea-poligono vertices)
  (cons 'poligono vertices))

; firma: poligono -> (lista-de punto)
(define (poligono-vertices pol)
  (cdr pol))

; firma: a -> booleano
(define (poligono? x)
  (and (pair? x) (eq? (car x) 'poligono)))

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en x l k)
  (if (= k 1)
      (cons x l)
      (cons (car l) (insertado-en x (cdr l) (- k 1)))))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (= k 1)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))

; firma: poligono punto numero -> poligono
(define (poligono-con-vertice pol v k)
  ...)

; firma: poligono numero -> poligono
(define (poligono-sin-vertice pol k)
  ...)

; firma: poligono -> numero
(define (perimetro pol)
  ...)

; firma: poligono -> numero
(define (area pol)
  ...)
;;; solucion
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> numero
(define (distancia p q)
  (let ((dx (- (punto-x q) (punto-x p)))
        (dy (- (punto-y q) (punto-y p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: (lista-de punto) -> poligono
(define (crea-poligono vertices)
  (cons 'poligono vertices))

; firma: poligono -> (lista-de punto)
(define (poligono-vertices pol)
  (cdr pol))

; firma: a -> booleano
(define (poligono? x)
  (and (pair? x) (eq? (car x) 'poligono)))

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en x l k)
  (if (= k 1)
      (cons x l)
      (cons (car l) (insertado-en x (cdr l) (- k 1)))))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (= k 1)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))

; Un polígono nuevo, armado con el constructor; la lista de vértices se
; cambia con las funciones de listas.
; firma: poligono punto numero -> poligono
(define (poligono-con-vertice pol v k)
  (crea-poligono (insertado-en v (poligono-vertices pol) k)))

; firma: poligono numero -> poligono
(define (poligono-sin-vertice pol k)
  (crea-poligono (sin-el-k-esimo (poligono-vertices pol) k)))

; recorrido-cerrado: los vértices, y otra vez el primero al final: cada
; par de vecinos de esta lista es un lado del borde.
; firma: (lista-de punto) -> (lista-de punto)
(define (recorrido-cerrado vertices)
  (append vertices (list (car vertices))))

; longitud-de-recorrido: la suma de las distancias entre vecinos.
; firma: (lista-de punto) -> numero
(define (longitud-de-recorrido puntos)
  (if (null? (cdr puntos))
      0
      (+ (distancia (car puntos) (cadr puntos))
         (longitud-de-recorrido (cdr puntos)))))

; firma: poligono -> numero
(define (perimetro pol)
  (longitud-de-recorrido (recorrido-cerrado (poligono-vertices pol))))

; producto-cruzado: x1·y2 - x2·y1, el término de un lado.
; firma: punto punto -> numero
(define (producto-cruzado p q)
  (- (* (punto-x p) (punto-y q))
     (* (punto-x q) (punto-y p))))

; suma-de-productos-cruzados: la suma del término de cada par de vecinos.
; firma: (lista-de punto) -> numero
(define (suma-de-productos-cruzados puntos)
  (if (null? (cdr puntos))
      0
      (+ (producto-cruzado (car puntos) (cadr puntos))
         (suma-de-productos-cruzados (cdr puntos)))))

; firma: poligono -> numero
(define (area pol)
  (/ (abs (suma-de-productos-cruzados (recorrido-cerrado (poligono-vertices pol))))
     2))
;;; alternativa con-el-primero
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> numero
(define (distancia p q)
  (let ((dx (- (punto-x q) (punto-x p)))
        (dy (- (punto-y q) (punto-y p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: (lista-de punto) -> poligono
(define (crea-poligono vertices)
  (cons 'poligono vertices))

; firma: poligono -> (lista-de punto)
(define (poligono-vertices pol)
  (cdr pol))

; firma: a -> booleano
(define (poligono? x)
  (and (pair? x) (eq? (car x) 'poligono)))

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en x l k)
  (if (= k 1)
      (cons x l)
      (cons (car l) (insertado-en x (cdr l) (- k 1)))))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (= k 1)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))

; firma: poligono punto numero -> poligono
(define (poligono-con-vertice pol v k)
  (crea-poligono (insertado-en v (poligono-vertices pol) k)))

; firma: poligono numero -> poligono
(define (poligono-sin-vertice pol k)
  (crea-poligono (sin-el-k-esimo (poligono-vertices pol) k)))

; borde-desde: el largo del borde que falta recorrer desde el primero de
; puntos, sin copiar la lista: el último vértice se une con primero, el
; primer vértice del polígono, que se lleva como argumento.
; firma: punto (lista-de punto) -> numero
(define (borde-desde primero puntos)
  (if (null? (cdr puntos))
      (distancia (car puntos) primero)
      (+ (distancia (car puntos) (cadr puntos))
         (borde-desde primero (cdr puntos)))))

; firma: poligono -> numero
(define (perimetro pol)
  (let ((vertices (poligono-vertices pol)))
    (borde-desde (car vertices) vertices)))

; firma: punto punto -> numero
(define (producto-cruzado p q)
  (- (* (punto-x p) (punto-y q))
     (* (punto-x q) (punto-y p))))

; productos-desde: lo mismo para la suma de la fórmula de Gauss.
; firma: punto (lista-de punto) -> numero
(define (productos-desde primero puntos)
  (if (null? (cdr puntos))
      (producto-cruzado (car puntos) primero)
      (+ (producto-cruzado (car puntos) (cadr puntos))
         (productos-desde primero (cdr puntos)))))

; firma: poligono -> numero
(define (area pol)
  (let ((vertices (poligono-vertices pol)))
    (/ (abs (productos-desde (car vertices) vertices)) 2)))
;;; pruebas
(define triangulo
  (crea-poligono (list (crea-punto 0 0) (crea-punto 4 0) (crea-punto 1 3))))
(define trapecio
  (crea-poligono (list (crea-punto 0 0) (crea-punto 6 0) (crea-punto 4 3) (crea-punto 1 3))))
(define rombo
  (crea-poligono (list (crea-punto 0 2) (crea-punto 3 0) (crea-punto 6 2) (crea-punto 3 4))))
(define ele
  (crea-poligono (list (crea-punto 0 0) (crea-punto 4 0) (crea-punto 4 1)
                       (crea-punto 1 1) (crea-punto 1 3) (crea-punto 0 3))))

(probar "un vértice en el medio"
        (poligono-con-vertice triangulo (crea-punto 2 -1) 2)
        (crea-poligono (list (crea-punto 0 0) (crea-punto 2 -1) (crea-punto 4 0) (crea-punto 1 3))))
(probar "un vértice al final"
        (poligono-con-vertice triangulo (crea-punto 0 2) 4)
        (crea-poligono (list (crea-punto 0 0) (crea-punto 4 0) (crea-punto 1 3) (crea-punto 0 2))))
(probar "un vértice al principio"
        (poligono-vertices (poligono-con-vertice triangulo (crea-punto 9 9) 1))
        (list (crea-punto 9 9) (crea-punto 0 0) (crea-punto 4 0) (crea-punto 1 3)))
(probar "sin un vértice"
        (poligono-sin-vertice trapecio 3)
        (crea-poligono (list (crea-punto 0 0) (crea-punto 6 0) (crea-punto 1 3))))
(probar "sin el primero"
        (poligono-vertices (poligono-sin-vertice trapecio 1))
        (list (crea-punto 6 0) (crea-punto 4 3) (crea-punto 1 3)))
(probar "sigue siendo un polígono" (poligono? (poligono-sin-vertice trapecio 2)) #t)
(probar "el original no cambia"
        (list (length (poligono-vertices (poligono-sin-vertice trapecio 2)))
              (length (poligono-vertices trapecio)))
        '(3 4))
(probar-aprox "el perímetro de un triángulo" (perimetro triangulo) 11.404918347287664 1e-9)
(probar-aprox "el perímetro de un trapecio" (perimetro trapecio) 15.76782893563237 1e-9)
(probar-aprox "el perímetro de un rombo" (perimetro rombo) 14.422205101855956 1e-9)
(probar-aprox "el perímetro con un vértice menos"
              (perimetro (poligono-sin-vertice trapecio 4))
              14.60555127546399
              1e-9)
(probar "el área de un triángulo" (area triangulo) 6)
(probar "el área de un trapecio" (area trapecio) 27/2)
(probar "el área de un rombo" (area rombo) 12)
(probar "el área de un polígono cóncavo" (area ele) 6)
(probar "el área recorrido al revés"
        (area (crea-poligono (reverse (poligono-vertices trapecio))))
        27/2)
(probar "el área con un vértice más"
        (area (poligono-con-vertice triangulo (crea-punto 2 -1) 2))
        8)
(probar "el área con un vértice menos" (area (poligono-sin-vertice trapecio 3)) 9)
