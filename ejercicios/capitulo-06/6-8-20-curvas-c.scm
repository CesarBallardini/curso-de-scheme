; fuentes: CA-4.7
; Calcular el largo de las curvas C de los primeros niveles, encontrar la
; regla y demostrar por inducción sobre n, para todos los puntos p y q:
;   A. (largo (curva-c n p q)) = (expt 2 n): la curva tiene 2ⁿ segmentos;
;   B. el largo de la curva de nivel n es (√2)ⁿ veces el del segmento de p a q.
;;; contexto
; Los puntos del ejercicio 3-6-46 y la curva C del ejercicio 3-10-20, con
; su largo, exactos.
; firma: numero numero -> punto
(define (punto x y)
  (list x y))

; firma: punto -> numero
(define (coord-x p)
  (car p))

; firma: punto -> numero
(define (coord-y p)
  (car (cdr p)))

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
      (let ((a (punto-de-union p q)))
        (+ (largo-de-curva-c (- n 1) p a)
           (largo-de-curva-c (- n 1) a q)))))

; largo, de la sección 3.1. distancia-al-cuadrado, la del ejercicio
; 2-5-19 con estos puntos: exacta, sin sqrt.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: punto punto -> numero
(define (distancia-al-cuadrado p q)
  (+ (* (- (coord-x q) (coord-x p)) (- (coord-x q) (coord-x p)))
     (* (- (coord-y q) (coord-y p)) (- (coord-y q) (coord-y p)))))

