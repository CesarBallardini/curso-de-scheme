; fuentes: TSPL-3.2-ej6, TSPL-3.2.1, ML-3-ej10, ML-3.93, DP-Q5.1-3, DP-Q5.1-5, PLLC-8.1, PLLC-8.2
; Una llamada está en posición de cola cuando su valor es, sin cambios, el
; valor del procedimiento que la hace. Los comentarios marcan cada llamada
; recursiva: «en cola» o «no en cola».

; pertenece? (sección 3.2): las dos llamadas posibles son la respuesta.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))        ; en cola

(pertenece? 'c '(a b c d))                     ; ⇒ #t

; k-esimo (sección 1.8): después de la llamada no queda nada por hacer.
; firma: (lista-de a) natural -> a
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))              ; en cola

(k-esimo '(a b c d) 3)                         ; ⇒ c

; largo (sección 3.1): al valor de la llamada todavía hay que sumarle 1.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))                  ; no en cola

(largo '(a b c d))                             ; ⇒ 4

; concatenada (sección 3.3): al valor de la llamada todavía hay que
; ponerle el primero adelante.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2)))) ; no en cola

(concatenada '(a b) '(c d))                    ; ⇒ (a b c d)

; Dentro de un let, el cuerpo está en posición de cola; las expresiones
; que dan los valores de las variables, no.
; ultimo-positivo: el último número positivo de la lista, o #f.
; firma: (lista-de numero) -> numero o #f
(define (ultimo-positivo l)
  (if (null? l)
      #f
      (let ((del-resto (ultimo-positivo (cdr l)))) ; no en cola
        (cond (del-resto del-resto)
              ((> (car l) 0) (car l))
              (else #f)))))

(ultimo-positivo '(4 -1 7 -3))                 ; ⇒ 7

; ultimo-positivo-desde: el mismo recorrido de izquierda a derecha,
; llevando el último positivo visto hasta ahora.
; firma: (lista-de numero) numero-o-#f -> numero o #f
(define (ultimo-positivo-desde l visto)
  (if (null? l)
      visto
      (let ((nuevo (if (> (car l) 0) (car l) visto)))
        (ultimo-positivo-desde (cdr l) nuevo))))  ; en cola

(ultimo-positivo-desde '(4 -1 7 -3) #f)        ; ⇒ 7

; En un and o un or, la última expresión está en posición de cola: si se
; llega a ella, su valor es el valor de todo el and o el or.
; todos-positivos?: si todos los números de l son positivos.
; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  (or (null? l)
      (and (> (car l) 0)
           (todos-positivos? (cdr l)))))       ; en cola

(todos-positivos? '(3 8 1))                    ; ⇒ #t
(todos-positivos? '(3 -8 1))                   ; ⇒ #f

; Una llamada que es un argumento nunca está en cola: su valor todavía
; tiene que llegar al procedimiento que la recibe.
(largo (concatenada '(a) '(b c)))              ; ⇒ 3
