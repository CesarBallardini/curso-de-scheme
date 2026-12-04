; fuentes: UA-P03-E1d, FRBA08-G3-1.2/1.3, CS2500-S23-HW5-1f
;;; propuesto
; pertenece?, de la sección, ya está escrita. Con ella:
; caracter-en?: si el carácter c aparece en la cadena s (string->list, de
; la sección 1.3, da la lista de sus caracteres);
; pelota-en?: si la pelota p está en la lista de pelotas l. Una pelota es
; (list x y color), como en la sección 3.1.
; (caracter-en? #\t "mate") ; ⇒ #t
; (pelota-en? (pelota 30 40 'roja) (list (pelota 30 40 'roja))) ; ⇒ #t

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: numero numero simbolo -> pelota
(define (pelota x y color)
  (list x y color))

; firma: caracter cadena -> booleano
(define (caracter-en? c s)
  ...)

; firma: pelota (lista-de pelota) -> booleano
(define (pelota-en? p l)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: numero numero simbolo -> pelota
(define (pelota x y color)
  (list x y color))

; firma: caracter cadena -> booleano
(define (caracter-en? c s)
  (pertenece? c (string->list s)))

; firma: pelota (lista-de pelota) -> booleano
(define (pelota-en? p l)
  (pertenece? p l))
;;; pruebas
(define mesa (list (pelota 30 40 'roja) (pelota 150 90 'azul)))
(probar "una letra de la cadena" (caracter-en? #\t "mate") #t)
(probar "la primera letra" (caracter-en? #\m "mate") #t)
(probar "una letra que no está" (caracter-en? #\x "mate") #f)
(probar "en la cadena vacía" (caracter-en? #\a "") #f)
(probar "mayúscula y minúscula son distintas" (caracter-en? #\M "mate") #f)
(probar "una pelota igual, armada de nuevo" (pelota-en? (pelota 150 90 'azul) mesa) #t)
(probar "otro color en el mismo lugar" (pelota-en? (pelota 30 40 'verde) mesa) #f)
(probar "en una mesa vacía" (pelota-en? (pelota 30 40 'roja) '()) #f)
;;; contexto
(define (pelota x y color)
  (list x y color))
(define mesa (list (pelota 30 40 'roja) (pelota 150 90 'azul)))
;;; predecir
(member (pelota 150 90 'azul) mesa)            ; ⇒ ((150 90 azul))
; member compara con equal?: una pelota armada de nuevo es igual, elemento a elemento, a la de la mesa. Devuelve la cola que empieza en ella.
(memq (pelota 150 90 'azul) mesa)              ; ⇒ #f
; memq compara con eq?: dos listas armadas por separado son objetos distintos, aunque se escriban igual.
(memq (car mesa) mesa)                         ; ⇒ ((30 40 roja) (150 90 azul))
; (car mesa) es la misma pelota de la lista, no una copia: eq? la reconoce.
(memv #\t (string->list "mate"))               ; ⇒ (#\t #\e)
; memv compara con eqv?, que sirve para caracteres y números. Con memq, el informe no asegura el resultado para caracteres.
