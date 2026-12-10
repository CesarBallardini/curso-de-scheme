; fuentes: ML-7.60, ML-7.61, ML-7.62, ML-7.63, ML-7.64
;;; propuesto
; Una curva de cuadrados: se parte del cuadrado de lado 1. En el paso 1,
; en el medio de cada lado, de 3/8 a 5/8 del lado, se levanta hacia
; afuera un cuadrado de lado 1/4 del lado. En cada paso siguiente, en los
; tres lados de afuera de cada cuadrado recién levantado se levanta otro
; igual, de lado 1/4 del suyo. Un punto es una lista (x y).
; A. vertices-de-lado: los vertices del lado que va de p a q, después
;    de n pasos, desde p y sin q. Si n es 0, solo p. Si no, con
;    d = (desplazamiento p q), a = p + 3/8 d, b = p + 5/8 d y
;    r = 1/4 (girado d): p, los vertices de los lados a -> a + r,
;    a + r -> b + r y b + r -> b después de n - 1 pasos, y b.
;    vertices-de-la-curva: los de los cuatro lados del cuadrado, desde
;    (0 0) y en el sentido contrario al de las agujas del reloj.
;    (vertices-de-lado '(0 0) '(1 0) 1)
;    ; ⇒ ((0 0) (3/8 0) (3/8 -1/4) (5/8 -1/4) (5/8 0))
; B. aproximaciones-de-la-curva: el flujo de las listas de vertices,
;    desde el paso 0.
; C. perimetros-de-la-curva: el flujo de los perímetros, desde el paso
;    0: 4, 6, ...
; D. areas-de-la-curva: el flujo de las áreas, desde el paso 0: 1, 5/4, ...
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; Puntos y desplazamientos, como listas (x y).
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (trasladado p v)
  (list (+ (car p) (car v)) (+ (car (cdr p)) (car (cdr v)))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (desplazamiento p q)
  (list (- (car q) (car p)) (- (car (cdr q)) (car (cdr p)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (escalado k v)
  (list (* k (car v)) (* k (car (cdr v)))))

; Un cuarto de vuelta en el sentido de las agujas del reloj: hacia
; afuera de un lado que se recorre en el sentido contrario.
; firma: (lista-de numero) -> (lista-de numero)
(define (girado v)
  (list (car (cdr v)) (- (car v))))

; firma: (lista-de numero) (lista-de numero) natural -> (lista-de (lista-de numero))
(define (vertices-de-lado p q n)
  ...)

; firma: natural -> (lista-de (lista-de numero))
(define (vertices-de-la-curva n)
  ...)

; firma: (flujo-de (lista-de (lista-de numero)))
(define aproximaciones-de-la-curva
  ...)

; firma: (flujo-de numero)
(define perimetros-de-la-curva
  ...)

; firma: (flujo-de numero)
(define areas-de-la-curva
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (trasladado p v)
  (list (+ (car p) (car v)) (+ (car (cdr p)) (car (cdr v)))))

(define (desplazamiento p q)
  (list (- (car q) (car p)) (- (car (cdr q)) (car (cdr p)))))

(define (escalado k v)
  (list (* k (car v)) (* k (car (cdr v)))))

(define (girado v)
  (list (car (cdr v)) (- (car v))))

; Sin pasos, el lado es recto: solo su comienzo. Con pasos, el comienzo,
; los tres lados de afuera del cuadrado levantado, con un paso menos, y
; el punto donde el cuadrado vuelve al lado. De b a q, el lado sigue
; recto.
(define (vertices-de-lado p q n)
  (if (= n 0)
      (list p)
      (let* ((d (desplazamiento p q))
             (a (trasladado p (escalado 3/8 d)))
             (b (trasladado p (escalado 5/8 d)))
             (r (escalado 1/4 (girado d)))
             (a-afuera (trasladado a r))
             (b-afuera (trasladado b r)))
        (cons p
              (append (vertices-de-lado a a-afuera (- n 1))
                      (vertices-de-lado a-afuera b-afuera (- n 1))
                      (vertices-de-lado b-afuera b (- n 1))
                      (list b))))))

(define (vertices-de-la-curva n)
  (append (vertices-de-lado '(0 0) '(1 0) n)
          (vertices-de-lado '(1 0) '(1 1) n)
          (vertices-de-lado '(1 1) '(0 1) n)
          (vertices-de-lado '(0 1) '(0 0) n)))

(define aproximaciones-de-la-curva
  (mapa-flujo vertices-de-la-curva (naturales-desde 0)))

; En el paso k se levantan 4 · 3^(k-1) cuadrados de lado 1/4^k, y cada
; uno suma dos lados al perímetro: 2 · (3/4)^(k-1). Lo que se suma se
; multiplica por 3/4 de un paso al siguiente.
(define perimetros-de-la-curva
  (let desde ((perimetro 4) (agregado 2))
    (cons perimetro
          (delay (desde (+ perimetro agregado) (* 3/4 agregado))))))

; Cada cuadrado del paso k tiene área 1/16^k: en total, 4 · 3^(k-1) /
; 16^k, que empieza en 1/4 y se multiplica por 3/16.
(define areas-de-la-curva
  (let desde ((area 1) (agregado 1/4))
    (cons area
          (delay (desde (+ area agregado) (* 3/16 agregado))))))
;;; alternativa midiendo
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (trasladado p v)
  (list (+ (car p) (car v)) (+ (car (cdr p)) (car (cdr v)))))

(define (desplazamiento p q)
  (list (- (car q) (car p)) (- (car (cdr q)) (car (cdr p)))))

(define (escalado k v)
  (list (* k (car v)) (* k (car (cdr v)))))

(define (girado v)
  (list (car (cdr v)) (- (car v))))

(define (vertices-de-lado p q n)
  (if (= n 0)
      (list p)
      (let* ((d (desplazamiento p q))
             (a (trasladado p (escalado 3/8 d)))
             (b (trasladado p (escalado 5/8 d)))
             (r (escalado 1/4 (girado d)))
             (a-afuera (trasladado a r))
             (b-afuera (trasladado b r)))
        (cons p
              (append (vertices-de-lado a a-afuera (- n 1))
                      (vertices-de-lado a-afuera b-afuera (- n 1))
                      (vertices-de-lado b-afuera b (- n 1))
                      (list b))))))

(define (vertices-de-la-curva n)
  (append (vertices-de-lado '(0 0) '(1 0) n)
          (vertices-de-lado '(1 0) '(1 1) n)
          (vertices-de-lado '(1 1) '(0 1) n)
          (vertices-de-lado '(0 1) '(0 0) n)))

(define aproximaciones-de-la-curva
  (mapa-flujo vertices-de-la-curva (naturales-desde 0)))

; lados: los pares de vértices seguidos, con el último unido al primero.
; firma: (lista-de punto) -> (lista-de (lista-de punto))
(define (lados vertices)
  (let recorrido ((resto vertices))
    (if (null? (cdr resto))
        (list (list (car resto) (car vertices)))
        (cons (list (car resto) (car (cdr resto)))
              (recorrido (cdr resto))))))

; Todos los lados son horizontales o verticales: el largo de cada uno es
; la suma de lo que cambian x e y.
(define (perimetro vertices)
  (apply + (map (lambda (lado)
                  (let ((d (desplazamiento (car lado) (car (cdr lado)))))
                    (+ (abs (car d)) (abs (car (cdr d))))))
                (lados vertices))))

; La fórmula del área de un polígono por sus vértices (la del cordón):
; la mitad de la suma de x1 y2 - x2 y1 sobre cada lado.
(define (area vertices)
  (/ (apply + (map (lambda (lado)
                     (let ((p (car lado))
                           (q (car (cdr lado))))
                       (- (* (car p) (car (cdr q)))
                          (* (car q) (car (cdr p))))))
                   (lados vertices)))
     2))

(define perimetros-de-la-curva
  (mapa-flujo perimetro aproximaciones-de-la-curva))

(define areas-de-la-curva
  (mapa-flujo area aproximaciones-de-la-curva))
;;; pruebas
(probar "A: un lado sin pasos"
        (vertices-de-lado '(0 0) '(1 0) 0)
        '((0 0)))
(probar "A: un lado, con un paso"
        (vertices-de-lado '(0 0) '(1 0) 1)
        '((0 0) (3/8 0) (3/8 -1/4) (5/8 -1/4) (5/8 0)))
(probar "A: un lado vertical de largo 8, con un paso"
        (vertices-de-lado '(0 0) '(0 8) 1)
        '((0 0) (0 3) (2 3) (2 5) (0 5)))
(probar "A: la curva sin pasos es el cuadrado"
        (vertices-de-la-curva 0)
        '((0 0) (1 0) (1 1) (0 1)))
(probar "A: el cuadrado de lado 1/16 levantado sobre el primero del paso 1"
        (let ((vertices (vertices-de-la-curva 2)))
          (list (list-ref vertices 2) (list-ref vertices 3) (list-ref vertices 4) (list-ref vertices 5)))
        '((3/8 -3/32) (5/16 -3/32) (5/16 -5/32) (3/8 -5/32)))
(probar "A: la cantidad de vértices del paso 3"
        (length (vertices-de-la-curva 3))
        212)
(probar "B: las dos primeras aproximaciones"
        (primeros 2 aproximaciones-de-la-curva)
        '(((0 0) (1 0) (1 1) (0 1))
          ((0 0) (3/8 0) (3/8 -1/4) (5/8 -1/4) (5/8 0) (1 0) (1 3/8) (5/4 3/8) (5/4 5/8) (1 5/8)
           (1 1) (5/8 1) (5/8 5/4) (3/8 5/4) (3/8 1) (0 1) (0 5/8) (-1/4 5/8) (-1/4 3/8) (0 3/8))))
(probar "B: la cantidad de vértices del paso 4"
        (length (elemento aproximaciones-de-la-curva 4))
        644)
(probar "C: los primeros perímetros"
        (primeros 6 perimetros-de-la-curva)
        '(4 6 15/2 69/8 303/32 1293/128))
(probar "C: el perímetro del paso 3, sumando los lados"
        (let ((vertices (vertices-de-la-curva 3)))
          (let suma ((resto vertices))
            (if (null? (cdr resto))
                (- (elemento perimetros-de-la-curva 3)
                   (+ (abs (- (car (car vertices)) (car (car resto))))
                      (abs (- (car (cdr (car vertices))) (car (cdr (car resto)))))))
                (- (suma (cdr resto))
                   (+ (abs (- (car (car (cdr resto))) (car (car resto))))
                      (abs (- (car (cdr (car (cdr resto)))) (car (cdr (car resto))))))))))
        0)
(probar "D: las primeras áreas"
        (primeros 6 areas-de-la-curva)
        '(1 5/4 83/64 1337/1024 21419/16384 342785/262144))
(probar "D: el área del paso 2"
        (elemento areas-de-la-curva 2)
        83/64)
;;; escribir
; ? Cuántos cuadrados se levantan en el paso 1.
4
; Uno en cada lado del cuadrado de partida.
; ? Cuántos cuadrados se levantan en el paso 2.
12
; Uno en cada uno de los tres lados de afuera de cada cuadrado del paso 1: 4 · 3.
; ? Cuántos cuadrados se levantan en el paso 3.
36
; Cada cuadrado del paso anterior da tres: 12 · 3. En el paso k son 4 · 3^(k-1).
; ? El lado de los cuadrados que se levantan en el paso 3.
1/64
; Cada paso divide el lado por 4: 1/4, 1/16, 1/64.
; ? Cuántos vértices tiene la curva después del paso 1.
20
; Cada lado del cuadrado de partida tiene cinco: su comienzo, los dos puntos donde se levanta el cuadrado y sus dos esquinas de afuera. Su final no se cuenta: es el comienzo del lado siguiente. 4 · 5.
; ? El perímetro de la curva después del paso 1.
6
; Cada cuadrado levantado tapa 1/4 del lado y agrega tres lados de 1/4: suma 2 · 1/4. Con cuatro cuadrados, 4 + 2.
; ? El área de la curva después del paso 1.
5/4
; El cuadrado de partida y cuatro de área 1/16.
