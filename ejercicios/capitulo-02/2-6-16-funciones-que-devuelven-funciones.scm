; fuentes: FRSF-parcial-1C2015-ej1.5, FRSF-mc-5, FRSF-mc-7, FRSF-mc-10
; Funciones que reciben y devuelven funciones, como en el ejercicio 1 de
; los parciales. Predecir el valor de cada aplicación: procedimiento si
; el valor es un procedimiento, error si no se puede aplicar.
;;; contexto
(define (sumador n)
  (lambda (x) (+ x n)))
(define (componer f g)
  (lambda (x) (f (g x))))
(define (dos-veces f)
  (lambda (x) (f (f x))))
(define (intercambiada f)
  (lambda (a b) (f b a)))
;;; predecir
(sumador 3)                                    ; ⇒ procedimiento
; La regla 4 sustituye n por 3 en el cuerpo, y el cuerpo es una lambda: (lambda (x) (+ x 3)) ya es un valor.
((sumador 3) 4)                                ; ⇒ 7
; Primero el operador, (sumador 3), que vale (lambda (x) (+ x 3)); después la regla 4 con x en 4.
((componer (sumador 1) (sumador 10)) 5)        ; ⇒ 16
; (f (g 5)) con g que suma 10 y f que suma 1.
((componer car cdr) '(sol luna mar))           ; ⇒ luna
; (car (cdr '(sol luna mar))): el segundo elemento.
((dos-veces (sumador 5)) 0)                    ; ⇒ 10
; Suma 5 dos veces.
((dos-veces (dos-veces (sumador 1))) 0)        ; ⇒ 4
; (dos-veces (sumador 1)) suma 2; aplicada dos veces, suma 4.
(((dos-veces dos-veces) (sumador 3)) 0)        ; ⇒ 12
; (dos-veces dos-veces) aplica dos-veces dos veces: a (sumador 3) le hace sumar 3 cuatro veces.
((intercambiada -) 2 10)                       ; ⇒ 8
; (- 10 2): los argumentos llegan al revés.
((intercambiada cons) 1 2)                     ; ⇒ (2 . 1)
; (cons 2 1), un par que no es una lista.
(dos-veces (sumador 1) 0)                      ; ⇒ error
; dos-veces declara un solo argumento nominal y recibe dos efectivos: los paréntesis de la aplicación están mal puestos.
((sumador 3) 4 5)                              ; ⇒ error
; La lambda que devuelve sumador espera un solo argumento.
((componer (sumador 1) dos-veces) 5)           ; ⇒ error
; (dos-veces 5) devuelve un procedimiento, y sumarle 1 no se puede: el error aparece dentro de la lambda de sumador.