; Los testigos: la curva de CA, de largo 1, y dos puntos para el paso.
(define abajo (punto 0 -1/2))
(define arriba (punto 0 1/2))
(define p (punto 1 2))
(define q (punto 7 4))
(define n 3)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; predecir
; El largo de la curva de abajo a arriba, de largo 1, en los niveles 0, 2
; y 4, y la razón entre los niveles 3 y 1. Los largos son inexactos:
; largo-de-segmento usa sqrt.
(largo-de-curva-c 0 abajo arriba)                                       ; ⇒ 1.0
; El segmento de (0 -1/2) a (0 1/2).
(largo-de-curva-c 2 abajo arriba)                                       ; ⇒ 2.0
; Cuatro segmentos de largo 1/2: cada nivel multiplica el largo por la raíz de 2, y dos niveles, por 2.
(largo-de-curva-c 4 abajo arriba)                                       ; ⇒ 4.0
; Dieciséis segmentos de largo 1/4.
(/ (largo-de-curva-c 3 abajo arriba) (largo-de-curva-c 1 abajo arriba)) ; ⇒ 2.0
; Los niveles impares dan √2 = 1.414… y 2√2 = 2.828…; su razón también es 2. El patrón: 1, √2, 2, 2√2, 4.
;;; clasificar
; A, paso: n mayor que 0, y la hipótesis inductiva para n − 1, para todos
; los puntos: para todo x y todo y,
;   (largo (curva-c (- n 1) x y)) = (expt 2 (- n 1)).
; Aquí a es (punto-de-union p q). Elegir lo que justifica cada igualdad, o
; «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de curva-c, definición de largo-de-curva-c, definición de punto-de-union, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (curva-c n p q)) = (largo (append (curva-c (- n 1) p a) (curva-c (- n 1) a q)))" ; ⇒ definición de curva-c
; La segunda rama del if, con a el punto de unión.
"(largo (append (curva-c (- n 1) p a) (curva-c (- n 1) a q))) = (+ (largo (curva-c (- n 1) p a)) (largo (curva-c (- n 1) a q)))" ; ⇒ propiedad ya probada
; El largo de una concatenación es la suma de los largos: el ★ 6-8-01, con append.
"(+ (largo (curva-c (- n 1) p a)) (largo (curva-c (- n 1) a q))) = (+ (expt 2 (- n 1)) (expt 2 (- n 1)))" ; ⇒ hipótesis inductiva
; Dos veces, una con los puntos p y a, otra con a y q: por eso la hipótesis se enuncia para todos los puntos.
"(+ (expt 2 (- n 1)) (expt 2 (- n 1))) = (expt 4 (- n 1))"               ; ⇒ no vale
; 2ⁿ⁻¹ + 2ⁿ⁻¹ es el doble, no el cuadrado: con n = 3, 8 y no 16.
"(+ (expt 2 (- n 1)) (expt 2 (- n 1))) = (expt 2 n)"                     ; ⇒ aritmética
; Dos veces 2ⁿ⁻¹ es 2ⁿ.
;;; clasificar
; B, paso: n mayor que 0, y la hipótesis inductiva para n − 1 y todos los
; puntos x e y,
;   (largo-de-curva-c (- n 1) x y) = (* (expt (sqrt 2) (- n 1)) (largo-de-segmento x y)),
; con números reales, sin redondeo. Aquí a es (punto-de-union p q), y la
; propiedad ya probada es que cada mitad mide el segmento dividido por √2.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de curva-c, definición de largo-de-curva-c, definición de punto-de-union, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo-de-curva-c n p q) = (+ (largo-de-curva-c (- n 1) p a) (largo-de-curva-c (- n 1) a q))" ; ⇒ definición de largo-de-curva-c
; La segunda rama del if.
"(largo-de-curva-c (- n 1) p a) = (* (expt (sqrt 2) (- n 1)) (largo-de-segmento p q))" ; ⇒ no vale
; La mitad va de p a a, no de p a q: la hipótesis se usa con esos puntos, y da el segmento de p a a, que es más corto.
"(+ (largo-de-curva-c (- n 1) p a) (largo-de-curva-c (- n 1) a q)) = (+ (* (expt (sqrt 2) (- n 1)) (largo-de-segmento p a)) (* (expt (sqrt 2) (- n 1)) (largo-de-segmento a q)))" ; ⇒ hipótesis inductiva
; Las dos llamadas, cada una con sus puntos: la hipótesis vale para todos.
"(+ (* (expt (sqrt 2) (- n 1)) (largo-de-segmento p a)) (* (expt (sqrt 2) (- n 1)) (largo-de-segmento a q))) = (* (expt (sqrt 2) (- n 1)) (+ (largo-de-segmento p a) (largo-de-segmento a q)))" ; ⇒ aritmética
; El factor común, sacado afuera.
"(* (expt (sqrt 2) (- n 1)) (+ (largo-de-segmento p a) (largo-de-segmento a q))) = (* (expt (sqrt 2) (- n 1)) (* (sqrt 2) (largo-de-segmento p q)))" ; ⇒ propiedad ya probada
; Cada mitad mide el segmento sobre √2, y las dos juntas, 2/√2 = √2 veces el segmento.
"(* (expt (sqrt 2) (- n 1)) (* (sqrt 2) (largo-de-segmento p q))) = (* (expt (sqrt 2) n) (largo-de-segmento p q))" ; ⇒ aritmética
; √2ⁿ⁻¹ · √2 es √2ⁿ.
;;; escribir
; Con los testigos del contexto: p = (1 2), q = (7 4) y n = 3.
; ? El punto de unión de p y q, calculado a mano y escrito con punto.
(punto 3 6)
; El punto medio es (4 3), y (dx, dy) es (6 2): se resta dy/2 = 1 a la x y se suma dx/2 = 3 a la y.
; ? La distancia al cuadrado de p al punto de unión, escrita con
;   (distancia-al-cuadrado p q).
(/ (distancia-al-cuadrado p q) 2)
; De p a q, 36 + 4 = 40; de p a (3 6), 4 + 16 = 20, la mitad. Es la propiedad ya probada de B, al cuadrado y exacta: cada mitad mide el segmento sobre √2.
; ? La regla, sin raíces: el cuadrado del largo de la curva de nivel n,
;   escrito con expt y (distancia-al-cuadrado p q).
(* (expt 2 n) (distancia-al-cuadrado p q))
; (√2ⁿ · L)² = 2ⁿ · L²: con n = 3, 8 · 40 = 320. Una respuesta con (expt 2 (* 2 n)) eleva al cuadrado dos veces, y da 2560.
;;; predecir
; A, en los niveles 0 a 8, y B, exacta, en cada segmento: todos los
; segmentos de nivel k tienen distancia al cuadrado L²/2ᵏ.
(vale-hasta? (lambda (k) (= (largo (curva-c k p q)) (expt 2 k))) 8) ; ⇒ #t
; Nueve niveles: con 8, 256 segmentos.
(vale-hasta? (lambda (k) (let ((d (/ (distancia-al-cuadrado p q) (expt 2 k)))) (equal? (map (lambda (s) (distancia-al-cuadrado (car s) (car (cdr s)))) (curva-c k p q)) (map (lambda (s) d) (curva-c k p q))))) 8) ; ⇒ #t
; Con coordenadas exactas no hay redondeo: 2ᵏ segmentos iguales, cada uno con L²/2ᵏ, suman un largo de 2ᵏ · L/√2ᵏ = √2ᵏ · L. Nueve niveles y un par de puntos no demuestran nada para los demás.
