; fuentes: ML-8-ej5, ML-8-ej10, BB-1-currificacion, TAPL-5.2-currificacion, PLLC-1.3, PLLC-ej-funciones-lambda, MIC-ej-abstraccion
; Una lambda de Scheme con dos parámetros recibe los dos a la vez.
(define suma-de-cuadrados
  (lambda (x y) (+ (* x x) (* y y))))
(suma-de-cuadrados 3 4)                       ; ⇒ 25

; Currificada, es una lambda por parámetro: recibe x y devuelve una
; función que espera y. Se aplica de a un argumento.
(define suma-de-cuadrados-currificada
  (lambda (x)
    (lambda (y) (+ (* x x) (* y y)))))
((suma-de-cuadrados-currificada 3) 4)         ; ⇒ 25

; Aplicada a uno solo, da una función: la que suma 9 al cuadrado.
(define nueve-mas-cuadrado (suma-de-cuadrados-currificada 3))
(nueve-mas-cuadrado 4)                        ; ⇒ 25
(nueve-mas-cuadrado 0)                        ; ⇒ 9

; El término de dos parámetros, como dato: dos abstracciones anidadas.
; Su aplicación a dos argumentos, dos aplicaciones anidadas.
'(λ x (λ y (y x)))                            ; ⇒ (λ x (λ y (y x)))
'(((λ x (λ y (y x))) a) b)                    ; ⇒ (((λ x (λ y (y x))) a) b)

; let es una abstracción aplicada: el nombre es el parámetro y la
; expresión, el argumento.
(let ((x 3)) (* x x))                         ; ⇒ 9
((lambda (x) (* x x)) 3)                      ; ⇒ 9

; Con dos nombres, una lambda de dos parámetros, o dos de uno.
(let ((x 3) (y 4)) (+ (* x x) (* y y)))       ; ⇒ 25
(((lambda (x) (lambda (y) (+ (* x x) (* y y)))) 3) 4)   ; ⇒ 25

; Un let dentro de otro: el de adentro ve el nombre del de afuera.
(let ((lado 3))
  (let ((area (* lado lado)))
    (list lado area)))                        ; ⇒ (3 9)
((lambda (lado)
   ((lambda (area) (list lado area))
    (* lado lado)))
 3)                                           ; ⇒ (3 9)
