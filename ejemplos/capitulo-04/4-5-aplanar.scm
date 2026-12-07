; fuentes: L99-P07, FRSF-guia2-ej22, PDR-RES-011, FT98-PS2-T5, MIC-ej-aplanar
; Aplanar una lista anidada: la lista de sus átomos, en el orden en que
; aparecen escritos, sin ningún paréntesis interior. Son las hojas del
; árbol, de izquierda a derecha.

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; aplanada: los átomos de l, a cualquier profundidad, en una lista plana.
; Un primero que es un átomo pasa al resultado con cons; uno que es una
; lista se aplana también, y su resultado se pega adelante con append.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cons (car l) (aplanada (cdr l))))
        (else (append (aplanada (car l))
                      (aplanada (cdr l))))))

(aplanada '(1 (2 (3 4)) 5))            ; ⇒ (1 2 3 4 5)
(aplanada '((a b) c (d (e f))))        ; ⇒ (a b c d e f)
(aplanada '(sol luna mar))             ; ⇒ (sol luna mar)
(aplanada '(((sol))))                  ; ⇒ (sol)
(aplanada '())                         ; ⇒ ()
; Una lista vacía interior es un átomo para atomo?: queda en el resultado.
(aplanada '(sol () mar))               ; ⇒ (sol () mar)

; aplanada-sobre: los átomos de l puestos delante de resto, sin append.
; Primero se aplana el cdr sobre resto, y sobre eso, el car.
; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada-sobre l resto)
  (cond ((null? l) resto)
        ((atomo? (car l)) (cons (car l) (aplanada-sobre (cdr l) resto)))
        (else (aplanada-sobre (car l) (aplanada-sobre (cdr l) resto)))))

(aplanada-sobre '(1 (2 (3 4)) 5) '())  ; ⇒ (1 2 3 4 5)
(aplanada-sobre '((a) b) '(z))         ; ⇒ (a b z)
