; fuentes: ROJ-P7
;;; propuesto
; Un racional se codifica como un par (numerador, denominador): el
; numerador es un entero del ejercicio 6-6-15 y el denominador, un
; natural de MacLennan distinto de cero. Las fracciones no se
; simplifican: 1/2 + 1/2 es 4/4. Escribir:
; - crea-racional, que recibe el numerador y el denominador ya
;   codificados, y los selectores numerador y denominador;
; - racional-codificado, que recibe dos enteros de Scheme, n y d > 0, y
;   devuelve el racional n/d, y como-racional, el número de Scheme
;   (/ n d);
; - suma-racional, resta-racional, producto-racional y
;   cociente-racional (con el divisor distinto de cero), sin currificar.
;    (como-racional (suma-racional (racional-codificado 1 2)
;                                  (racional-codificado 1 3)))   ; ⇒ 5/6

; Booleanos, del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; Pares, del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Naturales de MacLennan, del ejercicio 6-6-04.
; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; La suma, del ejercicio 6-6-04; la resta (truncada en cero), el
; producto y menor?, como en el ejercicio 6-6-10.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Los enteros con signo, del ejercicio 6-6-15: un par (signo, magnitud),
; con el signo verdadero si el entero es negativo; el cero, nunca negativo.
; firma: booleano-codificado natural-codificado -> entero-codificado
(define (crea-entero negativo m)
  ((par ((y negativo) (no (cero? m)))) m))

; firma: entero-codificado -> booleano-codificado
(define (negativo? e)
  (izquierda e))

; firma: entero-codificado -> natural-codificado
(define (magnitud e)
  (derecha e))

; firma: entero -> entero-codificado
(define (entero-codificado k)
  (if (< k 0)
      (crea-entero verdadero (natural-codificado (- k)))
      (crea-entero falso (natural-codificado k))))

; firma: entero-codificado -> entero
(define (como-entero e)
  (if (como-booleano (negativo? e))
      (- (como-natural (magnitud e)))
      (como-natural (magnitud e))))

; firma: entero-codificado -> entero-codificado
(define (negado e)
  (crea-entero (no (negativo? e)) (magnitud e)))

