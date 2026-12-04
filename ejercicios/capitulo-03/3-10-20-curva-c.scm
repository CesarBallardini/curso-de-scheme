; fuentes: CA-ej-curva-c, CA-4.6, CA-4.16
;;; propuesto
; Un punto es la lista (x y), y un segmento, la lista de sus dos puntos.
; punto-de-union: el punto a en el que se unen las dos mitades de una
; curva C de p a q. Si m es el punto medio de p y q, y (dx, dy) es q - p,
; a es (mx - dy/2, my + dx/2).
; curva-c: la curva C de nivel n de p a q, como lista de segmentos. La
; de nivel 0 es el segmento de p a q; la de nivel n, la de nivel n - 1 de
; p a a seguida de la de nivel n - 1 de a a q.
; largo-de-curva-c: el largo del camino de la curva, sin armarla.
; menor-x-de-curva-c: la menor coordenada x de la curva, sin armarla.
; segmentos-de-curva-c, segmentos-de-curva-de-koch: cuántos segmentos
; tiene la curva de nivel n (la cantidad no depende de los puntos).
; (punto-de-union (punto 0 0) (punto 4 0))  ; ⇒ (2 2)
; (curva-c 1 (punto 0 0) (punto 4 0))       ; ⇒ (((0 0) (2 2)) ((2 2) (4 0)))

; Ya están escritas: los puntos de 3-6-46, y su curva de Koch.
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

; El largo de un segmento, siempre inexacto.
; firma: punto punto -> numero
(define (largo-de-segmento p q)
  (let ((dx (- (coord-x q) (coord-x p)))
        (dy (- (coord-y q) (coord-y p))))
    (sqrt (exact->inexact (+ (* dx dx) (* dy dy))))))

; firma: punto punto -> punto
(define (punto-de-union p q)
  ...)

; firma: natural punto punto -> (lista-de segmento)
(define (curva-c n p q)
  ...)

; firma: natural punto punto -> numero
(define (largo-de-curva-c n p q)
  ...)

; firma: natural punto punto -> numero
(define (menor-x-de-curva-c n p q)
  ...)

; firma: natural -> natural
(define (segmentos-de-curva-c n)
  ...)

