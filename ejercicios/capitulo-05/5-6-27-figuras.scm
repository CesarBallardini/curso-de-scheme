; fuentes: HtDP1e-ext-12, COMP210-S03-HW8-1, CS2500-S23-Lab8-4, DP-6.1-5
;;; propuesto
; Las figuras del ejercicio 4-1-01 son datos: no se dibujan. Una escena
; es una lista de figuras, que se dibujarían en ese orden: la primera
; queda al fondo. Ya están escritas la barrera de figuras, trasladada,
; los plegados, filtrar e intervalo. Ninguna función se llama a sí
; misma.
; A. circulos-de-radios: un círculo con ese centro por cada radio.
; B. trasladadas: las figuras movidas dx a la derecha y dy hacia arriba.
; C. radio-maximo: el mayor radio de los círculos de una lista de
;    figuras; 0 si no hay círculos.
; D. con-marca: la escena con un círculo de radio 1 en la posición
;    dada, al fondo (adelante de la lista). mundo-dibujado: la escena
;    con una marca por cada posición de una lista, en el orden de las
;    posiciones, todas al fondo; con con-marca y un plegado.
; E. con-figura-en: la escena con la figura en el lugar n (el 0 es el
;    fondo; n va de 0 al largo de la escena), sin recursión.
; (circulos-de-radios (crea-punto 0 0) '(1 2))
; ; ⇒ ((circulo (punto 0 0) 1) (circulo (punto 0 0) 2))
; (con-figura-en 'b 1 '(a c))                 ; ⇒ (a b c)

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Las figuras del ejercicio 4-1-01.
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

; firma: punto (lista-de numero) -> (lista-de figura)
(define (circulos-de-radios centro radios)
  ...)

; firma: (lista-de figura) numero numero -> (lista-de figura)
(define (trasladadas figuras dx dy)
  ...)

; firma: (lista-de figura) -> numero
(define (radio-maximo figuras)
  ...)

; firma: punto (lista-de figura) -> (lista-de figura)
(define (con-marca posicion escena)
  ...)

; firma: (lista-de punto) (lista-de figura) -> (lista-de figura)
(define (mundo-dibujado posiciones escena)
  ...)

; firma: figura natural (lista-de figura) -> (lista-de figura)
(define (con-figura-en figura n escena)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Las figuras del ejercicio 4-1-01.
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

; A. Un radio da un círculo: map, con una lambda que ve el centro.
; firma: punto (lista-de numero) -> (lista-de figura)
(define (circulos-de-radios centro radios)
  (map (lambda (r) (crea-circulo centro r)) radios))

; B. firma: (lista-de figura) numero numero -> (lista-de figura)
(define (trasladadas figuras dx dy)
  (map (lambda (f) (trasladada f dx dy)) figuras))

; C. Los círculos, sus radios, y el mayor; 0 es el centinela de la vacía.
; firma: (lista-de figura) -> numero
(define (radio-maximo figuras)
  (plegar-derecha max 0 (map circulo-radio (filtrar circulo? figuras))))

; D. firma: punto (lista-de figura) -> (lista-de figura)
(define (con-marca posicion escena)
  (cons (crea-circulo posicion 1) escena))

; con-marca recibe una posición y una escena, y da una escena: la firma
; (a b -> b) de plegar-derecha, con la escena como valor de partida.
; firma: (lista-de punto) (lista-de figura) -> (lista-de figura)
(define (mundo-dibujado posiciones escena)
  (plegar-derecha con-marca escena posiciones))

; E. Cada figura con su lugar, en un par; la nueva entra delante de la
; del lugar n. Si n es el largo, ninguna tiene ese lugar, y la nueva va
; en el valor de partida, al final.
; firma: figura natural (lista-de figura) -> (lista-de figura)
(define (con-figura-en figura n escena)
  (plegar-derecha (lambda (par resto)
                    (if (= (car par) n)
                        (cons figura (cons (cdr par) resto))
                        (cons (cdr par) resto)))
                  (if (= n (length escena)) (list figura) '())
                  (map cons (intervalo 0 (- (length escena) 1)) escena)))
;;; alternativa otras-combinaciones
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Las figuras del ejercicio 4-1-01.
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

; firma: punto (lista-de numero) -> (lista-de figura)
(define (circulos-de-radios centro radios)
  (plegar-derecha (lambda (r resto) (cons (crea-circulo centro r) resto)) '() radios))

; firma: (lista-de figura) numero numero -> (lista-de figura)
(define (trasladadas figuras dx dy)
  (plegar-derecha (lambda (f resto) (cons (trasladada f dx dy) resto)) '() figuras))

; Un solo plegado: la lambda mira si la figura es un círculo.
; firma: (lista-de figura) -> numero
(define (radio-maximo figuras)
  (plegar-izquierda (lambda (mayor f) (if (circulo? f) (max mayor (circulo-radio f)) mayor))
                    0
                    figuras))

; firma: punto (lista-de figura) -> (lista-de figura)
(define (con-marca posicion escena)
  (cons (crea-circulo posicion 1) escena))

; Las marcas, con map, delante de la escena.
; firma: (lista-de punto) (lista-de figura) -> (lista-de figura)
(define (mundo-dibujado posiciones escena)
  (append (map (lambda (p) (crea-circulo p 1)) posiciones) escena))

; Las de antes del lugar n, la nueva y la cola desde n (list-tail, de
; R5RS, sin recursión propia).
; firma: figura natural (lista-de figura) -> (lista-de figura)
(define (con-figura-en figura n escena)
  (append (map cdr (filtrar (lambda (par) (< (car par) n))
                            (map cons (intervalo 0 (- (length escena) 1)) escena)))
          (list figura)
          (list-tail escena n)))
;;; pruebas
(define origen (crea-punto 0 0))
(define escena
  (list (crea-rectangulo (crea-punto 0 0) 20 10)
        (crea-circulo (crea-punto 5 5) 3)
        (crea-circulo (crea-punto 12 4) 2)))
(probar "A: dos radios"
        (circulos-de-radios origen '(1 2))
        '((circulo (punto 0 0) 1) (circulo (punto 0 0) 2)))
(probar "A: otro centro, en orden"
        (circulos-de-radios (crea-punto 3 -1) '(5 1/2 4))
        (list (crea-circulo (crea-punto 3 -1) 5)
              (crea-circulo (crea-punto 3 -1) 1/2)
              (crea-circulo (crea-punto 3 -1) 4)))
(probar "A: sin radios" (circulos-de-radios origen '()) '())
(probar "B: la escena movida"
        (trasladadas escena 1 -2)
        (list (crea-rectangulo (crea-punto 1 -2) 20 10)
              (crea-circulo (crea-punto 6 3) 3)
              (crea-circulo (crea-punto 13 2) 2)))
(probar "B: sin moverse" (trasladadas escena 0 0) escena)
(probar "B: sin figuras" (trasladadas '() 4 4) '())
(probar "C: el mayor radio" (radio-maximo escena) 3)
(probar "C: el rectángulo no cuenta, aunque sea grande"
        (radio-maximo (list (crea-rectangulo origen 50 50) (crea-circulo origen 1/2)))
        1/2)
(probar "C: sin círculos" (radio-maximo (list (crea-rectangulo origen 2 2))) 0)
(probar "C: sin figuras" (radio-maximo '()) 0)
(probar "D: una marca"
        (con-marca (crea-punto 7 7) '())
        (list (crea-circulo (crea-punto 7 7) 1)))
(probar "D: la marca va al fondo" (cdr (con-marca origen escena)) escena)
(probar "D: dos posiciones"
        (mundo-dibujado (list (crea-punto 1 1) (crea-punto 2 3)) escena)
        (cons (crea-circulo (crea-punto 1 1) 1)
              (cons (crea-circulo (crea-punto 2 3) 1) escena)))
(probar "D: sin posiciones" (mundo-dibujado '() escena) escena)
(probar "D: sobre una escena vacía"
        (mundo-dibujado (list origen) '())
        (list (crea-circulo origen 1)))
(probar "E: en el medio" (con-figura-en 'b 1 '(a c)) '(a b c))
(probar "E: al fondo" (con-figura-en 'z 0 '(a b)) '(z a b))
(probar "E: al frente" (con-figura-en 'z 2 '(a b)) '(a b z))
(probar "E: en una escena vacía" (con-figura-en 'z 0 '()) '(z))
(probar "E: con figuras"
        (con-figura-en (crea-circulo origen 9) 2 escena)
        (list (car escena) (cadr escena) (crea-circulo origen 9) (caddr escena)))
