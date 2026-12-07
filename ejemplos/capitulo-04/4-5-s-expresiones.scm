; fuentes: UA-T4-1, L13-ej2, L13-ej3, FT98-PS2-T4, HtDP2e-ej-316, HtDP2e-mp-19.3, TLS-mandamiento-1c, TLS-mandamiento-4c, TLS-mandamiento-7, TLS-5.8-5.14, SICP-ej-contar-hojas
; Una S-expresión es un átomo o una lista de S-expresiones. Una lista con
; listas adentro es un árbol: sus elementos son los hijos, las sublistas
; son nodos internos y los átomos son las hojas.

; atomo?, de la sección 1.6: todo lo que no es un par, '() incluida.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

(define arbol '((a b) c (d (e f))))

(length arbol)                         ; ⇒ 3
(car arbol)                            ; ⇒ (a b)
(atomo? (car arbol))                   ; ⇒ #f
(car (cdr arbol))                      ; ⇒ c
(atomo? (car (cdr arbol)))             ; ⇒ #t
(car (cdr (cdr arbol)))                ; ⇒ (d (e f))

; cantidad-atomos: cuántos átomos hay en l, a cualquier profundidad.
; Tres preguntas: la lista vacía, un primero que es un átomo, y un
; primero que es una lista. En la tercera se recurre sobre el car y
; sobre el cdr.
; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  (cond ((null? l) 0)
        ((atomo? (car l)) (+ 1 (cantidad-atomos (cdr l))))
        (else (+ (cantidad-atomos (car l))
                 (cantidad-atomos (cdr l))))))

(cantidad-atomos '(a b c))             ; ⇒ 3
(cantidad-atomos '((a b) c))           ; ⇒ 3
(cantidad-atomos arbol)                ; ⇒ 6
(cantidad-atomos '())                  ; ⇒ 0
(cantidad-atomos '(((a))))             ; ⇒ 1
(length '(((a))))                      ; ⇒ 1
; Para atomo?, la lista vacía es un átomo: adentro de otra lista, cuenta.
(cantidad-atomos '(a () b))            ; ⇒ 3

; apariciones-profundas: cuántas veces aparece el átomo x en l, a
; cualquier profundidad. La pregunta del átomo se parte en dos: si es x
; o si no lo es.
; firma: s-expresion (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (cond ((null? l) 0)
        ((atomo? (car l))
         (cond ((equal? x (car l)) (+ 1 (apariciones-profundas x (cdr l))))
               (else (apariciones-profundas x (cdr l)))))
        (else (+ (apariciones-profundas x (car l))
                 (apariciones-profundas x (cdr l))))))

(define pedido '((mate cocido) (te (mate)) mate))

(apariciones-profundas 'mate pedido)   ; ⇒ 3
(apariciones-profundas 'te pedido)     ; ⇒ 1
(apariciones-profundas 'cafe pedido)   ; ⇒ 0
(apariciones-profundas 'mate '())      ; ⇒ 0
