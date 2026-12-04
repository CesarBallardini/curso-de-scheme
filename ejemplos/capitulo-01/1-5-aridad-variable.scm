; fuentes: TYS-3.1.2-ej1, UA-T2-4.4, TSPL-2.5-ej5, L16-ej5
; Varias primitivas aceptan cualquier cantidad de argumentos.
(+)                                 ; ⇒ 0
(+ 5)                               ; ⇒ 5
(max 4 9 2 7)                       ; ⇒ 9
(list)                              ; ⇒ ()

; Parámetros como lista propia: una cantidad fija.
((lambda (x y) (list y x)) 1 2)     ; ⇒ (2 1)

; Un solo símbolo, sin paréntesis: recibe la lista de todos los argumentos.
(define cantidad (lambda args (length args)))
(cantidad)                          ; ⇒ 0
(cantidad 'a 'b 'c)                 ; ⇒ 3
(define (con-etiqueta . datos) (cons 'datos datos))
(con-etiqueta 1 2 3)                ; ⇒ (datos 1 2 3)
(con-etiqueta)                      ; ⇒ (datos)

; Una lista con punto: los primeros son obligatorios y el resto va en una lista.
(define (dos-y-resto a b . resto) (list a b resto))
(dos-y-resto 1 2)                   ; ⇒ (1 2 ())
(dos-y-resto 1 2 3)                 ; ⇒ (1 2 (3))
(dos-y-resto 1 2 3 4 5)             ; ⇒ (1 2 (3 4 5))
((lambda (a b . resto) resto) 'x 'y 'z)   ; ⇒ (z)

; Con un argumento, falta el segundo obligatorio.
(dos-y-resto 1)                     ; ⇒ error
