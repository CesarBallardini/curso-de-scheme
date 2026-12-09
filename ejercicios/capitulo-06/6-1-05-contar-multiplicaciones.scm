; fuentes: UA06-C1-E6, 61A-MT1-1.P3, MIC-8.1
;;; contexto
(define (cuadrado x)
  (* x x))
(define (cubo x)
  (* x (cuadrado x)))
(define (suma-de-cuadrados a b)
  (+ (cuadrado a) (cuadrado b)))
;;; predecir
(cuadrado (cuadrado 3))                   ; ⇒ 81
; Scheme usa el orden aplicativo, pero con expresiones puras el orden normal daría el mismo valor: lo que cambia es la cuenta de multiplicaciones.
(cubo (* 2 3))                            ; ⇒ 216
; 6 · 6 · 6.
;;; escribir
; ? Las multiplicaciones de (cuadrado (cuadrado 3)) en orden aplicativo.
2
; Primero (cuadrado 3), una multiplicación, que da 9; después (cuadrado 9), otra.
; ? Las multiplicaciones de (cuadrado (cuadrado 3)) en orden normal.
3
; (cuadrado (cuadrado 3)) se reescribe (* (cuadrado 3) (cuadrado 3)): cada copia hace una multiplicación, y el * de afuera, otra.
; ? Las multiplicaciones de (cuadrado (cuadrado (cuadrado 2))) en orden aplicativo.
3
; Una por cada cuadrado, de adentro hacia afuera.
; ? Las multiplicaciones de (cuadrado (cuadrado (cuadrado 2))) en orden normal.
7
; El de afuera hace una multiplicación y copia dos veces (cuadrado (cuadrado 2)), que cuesta 3 en orden normal, como en la segunda fila: 1 + 3 + 3.
; ? Las multiplicaciones de cuatro cuadrados anidados, (cuadrado (cuadrado (cuadrado (cuadrado 2)))), en orden normal.
15
; Cada cuadrado más duplica lo de adentro y suma uno: 1 + 7 + 7. Con n cuadrados son 2^n - 1, contra n en orden aplicativo.
; ? Las multiplicaciones de (cubo (* 2 3)) en orden aplicativo.
3
; Una para calcular el argumento, 6; después (* 6 (cuadrado 6)), con dos multiplicaciones.
; ? Las multiplicaciones de (cubo (* 2 3)) en orden normal.
5
; El cuerpo es (* x (cuadrado x)), y cuadrado copia x dos veces: x aparece tres veces sin calcular, y cada una cuesta una multiplicación. Más las dos del cuerpo.
; ? Cuántas veces se calcula el argumento (* 2 3) de (cubo (* 2 3)) en orden normal.
3
; Una por cada aparición de x después de reescribir (cuadrado x). En orden aplicativo, una sola.
; ? Las multiplicaciones de (suma-de-cuadrados (* 2 3) (* 1 4)) en orden aplicativo.
4
; Una por cada argumento, y una por cada cuadrado.
; ? Las multiplicaciones de (suma-de-cuadrados (* 2 3) (* 1 4)) en orden normal.
6
; Cada argumento aparece dos veces en (+ (* a a) (* b b)): cuatro multiplicaciones para calcularlos, y dos de los cuadrados.
