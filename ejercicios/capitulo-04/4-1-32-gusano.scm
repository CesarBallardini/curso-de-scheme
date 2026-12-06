; fuentes: HtDP2e-ej-217, HtDP2e-ej-218
;;; propuesto
; Un gusano se mueve por un tablero de ancho por alto casillas: x va de 0
; a ancho - 1, e y de 0 a alto - 1, hacia arriba. El gusano es
; (gusano direccion segmentos): la dirección es uno de los símbolos
; norte, sur, este y oeste, y los segmentos son una lista no vacía de
; puntos, la cabeza primero. El constructor, los selectores, el punto y
; dos funciones del capítulo 3, sin-ultimo y pertenece?, ya están
; escritos. Escribir:
; - gusano-movido: el gusano un instante después. La cabeza avanza una
;   casilla en su dirección, y cada segmento pasa al lugar del anterior:
;   el último lugar queda libre.
; - choco-con-la-pared?: si la cabeza quedó fuera del tablero;
; - choco-consigo?: si la cabeza está en el lugar de otro segmento;
; - choco?: si pasó cualquiera de las dos cosas.
; (gusano-movido (crea-gusano 'este (list (crea-punto 2 2) (crea-punto 1 2))))
; ; ⇒ (gusano este ((punto 3 2) (punto 2 2)))

(define ancho 10)
(define alto 8)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: simbolo (lista-de punto) -> gusano
(define (crea-gusano direccion segmentos)
  (list 'gusano direccion segmentos))

; firma: gusano -> simbolo
(define (gusano-direccion g)
  (cadr g))

; firma: gusano -> (lista-de punto)
(define (gusano-segmentos g)
  (caddr g))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: gusano -> gusano
(define (gusano-movido g)
  ...)

; firma: gusano -> booleano
(define (choco-con-la-pared? g)
  ...)

; firma: gusano -> booleano
(define (choco-consigo? g)
  ...)

; firma: gusano -> booleano
(define (choco? g)
  ...)
;;; solucion
(define ancho 10)
(define alto 8)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: simbolo (lista-de punto) -> gusano
(define (crea-gusano direccion segmentos)
  (list 'gusano direccion segmentos))

; firma: gusano -> simbolo
(define (gusano-direccion g)
  (cadr g))

; firma: gusano -> (lista-de punto)
(define (gusano-segmentos g)
  (caddr g))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; La casilla vecina de p en la dirección dada.
; firma: punto simbolo -> punto
(define (vecino p direccion)
  (case direccion
    ((norte) (punto-desplazado p 0 1))
    ((sur) (punto-desplazado p 0 -1))
    ((este) (punto-desplazado p 1 0))
    ((oeste) (punto-desplazado p -1 0))))

; Una cabeza nueva adelante, y el último segmento afuera: los del medio
; no se tocan, y quedan cada uno en el lugar del anterior.
; firma: gusano -> gusano
(define (gusano-movido g)
  (let ((segmentos (gusano-segmentos g)))
    (crea-gusano (gusano-direccion g)
                 (cons (vecino (car segmentos) (gusano-direccion g))
                       (sin-ultimo segmentos)))))

; firma: gusano -> punto
(define (cabeza g)
  (car (gusano-segmentos g)))

; firma: gusano -> booleano
(define (choco-con-la-pared? g)
  (let ((x (punto-x (cabeza g)))
        (y (punto-y (cabeza g))))
    (not (and (<= 0 x (- ancho 1))
              (<= 0 y (- alto 1))))))

; firma: gusano -> booleano
(define (choco-consigo? g)
  (pertenece? (cabeza g) (cdr (gusano-segmentos g))))

; firma: gusano -> booleano
(define (choco? g)
  (or (choco-con-la-pared? g) (choco-consigo? g)))
;;; alternativa segmento-a-segmento
(define ancho 10)
(define alto 8)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: simbolo (lista-de punto) -> gusano
(define (crea-gusano direccion segmentos)
  (list 'gusano direccion segmentos))

; firma: gusano -> simbolo
(define (gusano-direccion g)
  (cadr g))

; firma: gusano -> (lista-de punto)
(define (gusano-segmentos g)
  (caddr g))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; El paso de cada dirección, como una lista (dx dy).
; firma: simbolo -> (lista-de entero)
(define (paso-hacia direccion)
  (case direccion
    ((norte) '(0 1))
    ((sur) '(0 -1))
    ((este) '(1 0))
    ((oeste) '(-1 0))))

; corridos: cada segmento va al lugar que deja libre el anterior. El
; primero va a nuevo; el segundo, al lugar que tenía el primero; y así.
; El último lugar no lo ocupa nadie.
; firma: punto (lista-no-vacia-de punto) -> (lista-de punto)
(define (corridos nuevo segmentos)
  (if (null? (cdr segmentos))
      (list nuevo)
      (cons nuevo (corridos (car segmentos) (cdr segmentos)))))

; firma: gusano -> gusano
(define (gusano-movido g)
  (let ((paso (paso-hacia (gusano-direccion g)))
        (segmentos (gusano-segmentos g)))
    (crea-gusano (gusano-direccion g)
                 (corridos (punto-desplazado (car segmentos) (car paso) (cadr paso))
                           segmentos))))

; firma: punto -> booleano
(define (en-el-tablero? p)
  (and (>= (punto-x p) 0) (< (punto-x p) ancho)
       (>= (punto-y p) 0) (< (punto-y p) alto)))

; firma: gusano -> booleano
(define (choco-con-la-pared? g)
  (not (en-el-tablero? (car (gusano-segmentos g)))))

; firma: gusano -> booleano
(define (choco-consigo? g)
  (pertenece? (car (gusano-segmentos g)) (cdr (gusano-segmentos g))))

; firma: gusano -> booleano
(define (choco? g)
  (or (choco-con-la-pared? g) (choco-consigo? g)))
;;; pruebas
(define recto
  (crea-gusano 'este (list (crea-punto 2 2) (crea-punto 1 2) (crea-punto 0 2))))

(probar "avanzar al este"
        (gusano-movido recto)
        (crea-gusano 'este (list (crea-punto 3 2) (crea-punto 2 2) (crea-punto 1 2))))
(probar "doblar al norte"
        (gusano-movido (crea-gusano 'norte (list (crea-punto 2 2) (crea-punto 1 2) (crea-punto 0 2))))
        (crea-gusano 'norte (list (crea-punto 2 3) (crea-punto 2 2) (crea-punto 1 2))))
(probar "un gusano de un segmento"
        (gusano-movido (crea-gusano 'oeste (list (crea-punto 4 4))))
        (crea-gusano 'oeste (list (crea-punto 3 4))))
(probar "dos instantes al sur"
        (gusano-movido (gusano-movido (crea-gusano 'sur (list (crea-punto 5 5) (crea-punto 5 6)))))
        (crea-gusano 'sur (list (crea-punto 5 3) (crea-punto 5 4))))
(probar "el largo no cambia"
        (length (gusano-segmentos (gusano-movido recto)))
        3)
(probar "el gusano original no cambia"
        (let ((movido (gusano-movido recto)))
          (list (car (gusano-segmentos recto)) (car (gusano-segmentos movido))))
        (list (crea-punto 2 2) (crea-punto 3 2)))

(probar "adentro del tablero" (choco-con-la-pared? recto) #f)
(probar "la esquina de arriba a la derecha"
        (choco-con-la-pared? (crea-gusano 'este (list (crea-punto 9 7))))
        #f)
(probar "pasó el borde derecho" (choco-con-la-pared? (crea-gusano 'este (list (crea-punto 10 3)))) #t)
(probar "pasó el borde de abajo" (choco-con-la-pared? (crea-gusano 'sur (list (crea-punto 3 -1)))) #t)
(probar "pasó el borde de arriba" (choco-con-la-pared? (crea-gusano 'norte (list (crea-punto 3 8)))) #t)
(probar "pasó el borde izquierdo" (choco-con-la-pared? (crea-gusano 'oeste (list (crea-punto -1 0)))) #t)

(define enroscado
  (crea-gusano 'sur
               (list (crea-punto 2 2) (crea-punto 3 2) (crea-punto 3 1)
                     (crea-punto 2 1) (crea-punto 1 1))))
(define cuadrado
  (crea-gusano 'sur
               (list (crea-punto 2 2) (crea-punto 3 2) (crea-punto 3 1) (crea-punto 2 1))))

(probar "un gusano recto no se choca" (choco-consigo? recto) #f)
(probar "enroscado, todavía no" (choco-consigo? enroscado) #f)
(probar "enroscado, se muerde" (choco-consigo? (gusano-movido enroscado)) #t)
(probar "la cola se fue a tiempo" (choco-consigo? (gusano-movido cuadrado)) #f)
(probar "choco? por la pared"
        (choco? (gusano-movido (crea-gusano 'oeste (list (crea-punto 0 5) (crea-punto 1 5)))))
        #t)
(probar "choco? consigo" (choco? (gusano-movido enroscado)) #t)
(probar "choco? sin chocar" (choco? (gusano-movido recto)) #f)
