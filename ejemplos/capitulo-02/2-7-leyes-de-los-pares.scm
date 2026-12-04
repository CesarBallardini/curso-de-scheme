; fuentes: ML-2.21, MIC-ej-estatico-dinamico
; Las tres leyes de los pares, comprobadas con unos valores:
;   ley del car:      (car (cons a b)) = a
;   ley del cdr:      (cdr (cons a b)) = b
;   ley del rearmado: (cons (car p) (cdr p)) = p, si p es un par
(car (cons 'mate "amargo"))                    ; ⇒ mate
(cdr (cons 'mate "amargo"))                    ; ⇒ "amargo"

(define p (cons 3 8))
(equal? (cons (car p) (cdr p)) p)              ; ⇒ #t
; Igual, pero no el mismo par: cons arma uno nuevo.
(eq? (cons (car p) (cdr p)) p)                 ; ⇒ #f
; Si p no es un par, el lado izquierdo no tiene valor.
(cons (car '()) (cdr '()))                     ; ⇒ error

; Las ecuaciones de las preguntas.
(list (pair? (cons 1 2)) (null? (cons 1 2)) (null? '())) ; ⇒ (#t #f #t)

; La notación de listas: una lista citada que no es vacía es el cons de su
; primer elemento y de la lista citada del resto.
(equal? '(7 4 9) (cons 7 '(4 9)))              ; ⇒ #t
(equal? '(4 9) (cons 4 '(9)))                  ; ⇒ #t
(equal? '(9) (cons 9 '()))                     ; ⇒ #t

; El primero de una lista literal, sin ejecutar nada: cada paso vale lo
; mismo que el anterior.
(car '(7 4 9))                                 ; ⇒ 7
(car (cons 7 '(4 9)))                          ; ⇒ 7
7                                              ; ⇒ 7

; Con la notación aplicada en cada nivel, la lista entera es una cadena
; de cons, y cada elemento se alcanza con car y cdr.
(cons 7 (cons 4 (cons 9 '())))                 ; ⇒ (7 4 9)
(car (cdr (cons 7 (cons 4 (cons 9 '())))))     ; ⇒ 4
