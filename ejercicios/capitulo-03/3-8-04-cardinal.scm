; fuentes: ML-4.24, ML-4.5
;;; propuesto
; cardinal-con-repetidos: cuántos elementos distintos tiene una lista
; que puede tener repetidos, es decir, el cardinal del conjunto que
; representa en la primera representación de la sección.
; pertenece? (3.2) ya está escrita.
; (cardinal-con-repetidos '(rojo azul rojo)) ; ⇒ 2

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> natural
(define (cardinal-con-repetidos s)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las reglas de la especificación, una cláusula cada una: un primero que
; vuelve a aparecer en el resto ya se cuenta allí.
; firma: (lista-de a) -> natural
(define (cardinal-con-repetidos s)
  (cond ((null? s) 0)
        ((pertenece? (car s) (cdr s)) (cardinal-con-repetidos (cdr s)))
        (else (+ 1 (cardinal-con-repetidos (cdr s))))))
;;; pruebas
(probar "dos colores" (cardinal-con-repetidos '(rojo azul rojo)) 2)
(probar "el vacío" (cardinal-con-repetidos '()) 0)
(probar "sin repetidos" (cardinal-con-repetidos '(1 2 3)) 3)
(probar "todos iguales" (cardinal-con-repetidos '(5 5 5 5)) 1)
(probar "repetidos juntos y separados" (cardinal-con-repetidos '(a a b c b a)) 3)
(probar "listas como elementos" (cardinal-con-repetidos '((1 2) (2 1) (1 2))) 2)
;;; contexto
; El cardinal de (a b a) con las reglas, paso a paso.
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
;;; predecir
(pertenece? 'a '(b a))                         ; ⇒ #t
; (a b a) es a agregado a (b a). La a ya pertenece a (b a): el cardinal es el de (b a), sin sumar nada.
(pertenece? 'b '(a))                           ; ⇒ #f
; (b a) es b agregado a (a). La b no pertenece a (a): el cardinal es 1 más el de (a).
(pertenece? 'a '())                            ; ⇒ #f
; (a) es a agregado al vacío. Nada pertenece al vacío: el cardinal es 1 más el del vacío.
(+ 1 (+ 1 0))                                  ; ⇒ 2
; El cardinal del vacío es 0. Juntando los pasos: card (a b a) = card (b a) = 1 + card (a) = 1 + (1 + card ()) = 1 + (1 + 0).
