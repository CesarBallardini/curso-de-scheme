; fuentes: TYS-2.2.3-ej1, TYS-2.2.3-ej2, TYS-2.2.3-ej3, 61A-L4.1, TSPL-2.1-ej2, L5-ej5, CA-ej-cajas-punteros-pares
; cons arma un par con dos valores cualesquiera.
(cons 1 #t)                         ; ⇒ (1 . #t)
(cons 'mate "amargo")               ; ⇒ (mate . "amargo")

; Un par citado es un dato.
'(1 . #t)                           ; ⇒ (1 . #t)

; car y cdr: las dos partes del par.
(define x (cons 1 #t))
(car x)                             ; ⇒ 1
(cdr x)                             ; ⇒ #t
(pair? x)                           ; ⇒ #t
(pair? 1)                           ; ⇒ #f

; Las dos reglas: car devuelve lo primero que recibió cons, y cdr lo segundo.
(car (cons 'a 'b))                  ; ⇒ a
(cdr (cons 'a 'b))                  ; ⇒ b

; Un par puede guardar otro par.
(define y (cons 'a (cons 'b 'c)))
(cdr y)                             ; ⇒ (b . c)
(car (cdr y))                       ; ⇒ b

; Cada cons arma un par nuevo, y dos definiciones pueden compartir un par.
(define chico (cons 'b 'c))
(define grande (cons 'a chico))
grande                              ; ⇒ (a b . c)
(eq? (cdr grande) chico)            ; ⇒ #t

; Sin la comilla, el par se toma como una combinación, y da un error.
(1 . #t)                            ; ⇒ error
