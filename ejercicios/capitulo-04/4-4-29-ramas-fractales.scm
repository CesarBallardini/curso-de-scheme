; fuentes: COMP210-S03-HW9
;;; propuesto
; Una planta fractal crece así: cada segmento de una punta echa brotes,
; uno por cada punto de un prototipo, ubicados con
; segmento-desde-extremo, que está escrita. Escribir:
; A. brotes, los segmentos que echa un segmento según un prototipo;
; B. crecido, la planta con un nivel más: cada segmento de una punta
;    pasa a ser una rama con sus brotes, con crecido-bosque para una
;    lista de plantas;
; C. fractal, la planta que resulta de hacer crecer n niveles un
;    segmento solo;
; D. segmentos, la lista de todos los segmentos de una planta, cada
;    uno antes que los de sus brotes, con segmentos-bosque.
; (brotes tronco en-v)
;   ; ⇒ ((segmento (punto 0 8) (punto 4 12))
;   ;    (segmento (punto 0 8) (punto -4 12)))
; (length (segmentos (fractal 4 tronco en-v)))  ; ⇒ 31

; Puntos y segmentos, de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

; firma: a -> booleano
(define (segmento? x)
  (and (pair? x) (eq? (car x) 'segmento)))

; Una planta es un segmento o una rama: (rama segmento brotes), un
; segmento con la lista de las plantas que crecen desde su extremo.
; firma: segmento (lista-de planta) -> planta
(define (crea-rama segmento brotes)
  (list 'rama segmento brotes))

; firma: planta -> segmento
(define (rama-segmento r)
  (cadr r))

; firma: planta -> (lista-de planta)
(define (rama-brotes r)
  (caddr r))

; firma: a -> booleano
(define (rama? x)
  (and (pair? x) (eq? (car x) 'rama)))

; El segmento que nace en el extremo de s y que está respecto de s como
; el segmento de (0, 0) a p está respecto del segmento unidad, de (0, 0)
; a (0, 1): p se lee con y a lo largo de s y con x hacia su derecha, y
; se mide en largos de s.
; firma: segmento punto -> segmento
(define (segmento-desde-extremo s p)
  (let ((x1 (punto-x (segmento-fin s)))
        (y1 (punto-y (segmento-fin s)))
        (dx (- (punto-x (segmento-fin s)) (punto-x (segmento-inicio s))))
        (dy (- (punto-y (segmento-fin s)) (punto-y (segmento-inicio s)))))
    (crea-segmento (segmento-fin s)
                   (crea-punto (+ x1 (* dy (punto-x p)) (* dx (punto-y p)))
                               (+ y1 (* dy (punto-y p)) (- (* dx (punto-x p))))))))

; Un tronco y un prototipo en V.
(define tronco (crea-segmento (crea-punto 0 0) (crea-punto 0 8)))
(define en-v (list (crea-punto 1/2 1/2) (crea-punto -1/2 1/2)))

; firma: segmento (lista-de punto) -> (lista-de segmento)
(define (brotes s prototipo)
  ...)

; firma: planta (lista-de punto) -> planta
(define (crecido a prototipo)
  ...)

; firma: (lista-de planta) (lista-de punto) -> (lista-de planta)
(define (crecido-bosque b prototipo)
  ...)

; firma: natural segmento (lista-de punto) -> planta
(define (fractal n s prototipo)
  ...)

; firma: planta -> (lista-de segmento)
(define (segmentos a)
  ...)

; firma: (lista-de planta) -> (lista-de segmento)
(define (segmentos-bosque b)
  ...)
;;; solucion
; Puntos y segmentos, de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

; firma: a -> booleano
(define (segmento? x)
  (and (pair? x) (eq? (car x) 'segmento)))

; Una planta es un segmento o una rama: (rama segmento brotes), un
; segmento con la lista de las plantas que crecen desde su extremo.
; firma: segmento (lista-de planta) -> planta
(define (crea-rama segmento brotes)
  (list 'rama segmento brotes))

; firma: planta -> segmento
(define (rama-segmento r)
  (cadr r))

; firma: planta -> (lista-de planta)
(define (rama-brotes r)
  (caddr r))

; firma: a -> booleano
(define (rama? x)
  (and (pair? x) (eq? (car x) 'rama)))

; El segmento que nace en el extremo de s y que está respecto de s como
; el segmento de (0, 0) a p está respecto del segmento unidad, de (0, 0)
; a (0, 1): p se lee con y a lo largo de s y con x hacia su derecha, y
; se mide en largos de s.
; firma: segmento punto -> segmento
(define (segmento-desde-extremo s p)
  (let ((x1 (punto-x (segmento-fin s)))
        (y1 (punto-y (segmento-fin s)))
        (dx (- (punto-x (segmento-fin s)) (punto-x (segmento-inicio s))))
        (dy (- (punto-y (segmento-fin s)) (punto-y (segmento-inicio s)))))
    (crea-segmento (segmento-fin s)
                   (crea-punto (+ x1 (* dy (punto-x p)) (* dx (punto-y p)))
                               (+ y1 (* dy (punto-y p)) (- (* dx (punto-x p))))))))

; Un tronco y un prototipo en V.
(define tronco (crea-segmento (crea-punto 0 0) (crea-punto 0 8)))
(define en-v (list (crea-punto 1/2 1/2) (crea-punto -1/2 1/2)))

; Un brote por punto del prototipo.
; firma: segmento (lista-de punto) -> (lista-de segmento)
(define (brotes s prototipo)
  (if (null? prototipo)
      '()
      (cons (segmento-desde-extremo s (car prototipo))
            (brotes s (cdr prototipo)))))

; Una punta es un segmento solo: echa sus brotes. Una rama conserva su
; segmento y hace crecer cada una de sus plantas.
; firma: planta (lista-de punto) -> planta
(define (crecido a prototipo)
  (if (segmento? a)
      (crea-rama a (brotes a prototipo))
      (crea-rama (rama-segmento a)
                 (crecido-bosque (rama-brotes a) prototipo))))

; firma: (lista-de planta) (lista-de punto) -> (lista-de planta)
(define (crecido-bosque b prototipo)
  (if (null? b)
      '()
      (cons (crecido (car b) prototipo)
            (crecido-bosque (cdr b) prototipo))))

; Cero niveles: el segmento solo. n niveles: los n - 1 anteriores, y uno
; más en las puntas.
; firma: natural segmento (lista-de punto) -> planta
(define (fractal n s prototipo)
  (if (= n 0)
      s
      (crecido (fractal (- n 1) s prototipo) prototipo)))

; firma: planta -> (lista-de segmento)
(define (segmentos a)
  (if (segmento? a)
      (list a)
      (cons (rama-segmento a)
            (segmentos-bosque (rama-brotes a)))))

; firma: (lista-de planta) -> (lista-de segmento)
(define (segmentos-bosque b)
  (if (null? b)
      '()
      (append (segmentos (car b))
              (segmentos-bosque (cdr b)))))
;;; alternativa desde-arriba
; Puntos y segmentos, de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

; firma: a -> booleano
(define (segmento? x)
  (and (pair? x) (eq? (car x) 'segmento)))

; Una planta es un segmento o una rama: (rama segmento brotes), un
; segmento con la lista de las plantas que crecen desde su extremo.
; firma: segmento (lista-de planta) -> planta
(define (crea-rama segmento brotes)
  (list 'rama segmento brotes))

; firma: planta -> segmento
(define (rama-segmento r)
  (cadr r))

; firma: planta -> (lista-de planta)
(define (rama-brotes r)
  (caddr r))

; firma: a -> booleano
(define (rama? x)
  (and (pair? x) (eq? (car x) 'rama)))

; El segmento que nace en el extremo de s y que está respecto de s como
; el segmento de (0, 0) a p está respecto del segmento unidad, de (0, 0)
; a (0, 1): p se lee con y a lo largo de s y con x hacia su derecha, y
; se mide en largos de s.
; firma: segmento punto -> segmento
(define (segmento-desde-extremo s p)
  (let ((x1 (punto-x (segmento-fin s)))
        (y1 (punto-y (segmento-fin s)))
        (dx (- (punto-x (segmento-fin s)) (punto-x (segmento-inicio s))))
        (dy (- (punto-y (segmento-fin s)) (punto-y (segmento-inicio s)))))
    (crea-segmento (segmento-fin s)
                   (crea-punto (+ x1 (* dy (punto-x p)) (* dx (punto-y p)))
                               (+ y1 (* dy (punto-y p)) (- (* dx (punto-x p))))))))

; Un tronco y un prototipo en V.
(define tronco (crea-segmento (crea-punto 0 0) (crea-punto 0 8)))
(define en-v (list (crea-punto 1/2 1/2) (crea-punto -1/2 1/2)))

; Un brote por punto del prototipo.
; firma: segmento (lista-de punto) -> (lista-de segmento)
(define (brotes s prototipo)
  (if (null? prototipo)
      '()
      (cons (segmento-desde-extremo s (car prototipo))
            (brotes s (cdr prototipo)))))

; Una punta es un segmento solo: echa sus brotes. Una rama conserva su
; segmento y hace crecer cada una de sus plantas.
; firma: planta (lista-de punto) -> planta
(define (crecido a prototipo)
  (if (segmento? a)
      (crea-rama a (brotes a prototipo))
      (crea-rama (rama-segmento a)
                 (crecido-bosque (rama-brotes a) prototipo))))

; firma: (lista-de planta) (lista-de punto) -> (lista-de planta)
(define (crecido-bosque b prototipo)
  (if (null? b)
      '()
      (cons (crecido (car b) prototipo)
            (crecido-bosque (cdr b) prototipo))))

; Desde arriba: el segmento, con sus brotes, cada uno hecho crecer n - 1
; niveles. Las puntas no se recorren de nuevo en cada nivel.
; firma: natural segmento (lista-de punto) -> planta
(define (fractal n s prototipo)
  (if (= n 0)
      s
      (crea-rama s (fractales (- n 1) (brotes s prototipo) prototipo))))

; firma: natural (lista-de segmento) (lista-de punto) -> (lista-de planta)
(define (fractales n l prototipo)
  (if (null? l)
      '()
      (cons (fractal n (car l) prototipo)
            (fractales n (cdr l) prototipo))))

; firma: planta -> (lista-de segmento)
(define (segmentos a)
  (if (segmento? a)
      (list a)
      (cons (rama-segmento a)
            (segmentos-bosque (rama-brotes a)))))

; firma: (lista-de planta) -> (lista-de segmento)
(define (segmentos-bosque b)
  (if (null? b)
      '()
      (append (segmentos (car b))
              (segmentos-bosque (cdr b)))))
;;; pruebas
(define tronco (crea-segmento (crea-punto 0 0) (crea-punto 0 8)))
(define en-v (list (crea-punto 1/2 1/2) (crea-punto -1/2 1/2)))
(define (seg x1 y1 x2 y2)
  (crea-segmento (crea-punto x1 y1) (crea-punto x2 y2)))
(probar "brotes: el tronco en V"
        (brotes tronco en-v)
        (list (seg 0 8 4 12) (seg 0 8 -4 12)))
(probar "brotes: un brote inclinado"
        (brotes (seg 0 8 4 12) en-v)
        (list (seg 4 12 8 12) (seg 4 12 4 16)))
(probar "brotes: con coordenadas racionales"
        (brotes (seg 0 3 1 5) (list (crea-punto 1/3 2/3)))
        (list (seg 1 5 7/3 6)))
(probar "brotes: un prototipo vacío no echa brotes"
        (brotes tronco '())
        '())
(probar "crecido: un segmento solo echa sus brotes"
        (crecido tronco en-v)
        (crea-rama tronco (list (seg 0 8 4 12) (seg 0 8 -4 12))))
(probar "crecido: una rama crece en las puntas"
        (crecido (crea-rama tronco (list (seg 0 8 4 12))) en-v)
        (crea-rama tronco
                   (list (crea-rama (seg 0 8 4 12)
                                    (list (seg 4 12 8 12) (seg 4 12 4 16))))))
(probar "crecido-bosque: sin plantas"
        (crecido-bosque '() en-v)
        '())
(probar "fractal: cero niveles es el segmento solo"
        (fractal 0 tronco en-v)
        tronco)
(probar "fractal: un nivel"
        (fractal 1 tronco en-v)
        (crea-rama tronco (list (seg 0 8 4 12) (seg 0 8 -4 12))))
(probar "fractal: crecer el de un nivel da el de dos"
        (crecido (fractal 1 tronco en-v) en-v)
        (fractal 2 tronco en-v))
(probar "segmentos: dos niveles, cada uno antes que sus brotes"
        (segmentos (fractal 2 tronco en-v))
        (list (seg 0 0 0 8)
              (seg 0 8 4 12) (seg 4 12 8 12) (seg 4 12 4 16)
              (seg 0 8 -4 12) (seg -4 12 -4 16) (seg -4 12 -8 12)))
(probar "segmentos: un segmento solo"
        (segmentos tronco)
        (list tronco))
(probar "segmentos: un prototipo de un punto, con racionales"
        (segmentos (fractal 2 (seg 0 0 0 3) (list (crea-punto 1/3 2/3))))
        (list (seg 0 0 0 3) (seg 0 3 1 5) (seg 1 5 7/3 6)))
(probar "segmentos: cuatro niveles en V son 1 + 2 + 4 + 8 + 16"
        (length (segmentos (fractal 4 tronco en-v)))
        31)
(probar "segmentos: tres niveles con tres brotes son 1 + 3 + 9 + 27"
        (length (segmentos (fractal 3 tronco
                                    (list (crea-punto 1/2 1/2) (crea-punto 0 1/2)
                                          (crea-punto -1/2 1/2)))))
        40)
(probar "segmentos-bosque: sin plantas"
        (segmentos-bosque '())
        '())
(define (crea-rama segmento brotes)
  (list 'rama brotes segmento))
(define (rama-segmento r)
  (caddr r))
(define (rama-brotes r)
  (cadr r))
(probar "con la rama en otro orden: la rama se escribe distinto"
        (crea-rama tronco '())
        (list 'rama '() tronco))
(probar "con la rama en otro orden: crecido"
        (crecido (crea-rama tronco (list (seg 0 8 4 12))) en-v)
        (crea-rama tronco
                   (list (crea-rama (seg 0 8 4 12)
                                    (list (seg 4 12 8 12) (seg 4 12 4 16))))))
(probar "con la rama en otro orden: segmentos"
        (segmentos (fractal 2 tronco en-v))
        (list (seg 0 0 0 8)
              (seg 0 8 4 12) (seg 4 12 8 12) (seg 4 12 4 16)
              (seg 0 8 -4 12) (seg -4 12 -4 16) (seg -4 12 -8 12)))
