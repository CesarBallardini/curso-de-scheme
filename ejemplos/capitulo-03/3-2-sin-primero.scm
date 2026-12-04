; fuentes: TLS-rember, TLS-mandamiento-6, C311-a1-3, C311-a1, NAV-9.11, TEC-T1-2.4, MIC-ej-borrar
; sin-primero: la lista l sin la primera aparición de x. Si x no está, l
; queda igual. Los elementos anteriores a x se vuelven a poner delante,
; con cons, a la vuelta de la recursión.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(sin-primero 'pan '(yerba pan queso))          ; ⇒ (yerba queso)
(sin-primero 'yerba '(yerba pan queso))        ; ⇒ (pan queso)
(sin-primero 'queso '(yerba pan queso))        ; ⇒ (yerba pan)
(sin-primero 'leche '(yerba pan queso))        ; ⇒ (yerba pan queso)

; Solo la primera aparición: la segunda queda.
(sin-primero 'pan '(pan yerba pan))            ; ⇒ (yerba pan)
(sin-primero 'pan '())                         ; ⇒ ()
