; fuentes: L5-ej1, L5-ej2, L7-ej1
; La raíz de Newton de la sección 1.8, con la firma de cada procedimiento:
; qué tipo de dato entra y qué tipo de dato sale.

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

; firma: numero numero -> booleano
(define (suficiente? estimacion x)
  (< (abs (- (cuadrado estimacion) x)) 0.001))

; firma: numero numero -> numero
(define (mejorada estimacion x)
  (promedio estimacion (/ x estimacion)))

; firma: numero numero -> numero
(define (raiz-desde estimacion x)
  (if (suficiente? estimacion x)
      estimacion
      (raiz-desde (mejorada estimacion x) x)))

; firma: numero -> numero
(define (raiz x)
  (raiz-desde 1.0 x))

; Desde afuera: entra un número y sale un número.
(raiz 9)                                       ; ⇒ 3.00009155413138
(raiz 2)                                       ; ⇒ 1.4142156862745097

; Cada pieza se prueba sola, con lo que entra por sus argumentos.
(suficiente? 3.4 9)                            ; ⇒ #f
(mejorada 3.4 9)                               ; ⇒ 3.023529411764706
(raiz-desde 3.4 9)                             ; ⇒ 3.00009155413138

; Quien usa raiz no necesita saber cómo calcula: le alcanza su firma.
; firma: numero numero -> numero
(define (hipotenusa a b)
  (raiz (+ (cuadrado a) (cuadrado b))))

(hipotenusa 3 4)                               ; ⇒ 5.000023178253949

; Otra caja con la misma firma, y por dentro otra cosa: sqrt de R5RS.
; firma: numero -> numero
(define (raiz-de-biblioteca x)
  (sqrt x))

(raiz-de-biblioteca 2)                         ; ⇒ 1.4142135623730951
