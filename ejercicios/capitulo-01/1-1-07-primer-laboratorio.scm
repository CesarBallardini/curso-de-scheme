; fuentes: C211-24-lab1
;;; propuesto
; Parte B. Un número de al menos siete cifras, su cuadrado y un número
; mayor que ese cuadrado.
(define numero-grande ...)
(define numero-mas-grande ...)
(define uno-mayor ...)

; Parte C. La superficie de un cilindro: las dos tapas más el lateral.
(define pi 3.141592653589793)
(define diametro 10)
(define altura 20)
(define superficie ...)
;;; solucion
(define numero-grande 1234567)
(define numero-mas-grande (* numero-grande numero-grande))
(define uno-mayor (* 2 numero-mas-grande))

(define pi 3.141592653589793)
(define diametro 10)
(define altura 20)
(define superficie
  (+ (* 2 pi (/ diametro 2) (/ diametro 2))
     (* pi diametro altura)))
;;; alternativa con-potencias
(define numero-grande (expt 10 7))
(define numero-mas-grande (expt numero-grande 2))
(define uno-mayor (+ numero-mas-grande 1))

(define pi 3.141592653589793)
(define diametro 10)
(define altura 20)
(define superficie (* pi diametro (+ (/ diametro 2) altura)))
;;; pruebas
(probar "B: numero-grande tiene al menos siete cifras" (>= numero-grande 1000000) #t)
(probar "B: numero-mas-grande es su cuadrado" (= numero-mas-grande (* numero-grande numero-grande)) #t)
(probar "B: uno-mayor supera a numero-mas-grande" (> uno-mayor numero-mas-grande) #t)
(probar-aprox "C: superficie con diámetro 10 y altura 20" superficie 785.3981633974483 1e-9)
;;; predecir
; Parte A. Scheme como calculadora: predecir el valor de cada expresión.
(+ 1/2 1/3) ; ⇒ 5/6
(* 2/3 3/4) ; ⇒ 1/2
(/ 1 3)     ; ⇒ 1/3
(- 1/4 1/2) ; ⇒ -1/4
(+ 0.5 1/2) ; ⇒ 1.0
(/ 6 3)     ; ⇒ 2
;;; clasificar
; Parte D. Elegir la clase de cada error.
; opciones: sintaxis, ejecución, lógico
"(+ 1 2"                                                          ; ⇒ sintaxis
; Falta el paréntesis que cierra: la forma no se puede leer.
"(/ 10 0)"                                                        ; ⇒ ejecución
; La forma se lee bien, y el error aparece al dividir por cero.
"(define area-del-cuadrado (* lado 4)), con lado ya definido"     ; ⇒ lógico
; Calcula el perímetro y no el área: ningún aviso, pero el valor no es el buscado.
"superficie con (define diametro -4): da un número"               ; ⇒ lógico
; Un diámetro negativo no tiene sentido, pero la cuenta da un número sin aviso.
