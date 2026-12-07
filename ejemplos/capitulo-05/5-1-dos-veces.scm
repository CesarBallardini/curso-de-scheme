; fuentes: FRSF-clase2411-dos-veces, FRC-U4-a, L6-ej21
; dos-veces recibe una función de un argumento y devuelve otra: la que la
; aplica dos veces seguidas.

; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

(dos-veces sucesor)                            ; ⇒ #<procedure>
((dos-veces sucesor) 5)                        ; ⇒ 7
((dos-veces cuadrado) 3)                       ; ⇒ 81
((dos-veces cdr) '(a b c d))                   ; ⇒ (c d)

; El resultado se puede nombrar, como cualquier valor.
(define mas-dos (dos-veces sucesor))
(mas-dos 10)                                   ; ⇒ 12
(map mas-dos '(0 10 20))                       ; ⇒ (2 12 22)

; dos-veces también acepta funciones que devuelven funciones: aplicada a
; sí misma, da la que aplica una función cuatro veces.
(define cuatro-veces (dos-veces dos-veces))
((cuatro-veces sucesor) 0)                     ; ⇒ 4
((cuatro-veces cuadrado) 2)                    ; ⇒ 65536

; Cada nivel más multiplica las veces: dieciséis.
(((dos-veces cuatro-veces) sucesor) 0)         ; ⇒ 16
(((dos-veces (dos-veces dos-veces)) sucesor) 5) ; ⇒ 21
