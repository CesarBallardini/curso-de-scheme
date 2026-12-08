; fuentes: ML-7-ej1, HtDP2e-mp-17.5
; Un conjunto se puede representar por su pregunta de pertenencia: el
; predicado que da #t para sus elementos y #f para lo demás. MacLennan
; la llama función característica del conjunto.

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; Un conjunto de a es un predicado sobre a: (a -> booleano).
; El vacío no tiene a nadie, y el universal tiene a todos.
; firma: conjunto
(define vacio (constante #f))
; firma: conjunto
(define universal (constante #t))

; Preguntar si x pertenece a c es aplicar c a x.
; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

(pertenece? 4 even?)                           ; ⇒ #t
(pertenece? 7 even?)                           ; ⇒ #f
(pertenece? 'sol vacio)                        ; ⇒ #f
(pertenece? 'sol universal)                    ; ⇒ #t

; Un conjunto finito de la sección 3.8, dado como lista, pasa a ser un
; predicado: la pregunta es member.
; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

(define primos-chicos (conjunto-de-lista '(2 3 5 7)))

(pertenece? 5 primos-chicos)                   ; ⇒ #t
(pertenece? 9 primos-chicos)                   ; ⇒ #f

; Agregar un elemento: si se pregunta por x, sí; si no, lo que diga el
; conjunto de antes. Es una construcción condicional.
; firma: a (a -> booleano) -> (a -> booleano)
(define (agregado x c)
  (condicional (igual-a x) (constante #t) c))

(pertenece? 9 (agregado 9 primos-chicos))      ; ⇒ #t
(pertenece? 2 (agregado 9 primos-chicos))      ; ⇒ #t
(pertenece? 4 (agregado 9 primos-chicos))      ; ⇒ #f
(pertenece? 'luna (agregado 'luna vacio))      ; ⇒ #t

; Unión, intersección, complemento y diferencia devuelven predicados
; nuevos: cada una pasa la pregunta a los conjuntos que recibe y junta
; las respuestas con or, and o not.
; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  (lambda (x) (or (a x) (b x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  (lambda (x) (not (c x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  (interseccion a (complemento b)))

; Conjuntos infinitos, que ninguna lista puede guardar.
; firma: entero -> booleano
(define (multiplo-de-3? n)
  (= (remainder n 3) 0))

(define positivos-multiplos-de-3 (interseccion positive? multiplo-de-3?))

(pertenece? 27 positivos-multiplos-de-3)       ; ⇒ #t
(pertenece? -27 positivos-multiplos-de-3)      ; ⇒ #f
(pertenece? 28 positivos-multiplos-de-3)       ; ⇒ #f
(pertenece? 4 (union primos-chicos even?))     ; ⇒ #t
(pertenece? 2 (diferencia primos-chicos even?)) ; ⇒ #f
(pertenece? 3 (diferencia primos-chicos even?)) ; ⇒ #t
(pertenece? 9 (complemento primos-chicos))     ; ⇒ #t

; Un conjunto se puede preguntar, pero no listar: no hay manera de
; saber para qué valores el predicado da #t sin probarlos todos. Lo que
; sí se puede es filtrar una lista de candidatos.
(map (lambda (n) (pertenece? n positivos-multiplos-de-3))
     '(-3 0 3 4 6))                            ; ⇒ (#f #f #t #f #t)

; Figuras del plano como predicados de pertenencia. Un punto es un
; registro de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; El círculo de centro y radio dados: los puntos a distancia del centro
; menor o igual que el radio. Se comparan los cuadrados, sin raíz.
; firma: punto numero -> (punto -> booleano)
(define (circulo centro radio)
  (lambda (p)
    (<= (+ (cuadrado (- (punto-x p) (punto-x centro)))
           (cuadrado (- (punto-y p) (punto-y centro))))
        (cuadrado radio))))

; El rectángulo de lados paralelos a los ejes, dado por su esquina de
; abajo a la izquierda, su ancho y su alto.
; firma: punto numero numero -> (punto -> booleano)
(define (rectangulo esquina ancho alto)
  (lambda (p)
    (and (<= (punto-x esquina) (punto-x p) (+ (punto-x esquina) ancho))
         (<= (punto-y esquina) (punto-y p) (+ (punto-y esquina) alto)))))

(define rueda (circulo (crea-punto 0 0) 2))
(define tabla (rectangulo (crea-punto 1 -1) 6 2))

(pertenece? (crea-punto 1 1) rueda)            ; ⇒ #t
(pertenece? (crea-punto 2 2) rueda)            ; ⇒ #f
(pertenece? (crea-punto 6 0) tabla)            ; ⇒ #t

; Una figura compuesta es una unión, y un agujero, una diferencia.
(define carro (union rueda tabla))
(define arandela (diferencia rueda (circulo (crea-punto 0 0) 1)))

(pertenece? (crea-punto 6 0) carro)            ; ⇒ #t
(pertenece? (crea-punto -2 0) carro)           ; ⇒ #t
(pertenece? (crea-punto 0 5) carro)            ; ⇒ #f
(pertenece? (crea-punto 0 0) arandela)         ; ⇒ #f
(pertenece? (crea-punto 0 2) arandela)         ; ⇒ #t
