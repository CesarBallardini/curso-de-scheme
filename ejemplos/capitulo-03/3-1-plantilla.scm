; fuentes: FRSF-rkt01, CS2500-S23-Lab5-mp3, PRE-4.3.1, TEC-EX-15+17, FRBA-M4b, FRM-TP5, MIC-ej-patrones, MIC-ej-ml-patrones
; La plantilla de una recursión sobre una lista sale de cuatro preguntas
; sobre el dato:
;   ¿cuántos casos?               dos: la vacía y un cons
;   ¿cómo se distinguen?          con null?
;   ¿qué selectores?              car y cdr, en el caso cons
;   ¿dónde está la autorreferencia? en el cdr, que es otra lista
;
;   (define (f l)
;     (cond ((null? l) ...)
;           (else (... (car l) ... (f (cdr l)) ...))))

; largo: la cantidad de elementos. Caso vacío: 0. Caso cons: uno más que
; el largo del resto.
; firma: (lista-de a) -> natural
(define (largo l)
  (cond ((null? l) 0)
        (else (+ 1 (largo (cdr l))))))

(largo '(sauce tala ceibo))                    ; ⇒ 3
(largo '())                                    ; ⇒ 0
(largo '((1 2) (3 4 5)))                       ; ⇒ 2

; lista-de-atomos?, de la sección 1.8: el caso cons se parte en dos según
; el car, y solo una rama llama con el cdr.
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de a) -> booleano
(define (lista-de-atomos? l)
  (cond ((null? l) #t)
        ((atomo? (car l)) (lista-de-atomos? (cdr l)))
        (else #f)))

(lista-de-atomos? '(sauce tala ceibo))         ; ⇒ #t
(lista-de-atomos? '(sauce (tala) ceibo))       ; ⇒ #f

; contiene?: si x es uno de los elementos. Caso vacío: #f. Caso cons: el
; car es x, o el resto lo contiene.
; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (cond ((null? l) #f)
        (else (or (equal? x (car l))
                  (contiene? x (cdr l))))))

(contiene? 'tala '(sauce tala ceibo))          ; ⇒ #t
(contiene? 'ombu '(sauce tala ceibo))          ; ⇒ #f
(contiene? 'ombu '())                          ; ⇒ #f
(contiene? "dos" '("uno" "dos"))               ; ⇒ #t