; firma: entero-codificado entero-codificado -> booleano-codificado
(define (mismo-signo? a b)
  (((si (negativo? a)) (negativo? b)) (no (negativo? b))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (suma-entera a b)
  (((si (mismo-signo? a b))
    (crea-entero (negativo? a) (suma (magnitud a) (magnitud b))))
   (((si (menor? (magnitud a) (magnitud b)))
     (crea-entero (negativo? b) (resta (magnitud b) (magnitud a))))
    (crea-entero (negativo? a) (resta (magnitud a) (magnitud b))))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (resta-entera a b)
  (suma-entera a (negado b)))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (producto-entero a b)
  (crea-entero (no (mismo-signo? a b))
               (producto (magnitud a) (magnitud b))))

; firma: entero-codificado natural-codificado -> racional-codificado
(define (crea-racional n d)
  ...)

; firma: racional-codificado -> entero-codificado
(define (numerador r)
  ...)

; firma: racional-codificado -> natural-codificado
(define (denominador r)
  ...)

; firma: entero natural-positivo -> racional-codificado
(define (racional-codificado n d)
  ...)

; firma: racional-codificado -> numero
(define (como-racional r)
  ...)

; firma: racional-codificado racional-codificado -> racional-codificado
(define (suma-racional r s)
  ...)

; firma: racional-codificado racional-codificado -> racional-codificado
(define (resta-racional r s)
  ...)

; firma: racional-codificado racional-codificado -> racional-codificado
(define (producto-racional r s)
  ...)

; firma: racional-codificado racional-codificado -> racional-codificado
(define (cociente-racional r s)
  ...)
;;; solucion
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; firma: booleano-codificado natural-codificado -> entero-codificado
(define (crea-entero negativo m)
  ((par ((y negativo) (no (cero? m)))) m))

; firma: entero-codificado -> booleano-codificado
(define (negativo? e)
  (izquierda e))

; firma: entero-codificado -> natural-codificado
(define (magnitud e)
  (derecha e))

; firma: entero -> entero-codificado
(define (entero-codificado k)
  (if (< k 0)
      (crea-entero verdadero (natural-codificado (- k)))
      (crea-entero falso (natural-codificado k))))

; firma: entero-codificado -> entero
(define (como-entero e)
  (if (como-booleano (negativo? e))
      (- (como-natural (magnitud e)))
      (como-natural (magnitud e))))

; firma: entero-codificado -> entero-codificado
(define (negado e)
  (crea-entero (no (negativo? e)) (magnitud e)))

; firma: entero-codificado entero-codificado -> booleano-codificado
(define (mismo-signo? a b)
  (((si (negativo? a)) (negativo? b)) (no (negativo? b))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (suma-entera a b)
  (((si (mismo-signo? a b))
    (crea-entero (negativo? a) (suma (magnitud a) (magnitud b))))
   (((si (menor? (magnitud a) (magnitud b)))
     (crea-entero (negativo? b) (resta (magnitud b) (magnitud a))))
    (crea-entero (negativo? a) (resta (magnitud a) (magnitud b))))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (resta-entera a b)
  (suma-entera a (negado b)))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (producto-entero a b)
  (crea-entero (no (mismo-signo? a b))
               (producto (magnitud a) (magnitud b))))

; firma: entero-codificado natural-codificado -> racional-codificado
(define (crea-racional n d)
  ((par n) d))

; firma: racional-codificado -> entero-codificado
(define (numerador r)
  (izquierda r))

; firma: racional-codificado -> natural-codificado
(define (denominador r)
  (derecha r))

; firma: entero natural-positivo -> racional-codificado
(define (racional-codificado n d)
  (crea-racional (entero-codificado n) (natural-codificado d)))

; Scheme divide con exactitud y simplifica la fracción.
; firma: racional-codificado -> numero
(define (como-racional r)
  (/ (como-entero (numerador r)) (como-natural (denominador r))))

; Para multiplicar un entero por un denominador, el natural se convierte
; en un entero no negativo.
; firma: natural-codificado -> entero-codificado
(define (entero-positivo d)
  (crea-entero falso d))

; a/b + c/d = (a d + c b) / (b d)
; firma: racional-codificado racional-codificado -> racional-codificado
(define (suma-racional r s)
  (crea-racional
   (suma-entera (producto-entero (numerador r) (entero-positivo (denominador s)))
                (producto-entero (numerador s) (entero-positivo (denominador r))))
   (producto (denominador r) (denominador s))))

; firma: racional-codificado racional-codificado -> racional-codificado
(define (producto-racional r s)
  (crea-racional (producto-entero (numerador r) (numerador s))
                 (producto (denominador r) (denominador s))))

; a/b - c/d = (a d - c b) / (b d)
; firma: racional-codificado racional-codificado -> racional-codificado
(define (resta-racional r s)
  (crea-racional
   (resta-entera (producto-entero (numerador r) (entero-positivo (denominador s)))
                 (producto-entero (numerador s) (entero-positivo (denominador r))))
   (producto (denominador r) (denominador s))))

; (a/b) / (c/d) = (a d) / (b c). El denominador tiene que ser un natural:
; el signo de c pasa al numerador, y al denominador va su magnitud.
; firma: racional-codificado racional-codificado -> racional-codificado
(define (cociente-racional r s)
  (crea-racional
   (producto-entero (numerador r)
                    (crea-entero (negativo? (numerador s)) (denominador s)))
   (producto (denominador r) (magnitud (numerador s)))))
;;; alternativa con-opuesto-e-inverso
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; firma: booleano-codificado natural-codificado -> entero-codificado
(define (crea-entero negativo m)
  ((par ((y negativo) (no (cero? m)))) m))

; firma: entero-codificado -> booleano-codificado
(define (negativo? e)
  (izquierda e))

; firma: entero-codificado -> natural-codificado
(define (magnitud e)
  (derecha e))

; firma: entero -> entero-codificado
(define (entero-codificado k)
  (if (< k 0)
      (crea-entero verdadero (natural-codificado (- k)))
      (crea-entero falso (natural-codificado k))))

; firma: entero-codificado -> entero
(define (como-entero e)
  (if (como-booleano (negativo? e))
      (- (como-natural (magnitud e)))
      (como-natural (magnitud e))))

; firma: entero-codificado -> entero-codificado
(define (negado e)
  (crea-entero (no (negativo? e)) (magnitud e)))

; firma: entero-codificado entero-codificado -> booleano-codificado
(define (mismo-signo? a b)
  (((si (negativo? a)) (negativo? b)) (no (negativo? b))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (suma-entera a b)
  (((si (mismo-signo? a b))
    (crea-entero (negativo? a) (suma (magnitud a) (magnitud b))))
   (((si (menor? (magnitud a) (magnitud b)))
     (crea-entero (negativo? b) (resta (magnitud b) (magnitud a))))
    (crea-entero (negativo? a) (resta (magnitud a) (magnitud b))))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (resta-entera a b)
  (suma-entera a (negado b)))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (producto-entero a b)
  (crea-entero (no (mismo-signo? a b))
               (producto (magnitud a) (magnitud b))))

; firma: entero-codificado natural-codificado -> racional-codificado
(define (crea-racional n d)
  ((par n) d))

; firma: racional-codificado -> entero-codificado
(define (numerador r)
  (izquierda r))

; firma: racional-codificado -> natural-codificado
(define (denominador r)
  (derecha r))

; firma: entero natural-positivo -> racional-codificado
(define (racional-codificado n d)
  (crea-racional (entero-codificado n) (natural-codificado d)))

; Scheme divide con exactitud y simplifica la fracción.
; firma: racional-codificado -> numero
(define (como-racional r)
  (/ (como-entero (numerador r)) (como-natural (denominador r))))

; Para multiplicar un entero por un denominador, el natural se convierte
; en un entero no negativo.
; firma: natural-codificado -> entero-codificado
(define (entero-positivo d)
  (crea-entero falso d))

; a/b + c/d = (a d + c b) / (b d)
; firma: racional-codificado racional-codificado -> racional-codificado
(define (suma-racional r s)
  (crea-racional
   (suma-entera (producto-entero (numerador r) (entero-positivo (denominador s)))
                (producto-entero (numerador s) (entero-positivo (denominador r))))
   (producto (denominador r) (denominador s))))

; firma: racional-codificado racional-codificado -> racional-codificado
(define (producto-racional r s)
  (crea-racional (producto-entero (numerador r) (numerador s))
                 (producto (denominador r) (denominador s))))

; El opuesto cambia el signo del numerador.
; firma: racional-codificado -> racional-codificado
(define (opuesto-racional r)
  (crea-racional (negado (numerador r)) (denominador r)))

; El inverso de c/d es d/c, con el signo de c en el numerador. Con c
; igual a cero, el denominador queda en cero.
; firma: racional-codificado -> racional-codificado
(define (inverso-racional r)
  (crea-racional (crea-entero (negativo? (numerador r)) (denominador r))
                 (magnitud (numerador r))))

; firma: racional-codificado racional-codificado -> racional-codificado
(define (resta-racional r s)
  (suma-racional r (opuesto-racional s)))

; firma: racional-codificado racional-codificado -> racional-codificado
(define (cociente-racional r s)
  (producto-racional r (inverso-racional s)))
;;; pruebas
(probar "numerador de -3/4"
        (como-entero (numerador (crea-racional (entero-codificado -3) (natural-codificado 4))))
        -3)
(probar "denominador de -3/4"
        (como-natural (denominador (crea-racional (entero-codificado -3) (natural-codificado 4))))
        4)
(probar "como-racional de -3/4"
        (como-racional (racional-codificado -3 4))
        -3/4)
(probar "como-racional simplifica 2/4, el racional no"
        (list (como-racional (racional-codificado 2 4))
              (como-natural (denominador (racional-codificado 2 4))))
        '(1/2 4))
(probar "un entero es un racional de denominador 1"
        (como-racional (racional-codificado 3 1))
        3)
(probar "suma de un medio y un tercio"
        (como-racional (suma-racional (racional-codificado 1 2) (racional-codificado 1 3)))
        5/6)
(probar "la suma no simplifica: un medio y un medio es 4/4"
        (let ((s (suma-racional (racional-codificado 1 2) (racional-codificado 1 2))))
          (list (como-entero (numerador s)) (como-natural (denominador s))))
        '(4 4))
(probar "suma con un negativo"
        (como-racional (suma-racional (racional-codificado -3 4) (racional-codificado 1 4)))
        -1/2)
(probar "resta que da negativo"
        (como-racional (resta-racional (racional-codificado 1 2) (racional-codificado 3 4)))
        -1/4)
(probar "resta de un racional consigo mismo"
        (como-racional (resta-racional (racional-codificado -1 3) (racional-codificado -1 3)))
        0)
(probar "producto con signos distintos"
        (como-racional (producto-racional (racional-codificado -2 3) (racional-codificado 3 4)))
        -1/2)
(probar "producto de dos negativos"
        (como-racional (producto-racional (racional-codificado -1 2) (racional-codificado -4 3)))
        2/3)
(probar "producto por cero"
        (como-racional (producto-racional (racional-codificado 0 1) (racional-codificado 3 2)))
        0)
(probar "cociente de un medio y tres cuartos"
        (como-racional (cociente-racional (racional-codificado 1 2) (racional-codificado 3 4)))
        2/3)
(probar "cociente por un negativo"
        (como-racional (cociente-racional (racional-codificado 2 3) (racional-codificado -1 2)))
        -4/3)
(probar "cociente de dos negativos"
        (como-racional (cociente-racional (racional-codificado -3 4) (racional-codificado -3 2)))
        1/2)
(probar "el signo del divisor pasa al numerador"
        (let ((q (cociente-racional (racional-codificado 1 2) (racional-codificado -1 3))))
          (list (como-entero (numerador q)) (como-natural (denominador q))))
        '(-3 2))
(probar-error "dividir por cero deja el denominador en cero"
              (como-racional (cociente-racional (racional-codificado 1 2) (racional-codificado 0 3))))
