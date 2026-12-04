; fuentes: CS017-F18-HW2-2
; Los nombres del contexto tienen estos valores. Predecir el valor de cada
; expresión, reemplazando cada nombre por su valor (regla 2).
;;; contexto
(define a 6)
(define b (* a 2))
(define c (- b a))
(define nombre "Ana")
(define (mas-a x) (+ x a))
(define (por-c x) (* x c))
(define f mas-a)
;;; predecir
b                                              ; ⇒ 12
; El define de b evaluó (* a 2) con a en 6, y guardó 12.
(+ a b c)                                      ; ⇒ 24
; 6 + 12 + 6: c es 12 - 6.
(mas-a c)                                      ; ⇒ 12
; La regla 4 sustituye x por 6 en (+ x a), y la 2 cambia a por 6.
(f b)                                          ; ⇒ 18
; f vale lo mismo que mas-a: el mismo procedimiento con otro nombre.
(mas-a (por-c 2))                              ; ⇒ 18
; Primero el operando: (por-c 2) es 12. Después, 12 + 6.
(let ((a 1)) (mas-a a))                        ; ⇒ 7
; El let liga a 1 solo en su cuerpo: (mas-a 1). Pero la a del cuerpo de mas-a es la del define, 6: la regla 4 sustituye solo el argumento nominal x.
(let ((x 100)) (mas-a 1))                      ; ⇒ 7
; La x del let no tiene nada que ver con la x de mas-a: la llamada recibe 1.
((if (> a b) mas-a por-c) 2)                   ; ⇒ 12
; El if vale por-c, porque 6 no es mayor que 12; después, (por-c 2).
(string-length nombre)                         ; ⇒ 3
; nombre vale la cadena "Ana".
(mas-a nombre)                                 ; ⇒ error
; (+ "Ana" 6): + no suma cadenas.
d                                              ; ⇒ error
; d no tiene ningún define: la regla 2 no tiene valor para darle.
