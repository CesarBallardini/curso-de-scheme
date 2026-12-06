; fuentes: COMP210-S03-HW2-3, CA-9.19, HtDP1e-ext-2, HtDP1e-ext-4, DP-ej-choque, MIC-ej-selectores
;;; propuesto
; Una figura es un círculo, (circulo centro radio), o un rectángulo de
; lados paralelos a los ejes, (rectangulo esquina ancho alto), con la
; esquina de abajo a la izquierda. El centro y la esquina son puntos.
; Los constructores, los selectores y los predicados ya están escritos.
; Escribir:
; - perimetro: el perímetro de la figura;
; - area: su área;
; - contiene?: si el punto está dentro de la figura o en su borde;
; - trasladada: la figura movida dx a la derecha y dy hacia arriba.
; Fuera de los selectores, nada de car ni cdr sobre una figura o un punto.
; (perimetro (crea-rectangulo (crea-punto 0 0) 4 3)) ; ⇒ 14
; (contiene? (crea-circulo (crea-punto 1 1) 2) (crea-punto 3 1)) ; ⇒ #t
; (trasladada (crea-circulo (crea-punto 1 1) 2) 2 -1)
; ; ⇒ (circulo (punto 3 0) 2)

(define pi 3.141592653589793)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero -> figura
(define (crea-circulo centro radio)
  (list 'circulo centro radio))

; firma: a -> booleano
(define (circulo? x)
  (and (pair? x) (eq? (car x) 'circulo)))

; firma: figura -> punto
(define (circulo-centro c)
  (cadr c))

; firma: figura -> numero
(define (circulo-radio c)
  (caddr c))

; firma: punto numero numero -> figura
(define (crea-rectangulo esquina ancho alto)
  (list 'rectangulo esquina ancho alto))

; firma: a -> booleano
(define (rectangulo? x)
  (and (pair? x) (eq? (car x) 'rectangulo)))

; firma: figura -> punto
(define (rectangulo-esquina r)
  (cadr r))

; firma: figura -> numero
(define (rectangulo-ancho r)
  (caddr r))

; firma: figura -> numero
(define (rectangulo-alto r)
  (cadddr r))

; firma: figura -> numero
(define (perimetro f)
  ...)

; firma: figura -> numero
(define (area f)
  ...)

; firma: figura punto -> booleano
(define (contiene? f p)
  ...)

; firma: figura numero numero -> figura
(define (trasladada f dx dy)
  ...)
;;; solucion
(define pi 3.141592653589793)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero -> figura
(define (crea-circulo centro radio)
  (list 'circulo centro radio))

; firma: a -> booleano
(define (circulo? x)
  (and (pair? x) (eq? (car x) 'circulo)))

; firma: figura -> punto
(define (circulo-centro c)
  (cadr c))

; firma: figura -> numero
(define (circulo-radio c)
  (caddr c))

; firma: punto numero numero -> figura
(define (crea-rectangulo esquina ancho alto)
  (list 'rectangulo esquina ancho alto))

; firma: a -> booleano
(define (rectangulo? x)
  (and (pair? x) (eq? (car x) 'rectangulo)))

; firma: figura -> punto
(define (rectangulo-esquina r)
  (cadr r))

; firma: figura -> numero
(define (rectangulo-ancho r)
  (caddr r))

; firma: figura -> numero
(define (rectangulo-alto r)
  (cadddr r))

; Una cláusula por variante, en las cuatro.
; firma: figura -> numero
(define (perimetro f)
  (cond ((circulo? f) (* 2 pi (circulo-radio f)))
        ((rectangulo? f) (* 2 (+ (rectangulo-ancho f) (rectangulo-alto f))))))

; firma: figura -> numero
(define (area f)
  (cond ((circulo? f) (* pi (circulo-radio f) (circulo-radio f)))
        ((rectangulo? f) (* (rectangulo-ancho f) (rectangulo-alto f)))))

; El círculo compara cuadrados, sin raíz: la distancia al centro es a lo
; sumo el radio si su cuadrado es a lo sumo el cuadrado del radio.
; firma: figura punto -> booleano
(define (contiene? f p)
  (cond ((circulo? f)
         (let ((dx (- (punto-x p) (punto-x (circulo-centro f))))
               (dy (- (punto-y p) (punto-y (circulo-centro f)))))
           (<= (+ (* dx dx) (* dy dy))
               (* (circulo-radio f) (circulo-radio f)))))
        ((rectangulo? f)
         (let ((x0 (punto-x (rectangulo-esquina f)))
               (y0 (punto-y (rectangulo-esquina f))))
           (and (<= x0 (punto-x p) (+ x0 (rectangulo-ancho f)))
                (<= y0 (punto-y p) (+ y0 (rectangulo-alto f))))))))

; Trasladar es mover el centro o la esquina; el resto se copia.
; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: figura numero numero -> figura
(define (trasladada f dx dy)
  (cond ((circulo? f)
         (crea-circulo (punto-desplazado (circulo-centro f) dx dy)
                       (circulo-radio f)))
        ((rectangulo? f)
         (crea-rectangulo (punto-desplazado (rectangulo-esquina f) dx dy)
                          (rectangulo-ancho f)
                          (rectangulo-alto f)))))
;;; alternativa por-variante
(define pi 3.141592653589793)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero -> figura
(define (crea-circulo centro radio)
  (list 'circulo centro radio))

; firma: a -> booleano
(define (circulo? x)
  (and (pair? x) (eq? (car x) 'circulo)))

; firma: figura -> punto
(define (circulo-centro c)
  (cadr c))

; firma: figura -> numero
(define (circulo-radio c)
  (caddr c))

; firma: punto numero numero -> figura
(define (crea-rectangulo esquina ancho alto)
  (list 'rectangulo esquina ancho alto))

; firma: a -> booleano
(define (rectangulo? x)
  (and (pair? x) (eq? (car x) 'rectangulo)))

; firma: figura -> punto
(define (rectangulo-esquina r)
  (cadr r))

; firma: figura -> numero
(define (rectangulo-ancho r)
  (caddr r))

; firma: figura -> numero
(define (rectangulo-alto r)
  (cadddr r))

; Cada variante tiene sus propias funciones, y las genéricas solo
; despachan. Agregar una operación es escribir una función por variante
; y una línea por variante en la genérica.
; firma: numero numero numero -> booleano
(define (entre? a x b)
  (and (<= a x) (<= x b)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: figura -> numero
(define (perimetro-de-circulo c)
  (* 2 pi (circulo-radio c)))

; firma: figura -> numero
(define (perimetro-de-rectangulo r)
  (* 2 (+ (rectangulo-ancho r) (rectangulo-alto r))))

; firma: figura -> numero
(define (area-de-circulo c)
  (* pi (cuadrado (circulo-radio c))))

; firma: figura -> numero
(define (area-de-rectangulo r)
  (* (rectangulo-ancho r) (rectangulo-alto r)))

; firma: figura punto -> booleano
(define (circulo-contiene? c p)
  (<= (+ (cuadrado (- (punto-x p) (punto-x (circulo-centro c))))
         (cuadrado (- (punto-y p) (punto-y (circulo-centro c)))))
      (cuadrado (circulo-radio c))))

; firma: figura punto -> booleano
(define (rectangulo-contiene? r p)
  (and (entre? (punto-x (rectangulo-esquina r))
               (punto-x p)
               (+ (punto-x (rectangulo-esquina r)) (rectangulo-ancho r)))
       (entre? (punto-y (rectangulo-esquina r))
               (punto-y p)
               (+ (punto-y (rectangulo-esquina r)) (rectangulo-alto r)))))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: figura numero numero -> figura
(define (circulo-trasladado c dx dy)
  (crea-circulo (punto-desplazado (circulo-centro c) dx dy) (circulo-radio c)))

; firma: figura numero numero -> figura
(define (rectangulo-trasladado r dx dy)
  (crea-rectangulo (punto-desplazado (rectangulo-esquina r) dx dy)
                   (rectangulo-ancho r)
                   (rectangulo-alto r)))

; firma: figura -> numero
(define (perimetro f)
  (if (circulo? f) (perimetro-de-circulo f) (perimetro-de-rectangulo f)))

; firma: figura -> numero
(define (area f)
  (if (circulo? f) (area-de-circulo f) (area-de-rectangulo f)))

; firma: figura punto -> booleano
(define (contiene? f p)
  (if (circulo? f) (circulo-contiene? f p) (rectangulo-contiene? f p)))

; firma: figura numero numero -> figura
(define (trasladada f dx dy)
  (if (circulo? f) (circulo-trasladado f dx dy) (rectangulo-trasladado f dx dy)))
;;; pruebas
(define rueda (crea-circulo (crea-punto 1 1) 2))
(define mesa (crea-rectangulo (crea-punto 0 0) 4 3))

(probar "perímetro de un rectángulo" (perimetro mesa) 14)
(probar "perímetro de un rectángulo corrido" (perimetro (crea-rectangulo (crea-punto -2 5) 1 6)) 14)
(probar-aprox "perímetro de un círculo" (perimetro rueda) 12.566370614359172 1e-9)
(probar "área de un rectángulo" (area mesa) 12)
(probar-aprox "área de un círculo" (area (crea-circulo (crea-punto 0 0) 3)) 28.274333882308138 1e-9)
(probar "el círculo contiene su centro" (contiene? rueda (crea-punto 1 1)) #t)
(probar "un punto del borde del círculo" (contiene? rueda (crea-punto 3 1)) #t)
(probar "un punto adentro del círculo" (contiene? rueda (crea-punto 2 2)) #t)
(probar "afuera del círculo, aunque dentro de su cuadrado" (contiene? rueda (crea-punto 3 3)) #f)
(probar "una esquina del rectángulo" (contiene? mesa (crea-punto 4 3)) #t)
(probar "adentro del rectángulo" (contiene? mesa (crea-punto 1 2)) #t)
(probar "a la derecha del rectángulo" (contiene? mesa (crea-punto 5 1)) #f)
(probar "debajo del rectángulo" (contiene? mesa (crea-punto 2 -1)) #f)
(probar "el círculo trasladado" (trasladada rueda 2 -1) (crea-circulo (crea-punto 3 0) 2))
(probar "el rectángulo trasladado" (trasladada mesa 1 1) (crea-rectangulo (crea-punto 1 1) 4 3))
(probar "trasladar no cambia el área" (area (trasladada mesa 7 7)) 12)
(probar "el original no cambia"
        (let ((movida (trasladada mesa 5 5)))
          (list (contiene? mesa (crea-punto 1 1)) (contiene? movida (crea-punto 1 1))))
        '(#t #f))
