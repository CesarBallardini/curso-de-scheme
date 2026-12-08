; fuentes: C211-24-Lec24, C211-24-lab8, C211-24-ps9
;;; propuesto
; Un punto es un par (x . y). Una curva es una función que lleva cada t
; de 0 a 1 a un punto: (curva 0) es donde empieza y (curva 1), donde
; termina. intervalo (sección 3.6), distancia (ejercicio 1-5-03) y
; filtrar (sección 5.4) ya están escritas, y también dos curvas.
; A. muestras: los n + 1 puntos de la curva en t = 0, 1/n, 2/n, ..., 1.
; B. largo-aproximado: la suma de las distancias entre cada muestra y la
;    siguiente, con n tramos.
; C. interpolador: recibe cómo sumar dos valores y cómo multiplicar un
;    valor por un número, y devuelve la función que en (a b t) vale
;    (1 - t)·a + t·b. Con él: entre-numeros, entre-puntos y
;    entre-curvas (la curva que en cada s está, en la proporción t, entre
;    los puntos de las dos curvas). Escribir antes suma-de-puntos,
;    punto-escalado, suma-de-curvas y curva-escalada.
; D. cambio-de-escala: la función que lleva [a, b] a [c, d] (a a c y b
;    a d, en proporción); grafico: la curva de los puntos (x . (f x)),
;    con x de a hasta b.
; E. visibles: los puntos dentro del rectángulo de esas dos esquinas,
;    bordes incluidos; marcas-del-eje: desde, desde + paso, ..., sin pasar
;    de hasta.
; (muestras parabola 2)                 ; ⇒ ((0 . 0) (1/2 . 1/4) (1 . 1))
; ((cambio-de-escala 0 100 32 212) 100) ; ⇒ 212

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (distancia p q)
  (let ((dx (- (car q) (car p)))
        (dy (- (cdr q) (cdr p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De (0 . 0) a (1 . 1) por la parábola y = x².
; firma: numero -> (par-de numero numero)
(define (parabola t)
  (cons t (* t t)))

; De (0 . 0) a (1 . 1) en línea recta.
; firma: numero -> (par-de numero numero)
(define (recta t)
  (cons t t))

; firma: (numero -> (par-de numero numero)) natural-positivo
;        -> (lista-de (par-de numero numero))
(define (muestras curva n)
  ...)

; firma: (numero -> (par-de numero numero)) natural-positivo -> numero
(define (largo-aproximado curva n)
  ...)

; firma: (a a -> a) (numero a -> a) -> (a a numero -> a)
(define (interpolador suma escalado)
  ...)

; firma: numero numero numero -> numero
(define entre-numeros ...)

; firma: (par-de numero numero) (par-de numero numero) -> (par-de numero numero)
(define (suma-de-puntos p q)
  ...)

; firma: numero (par-de numero numero) -> (par-de numero numero)
(define (punto-escalado k p)
  ...)

; firma: (par-de numero numero) (par-de numero numero) numero -> (par-de numero numero)
(define entre-puntos ...)

; firma: (numero -> (par-de numero numero)) (numero -> (par-de numero numero))
;        -> (numero -> (par-de numero numero))
(define (suma-de-curvas c d)
  ...)

; firma: numero (numero -> (par-de numero numero)) -> (numero -> (par-de numero numero))
(define (curva-escalada k c)
  ...)

; firma: (numero -> (par-de numero numero)) (numero -> (par-de numero numero)) numero
;        -> (numero -> (par-de numero numero))
(define entre-curvas ...)

; firma: numero numero numero numero -> (numero -> numero)
(define (cambio-de-escala a b c d)
  ...)

; firma: (numero -> numero) numero numero -> (numero -> (par-de numero numero))
(define (grafico f a b)
  ...)

; firma: (par-de numero numero) (par-de numero numero) (lista-de (par-de numero numero))
;        -> (lista-de (par-de numero numero))
(define (visibles abajo-izquierda arriba-derecha puntos)
  ...)

; firma: numero numero numero -> (lista-de numero)
(define (marcas-del-eje desde hasta paso)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (distancia p q)
  (let ((dx (- (car q) (car p)))
        (dy (- (cdr q) (cdr p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero -> (par-de numero numero)
(define (parabola t)
  (cons t (* t t)))

; firma: numero -> (par-de numero numero)
(define (recta t)
  (cons t t))

; La muestra k está en t = k/n.
; firma: (numero -> (par-de numero numero)) natural-positivo
;        -> (lista-de (par-de numero numero))
(define (muestras curva n)
  (map (lambda (k) (curva (/ k n))) (intervalo 0 n)))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-el-ultimo l)
  (reverse (cdr (reverse l))))

; Cada tramo va de un punto al siguiente: map de dos listas, los puntos
; sin el último y los puntos sin el primero.
; firma: (numero -> (par-de numero numero)) natural-positivo -> numero
(define (largo-aproximado curva n)
  (let ((puntos (muestras curva n)))
    (apply + (map distancia (sin-el-ultimo puntos) (cdr puntos)))))

; firma: (a a -> a) (numero a -> a) -> (a a numero -> a)
(define (interpolador suma escalado)
  (lambda (a b t)
    (suma (escalado (- 1 t) a) (escalado t b))))

; firma: numero numero numero -> numero
(define entre-numeros (interpolador + *))

; firma: (par-de numero numero) (par-de numero numero) -> (par-de numero numero)
(define (suma-de-puntos p q)
  (cons (+ (car p) (car q)) (+ (cdr p) (cdr q))))

; firma: numero (par-de numero numero) -> (par-de numero numero)
(define (punto-escalado k p)
  (cons (* k (car p)) (* k (cdr p))))

; firma: (par-de numero numero) (par-de numero numero) numero -> (par-de numero numero)
(define entre-puntos (interpolador suma-de-puntos punto-escalado))

; La suma y el producto, llevados a las curvas: punto a punto.
; firma: (numero -> (par-de numero numero)) (numero -> (par-de numero numero))
;        -> (numero -> (par-de numero numero))
(define (suma-de-curvas c d)
  (lambda (s) (suma-de-puntos (c s) (d s))))

; firma: numero (numero -> (par-de numero numero)) -> (numero -> (par-de numero numero))
(define (curva-escalada k c)
  (lambda (s) (punto-escalado k (c s))))

; firma: (numero -> (par-de numero numero)) (numero -> (par-de numero numero)) numero
;        -> (numero -> (par-de numero numero))
(define entre-curvas (interpolador suma-de-curvas curva-escalada))

; x está en la proporción (x - a)/(b - a) del camino de a a b; el
; resultado, en la misma proporción del camino de c a d.
; firma: numero numero numero numero -> (numero -> numero)
(define (cambio-de-escala a b c d)
  (lambda (x) (entre-numeros c d (/ (- x a) (- b a)))))

; firma: (numero -> numero) numero numero -> (numero -> (par-de numero numero))
(define (grafico f a b)
  (lambda (t)
    (let ((x (entre-numeros a b t)))
      (cons x (f x)))))

; firma: (par-de numero numero) (par-de numero numero) (lista-de (par-de numero numero))
;        -> (lista-de (par-de numero numero))
(define (visibles abajo-izquierda arriba-derecha puntos)
  (filtrar (lambda (p)
             (and (<= (car abajo-izquierda) (car p) (car arriba-derecha))
                  (<= (cdr abajo-izquierda) (cdr p) (cdr arriba-derecha))))
           puntos))

; firma: numero numero numero -> (lista-de numero)
(define (marcas-del-eje desde hasta paso)
  (if (> desde hasta)
      '()
      (cons desde (marcas-del-eje (+ desde paso) hasta paso))))
;;; alternativa sin-interpolador
; Cada interpolación escrita para su tipo, sin abstraer, y las muestras
; y los tramos con recursión.
; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (distancia p q)
  (let ((dx (- (car q) (car p)))
        (dy (- (cdr q) (cdr p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: numero -> (par-de numero numero)
(define (parabola t)
  (cons t (* t t)))

; firma: numero -> (par-de numero numero)
(define (recta t)
  (cons t t))

; firma: (numero -> (par-de numero numero)) natural-positivo
;        -> (lista-de (par-de numero numero))
(define (muestras curva n)
  (let desde ((k 0))
    (if (> k n)
        '()
        (cons (curva (/ k n)) (desde (+ k 1))))))

; firma: (lista-no-vacia-de (par-de numero numero)) -> numero
(define (largo-de-poligonal puntos)
  (if (null? (cdr puntos))
      0
      (+ (distancia (car puntos) (cadr puntos))
         (largo-de-poligonal (cdr puntos)))))

; firma: (numero -> (par-de numero numero)) natural-positivo -> numero
(define (largo-aproximado curva n)
  (largo-de-poligonal (muestras curva n)))

; firma: (a a -> a) (numero a -> a) -> (a a numero -> a)
(define (interpolador suma escalado)
  (lambda (a b t)
    (suma (escalado (- 1 t) a) (escalado t b))))

; a más t veces el camino de a a b.
; firma: numero numero numero -> numero
(define (entre-numeros a b t)
  (+ a (* t (- b a))))

; firma: (par-de numero numero) (par-de numero numero) -> (par-de numero numero)
(define (suma-de-puntos p q)
  (cons (+ (car p) (car q)) (+ (cdr p) (cdr q))))

; firma: numero (par-de numero numero) -> (par-de numero numero)
(define (punto-escalado k p)
  (cons (* k (car p)) (* k (cdr p))))

; firma: (par-de numero numero) (par-de numero numero) numero -> (par-de numero numero)
(define (entre-puntos p q t)
  (cons (entre-numeros (car p) (car q) t)
        (entre-numeros (cdr p) (cdr q) t)))

; firma: (numero -> (par-de numero numero)) (numero -> (par-de numero numero))
;        -> (numero -> (par-de numero numero))
(define (suma-de-curvas c d)
  (lambda (s) (suma-de-puntos (c s) (d s))))

; firma: numero (numero -> (par-de numero numero)) -> (numero -> (par-de numero numero))
(define (curva-escalada k c)
  (lambda (s) (punto-escalado k (c s))))

; firma: (numero -> (par-de numero numero)) (numero -> (par-de numero numero)) numero
;        -> (numero -> (par-de numero numero))
(define (entre-curvas c d t)
  (lambda (s) (entre-puntos (c s) (d s) t)))

; firma: numero numero numero numero -> (numero -> numero)
(define (cambio-de-escala a b c d)
  (lambda (x) (+ c (* (- x a) (/ (- d c) (- b a))))))

; firma: (numero -> numero) numero numero -> (numero -> (par-de numero numero))
(define (grafico f a b)
  (lambda (t)
    (let ((x (entre-numeros a b t)))
      (cons x (f x)))))

; firma: (par-de numero numero) (par-de numero numero) (lista-de (par-de numero numero))
;        -> (lista-de (par-de numero numero))
(define (visibles abajo-izquierda arriba-derecha puntos)
  (cond ((null? puntos) '())
        ((and (<= (car abajo-izquierda) (car (car puntos)) (car arriba-derecha))
              (<= (cdr abajo-izquierda) (cdr (car puntos)) (cdr arriba-derecha)))
         (cons (car puntos) (visibles abajo-izquierda arriba-derecha (cdr puntos))))
        (else (visibles abajo-izquierda arriba-derecha (cdr puntos)))))

; firma: numero numero numero -> (lista-de numero)
(define (marcas-del-eje desde hasta paso)
  (if (> desde hasta)
      '()
      (cons desde (marcas-del-eje (+ desde paso) hasta paso))))
;;; pruebas
(probar "A: la parábola en tres puntos" (muestras parabola 2) '((0 . 0) (1/2 . 1/4) (1 . 1)))
(probar "A: un solo tramo, los dos extremos" (muestras recta 1) '((0 . 0) (1 . 1)))
(probar "A: una curva horizontal"
        (muestras (lambda (t) (cons (* 2 t) 3)) 4)
        '((0 . 3) (1/2 . 3) (1 . 3) (3/2 . 3) (2 . 3)))

(probar-aprox "B: un tramo de la parábola es la diagonal" (largo-aproximado parabola 1)
              1.4142135623730951 1e-9)
(probar-aprox "B: con cuatro tramos" (largo-aproximado parabola 4) 1.4742804757093162 1e-9)
(probar-aprox "B: con cien tramos, cerca del largo verdadero" (largo-aproximado parabola 100)
              1.4789428575445975 1e-4)
(probar-aprox "B: un segmento mide lo mismo con cualquier cantidad de tramos"
              (largo-aproximado (lambda (t) (cons (* 2 t) (- 1 t))) 3)
              2.23606797749979 1e-9)

(probar "C: interpolador de números" ((interpolador + *) 10 20 1/4) 25/2)
(probar "C: dos interpoladores a la vez"
        (let ((de-numeros (interpolador + *))
              (de-listas (interpolador (lambda (u v) (map + u v))
                                       (lambda (k u) (map (lambda (x) (* k x)) u)))))
          (list (de-numeros 0 8 1/2) (de-listas '(0 10) '(4 30) 1/2)))
        '(4 (2 20)))
(probar "C: entre-numeros en los extremos y en el medio"
        (list (entre-numeros 3 7 0) (entre-numeros 3 7 1) (entre-numeros 3 7 1/2)
              (entre-numeros 0 10 3/10))
        '(3 7 5 3))
(probar "C: suma-de-puntos y punto-escalado"
        (list (suma-de-puntos '(1 . 2) '(3 . -5)) (punto-escalado 1/2 '(4 . 6)))
        '((4 . -3) (2 . 3)))
(probar "C: entre-puntos" (entre-puntos '(0 . 0) '(4 . 2) 1/4) '(1 . 1/2))
(probar "C: suma-de-curvas y curva-escalada"
        (list ((suma-de-curvas parabola recta) 1/2) ((curva-escalada 3 parabola) 1/2))
        '((1 . 3/4) (3/2 . 3/4)))
(probar "C: a mitad de camino entre la parábola y la recta"
        (muestras (entre-curvas parabola recta 1/2) 2)
        '((0 . 0) (1/2 . 3/8) (1 . 1)))
(probar "C: entre-curvas en los extremos de t"
        (list ((entre-curvas parabola recta 0) 1/2) ((entre-curvas parabola recta 1) 1/2))
        '((1/2 . 1/4) (1/2 . 1/2)))

(probar "D: de Celsius a Fahrenheit"
        (map (cambio-de-escala 0 100 32 212) '(0 100 37 -40))
        '(32 212 493/5 -40))
(probar "D: dos escalas a la vez; la de la pantalla da vuelta el eje"
        (let ((pantalla (cambio-de-escala -1 1 200 0))
              (porcentaje (cambio-de-escala 0 1/2 0 100)))
          (list (pantalla 1/2) (pantalla -1) (porcentaje 1/8)))
        '(50 200 25))
(probar "D: el gráfico del cuadrado entre -1 y 1"
        (muestras (grafico (lambda (x) (* x x)) -1 1) 4)
        '((-1 . 1) (-1/2 . 1/4) (0 . 0) (1/2 . 1/4) (1 . 1)))
(probar "D: el gráfico de otra función"
        (muestras (grafico (lambda (x) (- 10 x)) 2 8) 2)
        '((2 . 8) (5 . 5) (8 . 2)))

(probar "E: los puntos dentro de la ventana, bordes incluidos"
        (visibles '(0 . 0) '(2 . 1) '((1 . 1) (3 . 0) (2 . -1/2) (0 . 0) (1/2 . 1/2)))
        '((1 . 1) (0 . 0) (1/2 . 1/2)))
(probar "E: ninguno visible" (visibles '(5 . 5) '(6 . 6) (muestras parabola 4)) '())
(probar "E: visibles de una curva muestreada"
        (visibles '(0 . 0) '(1 . 1/4) (muestras parabola 4))
        '((0 . 0) (1/4 . 1/16) (1/2 . 1/4)))
(probar "E: las marcas de cuarto en cuarto" (marcas-del-eje 0 1 1/4) '(0 1/4 1/2 3/4 1))
(probar "E: la última marca no pasa de hasta" (marcas-del-eje 0 10 3) '(0 3 6 9))
(probar "E: sin marcas" (marcas-del-eje 5 2 1) '())
