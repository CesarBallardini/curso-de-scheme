; fuentes: —
; Una lista de asociación es una lista de pares (clave . valor).
(define codigos '((rosario . 341) (santa-fe . 342) (parana . 343) (cordoba . 351)))
(assq 'santa-fe codigos)         ; ⇒ (santa-fe . 342)
(cdr (assq 'santa-fe codigos))   ; ⇒ 342
(assq 'mendoza codigos)          ; ⇒ #f

; Si la clave se repite, vale el primer par.
(assq 'a '((a . 1) (b . 2) (a . 3)))        ; ⇒ (a . 1)

; assv compara con eqv? (números); assoc, con equal? (cadenas, listas).
(define dias '((1 . lunes) (2 . martes) (3 . miercoles) (4 . jueves)
               (5 . viernes) (6 . sabado) (7 . domingo)))
(assv 3 dias)                    ; ⇒ (3 . miercoles)
(define precios '(("mate" . 1500) ("cafe" . 2200) ("te" . 1200)))
(assoc "cafe" precios)           ; ⇒ ("cafe" . 2200)
(assv "cafe" precios)            ; ⇒ #f

; cond con =>: pasa el valor de la condición al procedimiento que sigue
; a la flecha; else da el valor por omisión.
(define (codigo-de-area ciudad)
  (cond ((assq ciudad codigos) => cdr)
        (else 'desconocido)))
(codigo-de-area 'parana)         ; ⇒ 343
(codigo-de-area 'mendoza)        ; ⇒ desconocido

; Sin la flecha, la búsqueda se escribe dos veces.
(define (codigo-de-area-2 ciudad)
  (if (assq ciudad codigos)
      (cdr (assq ciudad codigos))
      'desconocido))
(codigo-de-area-2 'parana)       ; ⇒ 343

; Después de la flecha puede ir cualquier procedimiento de un argumento.
(define (precio-con-descuento producto)
  (cond ((assoc producto precios) => (lambda (par) (* 9/10 (cdr par))))
        (else 'sin-precio)))
(precio-con-descuento "cafe")    ; ⇒ 1980
(precio-con-descuento "yerba")   ; ⇒ sin-precio

; El cdr de #f es un error.
(cdr (assq 'mendoza codigos))    ; ⇒ error
