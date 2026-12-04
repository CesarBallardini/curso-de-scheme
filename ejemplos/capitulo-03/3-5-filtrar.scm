; fuentes: FRSF-rkt01-molde4, TLS-no-nums, TLS-all-nums, CS017-F17-HW3-1, C311-F24-a1, 6090-HW5-1
; El molde «filtrar»: dos ramas para un cons. Si el primero cumple, va
; delante del resultado del resto; si no, se saltea.

; solo-numeros: los números de una lista de átomos, en el mismo orden.
; firma: (lista-de atomo) -> (lista-de numero)
(define (solo-numeros l)
  (cond ((null? l) '())
        ((number? (car l)) (cons (car l) (solo-numeros (cdr l))))
        (else (solo-numeros (cdr l)))))

(solo-numeros '(5 peras 2 manzanas 12 uvas))   ; ⇒ (5 2 12)
(solo-numeros '(peras uvas))                   ; ⇒ ()
(solo-numeros '())                             ; ⇒ ()

; sin-numeros: lo contrario, quitar los números. Las dos ramas cambian
; de lugar.
; firma: (lista-de atomo) -> (lista-de atomo)
(define (sin-numeros l)
  (cond ((null? l) '())
        ((number? (car l)) (sin-numeros (cdr l)))
        (else (cons (car l) (sin-numeros (cdr l))))))

(sin-numeros '(5 peras 2 manzanas 12 uvas))    ; ⇒ (peras manzanas uvas)

; Entre las dos se reparten todos los elementos.
(+ (length (solo-numeros '(5 peras 2 manzanas 12 uvas)))
   (length (sin-numeros '(5 peras 2 manzanas 12 uvas)))) ; ⇒ 6

; impares y pares de una lista de enteros: la misma forma, con otra
; pregunta.
; firma: (lista-de entero) -> (lista-de entero)
(define (impares l)
  (cond ((null? l) '())
        ((odd? (car l)) (cons (car l) (impares (cdr l))))
        (else (impares (cdr l)))))

; firma: (lista-de entero) -> (lista-de entero)
(define (pares l)
  (cond ((null? l) '())
        ((even? (car l)) (cons (car l) (pares (cdr l))))
        (else (pares (cdr l)))))

(impares '(3 8 5 2 10 7))                      ; ⇒ (3 5 7)
(pares '(3 8 5 2 10 7))                        ; ⇒ (8 2 10)
(pares '(1 3 5))                               ; ⇒ ()
