; fuentes: COMP210-S03-HW1-2
; Una sesión, fila por fila. Predecir el valor de cada expresión, o error
; si el intérprete se detiene con un error.
;;; predecir
(define precio 250)
(* precio 4)                                   ; ⇒ 1000
; La regla 2 cambia precio por 250, y la 3 multiplica.
(+ precio "10")                                ; ⇒ error
; Después de la regla 2, (+ 250 "10") no se puede aplicar: + suma números, y "10" es una cadena. Es un error de tipo, en el paso de la regla 3.
(/ precio (- 5 5))                             ; ⇒ error
; Primero los operandos: 250 y 0. El error aparece al aplicar /, con divisor 0.
(- (* 2 precio) (quotient precio 3))           ; ⇒ 417
; 500 menos el cociente entero de 250 por 3, que es 83.
(string-append "total: " (number->string (* precio 2))) ; ⇒ "total: 500"
; number->string convierte 500 en la cadena "500", que sí se puede pegar.
(define (promedio a b)
  (/ (+ a b) 2))
(promedio precio 0)                            ; ⇒ 125
; La regla 4 sustituye a por 250 y b por 0: (/ (+ 250 0) 2).
(promedio precio)                              ; ⇒ error
; promedio declara dos argumentos nominales y recibe un solo efectivo: la regla 4 no puede emparejarlos.
(precio 2)                                     ; ⇒ error
; El operador vale 250, que no es un procedimiento: ni la regla 3 ni la 4 se aplican.
(promedio (* precio 2) (- precio))             ; ⇒ 125
; Los operandos valen 500 y -250, y su promedio es 250/2.
(if (> precio 100) 'caro (/ precio 0))         ; ⇒ caro
; La división por cero está en la rama que el if no elige: no se evalúa.
(promedio 'caro 1)                             ; ⇒ error
; La regla 4 funciona, pero el cuerpo pide (+ 'caro 1): el error aparece dentro del promedio.
