; fuentes: TLS-occur, CA-7.6, C311-F15-a1-4, CS2500-S23-HW5-1b, MIC-9.3.i-iii
; Contar los que cumplen: el molde «acumular» con una suma condicional.
; Cada elemento suma 1 si cumple la condición, y 0 si no.

; apariciones: cuántas veces aparece x en l. Tres casos: la vacía, un
; primero igual a x y un primero distinto.
; firma: a (lista-de a) -> numero
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

(apariciones 'mate '(mate cafe mate te mate))  ; ⇒ 3
(apariciones 'yerba '(mate cafe mate te mate)) ; ⇒ 0
(apariciones 'mate '())                        ; ⇒ 0
(apariciones "dos" '("uno" "dos" "tres" "dos")) ; ⇒ 2
(apariciones '(1 2) '((1 2) (2 1) (1 2)))      ; ⇒ 2

; cantidad-de-pares: cuántos números pares hay en l. El if decide si se
; suma 1 o 0: es la misma suma condicional, escrita en dos casos.
; firma: (lista-de numero) -> numero
(define (cantidad-de-pares l)
  (if (null? l)
      0
      (+ (if (even? (car l)) 1 0)
         (cantidad-de-pares (cdr l)))))

(cantidad-de-pares '(3 8 5 2 10))              ; ⇒ 3
(cantidad-de-pares '(1 3 5))                   ; ⇒ 0
(cantidad-de-pares '())                        ; ⇒ 0

; Las pelotas de la sección 3.1: cuántas están dentro de la mesa. La
; plantilla de la lista llama a la pregunta sobre una pelota.
; firma: numero numero simbolo -> pelota
(define (pelota x y color)
  (list x y color))

; firma: pelota -> numero
(define (pelota-x p)
  (car p))

; firma: pelota -> numero
(define (pelota-y p)
  (car (cdr p)))

(define ancho-de-la-mesa 200)
(define alto-de-la-mesa 100)

; firma: pelota -> booleano
(define (en-la-mesa? p)
  (and (<= 0 (pelota-x p) ancho-de-la-mesa)
       (<= 0 (pelota-y p) alto-de-la-mesa)))

; firma: (lista-de pelota) -> numero
(define (cantidad-en-la-mesa l)
  (cond ((null? l) 0)
        ((en-la-mesa? (car l)) (+ 1 (cantidad-en-la-mesa (cdr l))))
        (else (cantidad-en-la-mesa (cdr l)))))

(define roja (pelota 30 40 'roja))
(define azul (pelota 150 90 'azul))
(define perdida (pelota 230 10 'verde))

(cantidad-en-la-mesa (list roja perdida azul)) ; ⇒ 2
(cantidad-en-la-mesa (list perdida))           ; ⇒ 0
(cantidad-en-la-mesa '())                      ; ⇒ 0
