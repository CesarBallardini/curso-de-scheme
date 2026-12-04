; fuentes: TSPL-2.5-ej4
; Un let es la aplicación de un lambda a los valores de sus variables.
(let ((x 3) (y 4))
  (+ (* x x) (* y y)))                        ; ⇒ 25
((lambda (x y) (+ (* x x) (* y y)))
 3 4)                                         ; ⇒ 25

; Los nombres del let son los parámetros, y sus expresiones, los argumentos.
(let ((nombre "Ana") (edad 20))
  (list nombre edad))                         ; ⇒ ("Ana" 20)
((lambda (nombre edad) (list nombre edad))
 "Ana" 20)                                    ; ⇒ ("Ana" 20)

; Dentro de un procedimiento, las dos formas dan lo mismo.
(define (siguiente-al-doble n)
  (let ((doble (* 2 n)))
    (+ doble 1)))
(define (siguiente-al-doble-con-lambda n)
  ((lambda (doble) (+ doble 1))
   (* 2 n)))
(siguiente-al-doble 20)                       ; ⇒ 41
(siguiente-al-doble-con-lambda 20)            ; ⇒ 41

; Sin variables: el lambda no tiene parámetros.
(let () 5)                                    ; ⇒ 5
((lambda () 5))                               ; ⇒ 5
