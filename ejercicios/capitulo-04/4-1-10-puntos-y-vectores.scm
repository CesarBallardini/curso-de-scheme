; fuentes: L8-ej7, CA-6.23, HtDP2e-ej-64, HtDP2e-mp-5.6-b, CS2500-S23-Lab10-4, L8-ej6
;;; propuesto
; Parte A. Un punto del plano es también un vector: la flecha que va del
; origen al punto. Con el punto del texto, escribir usando solo
; crea-punto, punto-x y punto-y:
; - suma-de-puntos: la suma de dos vectores, coordenada a coordenada;
; - resta-de-puntos: el primero menos el segundo;
; - punto-escalado: el vector multiplicado por un número k;
; - punto-rotado: el vector girado un cuarto de vuelta, en sentido
;   contrario a las agujas del reloj: (x, y) pasa a ser (-y, x);
; - distancia-manhattan: la distancia del punto al origen caminando por
;   calles, |x| + |y|;
; - punto-movido: el punto movido una distancia en una dirección, que es
;   uno de los símbolos arriba, abajo, izquierda o derecha.
; (suma-de-puntos (crea-punto 1 2) (crea-punto 3 -5)) ; ⇒ (punto 4 -3)
; (punto-rotado (crea-punto 3 1)) ; ⇒ (punto -1 3)
; (punto-movido (crea-punto 3 1) 'izquierda 5) ; ⇒ (punto -2 1)
;
; Parte B. Un vector del espacio se arma con crea-vector-3d y se lee con
; vector-3d-x, vector-3d-y y vector-3d-z. Escribir primero, solo con esas
; cuatro funciones, suma-3d, producto-escalar (la suma de los productos
; de las coordenadas) y escalado-3d. Después, elegir una representación
; y escribir el constructor y los tres selectores.
; (producto-escalar (crea-vector-3d 1 2 3) (crea-vector-3d 4 0 -1)) ; ⇒ 1

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> punto
(define (suma-de-puntos p q)
  ...)

; firma: punto punto -> punto
(define (resta-de-puntos p q)
  ...)

; firma: punto numero -> punto
(define (punto-escalado p k)
  ...)

; firma: punto -> punto
(define (punto-rotado p)
  ...)

; firma: punto -> numero
(define (distancia-manhattan p)
  ...)

; firma: punto simbolo numero -> punto
(define (punto-movido p direccion distancia)
  ...)

; Parte B.
; firma: vector-3d vector-3d -> vector-3d
(define (suma-3d u v)
  ...)

; firma: vector-3d vector-3d -> numero
(define (producto-escalar u v)
  ...)

; firma: vector-3d numero -> vector-3d
(define (escalado-3d u k)
  ...)

; firma: numero numero numero -> vector-3d
(define (crea-vector-3d x y z)
  ...)

; firma: vector-3d -> numero
(define (vector-3d-x v)
  ...)

; firma: vector-3d -> numero
(define (vector-3d-y v)
  ...)

; firma: vector-3d -> numero
(define (vector-3d-z v)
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

; firma: punto punto -> punto
(define (suma-de-puntos p q)
  (crea-punto (+ (punto-x p) (punto-x q))
              (+ (punto-y p) (punto-y q))))

; firma: punto punto -> punto
(define (resta-de-puntos p q)
  (crea-punto (- (punto-x p) (punto-x q))
              (- (punto-y p) (punto-y q))))

; firma: punto numero -> punto
(define (punto-escalado p k)
  (crea-punto (* k (punto-x p)) (* k (punto-y p))))

; firma: punto -> punto
(define (punto-rotado p)
  (crea-punto (- (punto-y p)) (punto-x p)))

; firma: punto -> numero
(define (distancia-manhattan p)
  (+ (abs (punto-x p)) (abs (punto-y p))))

; El punto-desplazado del texto: cada dirección es un desplazamiento.
; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: punto simbolo numero -> punto
(define (punto-movido p direccion distancia)
  (case direccion
    ((arriba) (punto-desplazado p 0 distancia))
    ((abajo) (punto-desplazado p 0 (- distancia)))
    ((derecha) (punto-desplazado p distancia 0))
    ((izquierda) (punto-desplazado p (- distancia) 0))))

; Parte B: las operaciones, escritas antes que la representación.
; firma: vector-3d vector-3d -> vector-3d
(define (suma-3d u v)
  (crea-vector-3d (+ (vector-3d-x u) (vector-3d-x v))
                  (+ (vector-3d-y u) (vector-3d-y v))
                  (+ (vector-3d-z u) (vector-3d-z v))))

; firma: vector-3d vector-3d -> numero
(define (producto-escalar u v)
  (+ (* (vector-3d-x u) (vector-3d-x v))
     (* (vector-3d-y u) (vector-3d-y v))
     (* (vector-3d-z u) (vector-3d-z v))))

; firma: vector-3d numero -> vector-3d
(define (escalado-3d u k)
  (crea-vector-3d (* k (vector-3d-x u))
                  (* k (vector-3d-y u))
                  (* k (vector-3d-z u))))

; La representación elegida: una lista etiquetada, como el punto.
; firma: numero numero numero -> vector-3d
(define (crea-vector-3d x y z)
  (list 'vector-3d x y z))

; firma: vector-3d -> numero
(define (vector-3d-x v)
  (cadr v))

; firma: vector-3d -> numero
(define (vector-3d-y v)
  (caddr v))

; firma: vector-3d -> numero
(define (vector-3d-z v)
  (cadddr v))
;;; alternativa con-pares
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> punto
(define (suma-de-puntos p q)
  (crea-punto (+ (punto-x p) (punto-x q))
              (+ (punto-y p) (punto-y q))))

; firma: punto numero -> punto
(define (punto-escalado p k)
  (crea-punto (* k (punto-x p)) (* k (punto-y p))))

; Restar es sumar el opuesto, y el opuesto es el vector escalado por -1.
; firma: punto punto -> punto
(define (resta-de-puntos p q)
  (suma-de-puntos p (punto-escalado q -1)))

; firma: punto -> punto
(define (punto-rotado p)
  (crea-punto (- (punto-y p)) (punto-x p)))

; firma: punto -> numero
(define (distancia-manhattan p)
  (+ (abs (punto-x p)) (abs (punto-y p))))

; Moverse es sumar un vector: la dirección elige un vector de largo 1, y
; la distancia lo escala.
; firma: simbolo -> punto
(define (vector-de-direccion direccion)
  (case direccion
    ((arriba) (crea-punto 0 1))
    ((abajo) (crea-punto 0 -1))
    ((derecha) (crea-punto 1 0))
    ((izquierda) (crea-punto -1 0))))

; firma: punto simbolo numero -> punto
(define (punto-movido p direccion distancia)
  (suma-de-puntos p (punto-escalado (vector-de-direccion direccion) distancia)))

; firma: vector-3d vector-3d -> vector-3d
(define (suma-3d u v)
  (crea-vector-3d (+ (vector-3d-x u) (vector-3d-x v))
                  (+ (vector-3d-y u) (vector-3d-y v))
                  (+ (vector-3d-z u) (vector-3d-z v))))

; firma: vector-3d vector-3d -> numero
(define (producto-escalar u v)
  (+ (* (vector-3d-x u) (vector-3d-x v))
     (* (vector-3d-y u) (vector-3d-y v))
     (* (vector-3d-z u) (vector-3d-z v))))

; firma: vector-3d numero -> vector-3d
(define (escalado-3d u k)
  (crea-vector-3d (* k (vector-3d-x u))
                  (* k (vector-3d-y u))
                  (* k (vector-3d-z u))))

; Otra representación: tres números en dos pares, como los tres montones
; del ejercicio 4-1-03. Las operaciones de arriba no cambian.
; firma: numero numero numero -> vector-3d
(define (crea-vector-3d x y z)
  (cons x (cons y z)))

; firma: vector-3d -> numero
(define (vector-3d-x v)
  (car v))

; firma: vector-3d -> numero
(define (vector-3d-y v)
  (cadr v))

; firma: vector-3d -> numero
(define (vector-3d-z v)
  (cddr v))
;;; pruebas
(define a (crea-punto 1 2))
(define b (crea-punto 3 -5))

(probar "la suma" (suma-de-puntos a b) (crea-punto 4 -3))
(probar "sumar el origen" (suma-de-puntos (crea-punto 0 0) b) b)
(probar "la resta" (resta-de-puntos a b) (crea-punto -2 7))
(probar "restar un punto de sí mismo" (resta-de-puntos b b) (crea-punto 0 0))
(probar "escalar" (punto-escalado a 3) (crea-punto 3 6))
(probar "escalar por una fracción" (punto-escalado b 1/2) (crea-punto 3/2 -5/2))
(probar "rotar" (punto-rotado (crea-punto 3 1)) (crea-punto -1 3))
(probar "cuatro rotaciones vuelven al punto"
        (punto-rotado (punto-rotado (punto-rotado (punto-rotado b))))
        b)
(probar "Manhattan" (distancia-manhattan a) 3)
(probar "Manhattan con negativos" (distancia-manhattan (crea-punto -4 -2)) 6)
(probar "mover arriba" (punto-movido a 'arriba 5) (crea-punto 1 7))
(probar "mover abajo" (punto-movido a 'abajo 5) (crea-punto 1 -3))
(probar "mover a la derecha" (punto-movido (crea-punto 3 1) 'derecha 2) (crea-punto 5 1))
(probar "mover a la izquierda" (punto-movido (crea-punto 3 1) 'izquierda 5) (crea-punto -2 1))
(probar "el original no cambia"
        (let ((movido (punto-movido a 'arriba 1)))
          (list (punto-y movido) (punto-y a)))
        '(3 2))

; Las funciones de la parte A, sin cambiar una letra, con la
; representación del ejercicio 1-5-03: una lista de dos números, sin
; etiqueta.
(define (crea-punto x y)
  (list x y))
(define (punto-x p)
  (car p))
(define (punto-y p)
  (cadr p))

(define a (crea-punto 1 2))
(define b (crea-punto 3 -5))

(probar "con la lista de 1-5-03: la representación cambió" a '(1 2))
(probar "con la lista de 1-5-03: la suma" (suma-de-puntos a b) '(4 -3))
(probar "con la lista de 1-5-03: la resta" (resta-de-puntos a b) '(-2 7))
(probar "con la lista de 1-5-03: escalar" (punto-escalado a 3) '(3 6))
(probar "con la lista de 1-5-03: rotar" (punto-rotado (crea-punto 3 1)) '(-1 3))
(probar "con la lista de 1-5-03: Manhattan" (distancia-manhattan (crea-punto -4 -2)) 6)
(probar "con la lista de 1-5-03: mover a la izquierda"
        (punto-movido (crea-punto 3 1) 'izquierda 5)
        '(-2 1))

; La parte B, solo a través de los selectores: vale cualquier
; representación.
(define (coordenadas v)
  (list (vector-3d-x v) (vector-3d-y v) (vector-3d-z v)))
(define u (crea-vector-3d 1 2 3))
(define v (crea-vector-3d 4 0 -1))

(probar "B: cada selector da su coordenada" (coordenadas (crea-vector-3d 7 8 9)) '(7 8 9))
(probar "B: la suma" (coordenadas (suma-3d u v)) '(5 2 2))
(probar "B: el producto escalar" (producto-escalar u v) 1)
(probar "B: dos vectores perpendiculares"
        (producto-escalar (crea-vector-3d 1 0 0) (crea-vector-3d 0 5 0))
        0)
(probar "B: el producto escalar de un vector consigo mismo" (producto-escalar u u) 14)
(probar "B: escalar" (coordenadas (escalado-3d u -2)) '(-2 -4 -6))
(probar "B: escalar y sumar" (coordenadas (suma-3d u (escalado-3d v 1/2))) '(3 2 5/2))