; firma: natural -> natural
(define (segmentos-de-curva-de-koch n)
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

; firma: punto punto -> numero
(define (largo-de-segmento p q)
  (let ((dx (- (coord-x q) (coord-x p)))
        (dy (- (coord-y q) (coord-y p))))
    (sqrt (exact->inexact (+ (* dx dx) (* dy dy))))))

; Desde el punto medio, medio (dx, dy) girado un cuarto de vuelta.
; firma: punto punto -> punto
(define (punto-de-union p q)
  (let ((dx (- (coord-x q) (coord-x p)))
        (dy (- (coord-y q) (coord-y p))))
    (punto (- (/ (+ (coord-x p) (coord-x q)) 2) (/ dy 2))
           (+ (/ (+ (coord-y p) (coord-y q)) 2) (/ dx 2)))))

; firma: natural punto punto -> (lista-de segmento)
(define (curva-c n p q)
  (if (= n 0)
      (list (list p q))
      (let ((a (punto-de-union p q)))
        (append (curva-c (- n 1) p a)
                (curva-c (- n 1) a q)))))

; La misma estructura: con nivel 0, el largo del segmento; si no, la
; suma de los largos de las dos mitades.
; firma: natural punto punto -> numero
(define (largo-de-curva-c n p q)
  (if (= n 0)
      (largo-de-segmento p q)
      (let ((a (punto-de-union p q)))
        (+ (largo-de-curva-c (- n 1) p a)
           (largo-de-curva-c (- n 1) a q)))))

; La misma estructura, con min.
; firma: natural punto punto -> numero
(define (menor-x-de-curva-c n p q)
  (if (= n 0)
      (min (coord-x p) (coord-x q))
      (let ((a (punto-de-union p q)))
        (min (menor-x-de-curva-c (- n 1) p a)
             (menor-x-de-curva-c (- n 1) a q)))))

; Las gemelas de las dos curvas: un segmento con nivel 0; si no, los de
; sus dos (o cuatro) curvas de un nivel menos, todas con la misma cuenta.
; firma: natural -> natural
(define (segmentos-de-curva-c n)
  (if (= n 0)
      1
      (* 2 (segmentos-de-curva-c (- n 1)))))

; firma: natural -> natural
(define (segmentos-de-curva-de-koch n)
  (if (= n 0)
      1
      (* 4 (segmentos-de-curva-de-koch (- n 1)))))
;;; alternativa con-el-largo-por-nivel
; Cada mitad mide el largo de su curva dividido por la raíz de 2: el
; largo de la curva de nivel n es el del segmento por (raíz de 2)^n, y
; no hace falta recorrer el árbol.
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

; firma: punto punto -> numero
(define (largo-de-segmento p q)
  (let ((dx (- (coord-x q) (coord-x p)))
        (dy (- (coord-y q) (coord-y p))))
    (sqrt (exact->inexact (+ (* dx dx) (* dy dy))))))

; firma: punto punto -> punto
(define (punto-de-union p q)
  (let ((dx (- (coord-x q) (coord-x p)))
        (dy (- (coord-y q) (coord-y p))))
    (punto (- (/ (+ (coord-x p) (coord-x q)) 2) (/ dy 2))
           (+ (/ (+ (coord-y p) (coord-y q)) 2) (/ dx 2)))))

; firma: natural punto punto -> (lista-de segmento)
(define (curva-c n p q)
  (if (= n 0)
      (list (list p q))
      (let ((a (punto-de-union p q)))
        (append (curva-c (- n 1) p a)
                (curva-c (- n 1) a q)))))

; firma: natural punto punto -> numero
(define (largo-de-curva-c n p q)
  (if (= n 0)
      (largo-de-segmento p q)
      (* (sqrt 2.0) (largo-de-curva-c (- n 1) p q))))

; firma: natural punto punto -> numero
(define (menor-x-de-curva-c n p q)
  (if (= n 0)
      (min (coord-x p) (coord-x q))
      (let ((a (punto-de-union p q)))
        (min (menor-x-de-curva-c (- n 1) p a)
             (menor-x-de-curva-c (- n 1) a q)))))

; firma: natural -> natural
(define (segmentos-de-curva-c n)
  (if (= n 0)
      1
      (* 2 (segmentos-de-curva-c (- n 1)))))

; firma: natural -> natural
(define (segmentos-de-curva-de-koch n)
  (if (= n 0)
      1
      (* 4 (segmentos-de-curva-de-koch (- n 1)))))
;;; pruebas
(define origen (punto 0 0))
(define cuatro (punto 4 0))
(probar "punto-de-union horizontal" (punto-de-union origen cuatro) '(2 2))
(probar "punto-de-union vertical" (punto-de-union origen (punto 0 4)) '(-2 2))
(probar "punto-de-union de vuelta" (punto-de-union cuatro origen) '(2 -2))
(probar "curva-c de nivel 0" (curva-c 0 origen cuatro) '(((0 0) (4 0))))
(probar "curva-c de nivel 1" (curva-c 1 origen cuatro) '(((0 0) (2 2)) ((2 2) (4 0))))
(probar "curva-c de nivel 2"
        (curva-c 2 origen cuatro)
        '(((0 0) (0 2)) ((0 2) (2 2)) ((2 2) (4 2)) ((4 2) (4 0))))
(probar "curva-c: empieza en p y termina en q"
        (let ((curva (curva-c 7 origen cuatro)))
          (list (car (car curva)) (car (cdr (car (reverse curva))))))
        '((0 0) (4 0)))
(probar-aprox "largo de nivel 0" (largo-de-curva-c 0 origen cuatro) 4.0 1e-9)
(probar-aprox "largo de nivel 1" (largo-de-curva-c 1 origen cuatro) 5.656854249492381 1e-9)
(probar-aprox "largo de nivel 2" (largo-de-curva-c 2 origen cuatro) 8.0 1e-9)
(probar-aprox "largo de nivel 6" (largo-de-curva-c 6 origen cuatro) 32.0 1e-9)
(probar-aprox "largo de un segmento oblicuo, nivel 3"
              (largo-de-curva-c 3 origen (punto 3 4))
              14.142135623730951
              1e-9)
(probar "menor x de nivel 0" (menor-x-de-curva-c 0 origen cuatro) 0)
(probar "menor x de nivel 3" (menor-x-de-curva-c 3 origen cuatro) -1)
(probar "menor x de nivel 10" (menor-x-de-curva-c 10 origen cuatro) -15/8)
(probar "menor x, vertical, nivel 5" (menor-x-de-curva-c 5 origen (punto 0 4)) -7/2)
(probar "segmentos de la curva C de nivel 0" (segmentos-de-curva-c 0) 1)
(probar "segmentos de la curva C de nivel 10" (segmentos-de-curva-c 10) 1024)
(probar "segmentos de la curva C, como la lista"
        (segmentos-de-curva-c 7)
        (length (curva-c 7 origen cuatro)))
(probar "segmentos de Koch de nivel 0" (segmentos-de-curva-de-koch 0) 1)
(probar "segmentos de Koch de nivel 10" (segmentos-de-curva-de-koch 10) 1048576)
(probar "segmentos de Koch, como la lista"
        (segmentos-de-curva-de-koch 3)
        (length (curva-de-koch 3 (punto 0.0 0.0) (punto 3.0 0.0))))
;;; clasificar
; ¿Cómo crece cada cantidad, según el nivel n?
; opciones: constante, lineal, cuadrático, exponencial
"Los segmentos de la curva C." ; ⇒ exponencial
; 2^n: cada nivel duplica.
"Los segmentos de la curva de Koch." ; ⇒ exponencial
; 4^n: cada nivel cuadruplica. Las dos son exponenciales, con distinta base.
"Las llamadas de (largo-de-curva-c n p q)." ; ⇒ exponencial
; El mismo árbol que curva-c: 2^(n+1) - 1 llamadas, aunque no arme la lista.
"Las llamadas de segmentos-de-curva-c." ; ⇒ lineal
; Una por nivel: la cuenta no depende de los puntos, y las dos mitades cuentan lo mismo.
"La distancia en línea recta de p a q." ; ⇒ constante
; Las dos mitades se unen en p y en q, en cualquier nivel: la curva siempre conecta los mismos extremos.
