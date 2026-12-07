; fuentes: TLS-insertR-star, TLS-insertL-star
;;; propuesto
; insertado-a-la-derecha-profundo: l con nuevo agregado justo después de
; cada aparición de viejo, a cualquier profundidad.
; insertado-a-la-izquierda-profundo: l con nuevo agregado justo antes de
; cada aparición de viejo, a cualquier profundidad.
; Las dos comparan con equal? y conservan la forma de l.
; (insertado-a-la-derecha-profundo 'azul 'mar '((el mar) dice (mar))) ; ⇒ ((el mar azul) dice (mar azul))
; (insertado-a-la-izquierda-profundo 'un 'rio '(rio (y (rio)))) ; ⇒ (un rio (y (un rio)))

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (insertado-a-la-derecha-profundo nuevo viejo l)
  ...)

; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (insertado-a-la-izquierda-profundo nuevo viejo l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres preguntas, con la del átomo partida en dos, como en
; sustituida. Con el átomo igual a viejo, quedan los dos: viejo y,
; después, nuevo.
; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (insertado-a-la-derecha-profundo nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((equal? (car l) viejo)
                (cons viejo
                      (cons nuevo
                            (insertado-a-la-derecha-profundo nuevo viejo (cdr l)))))
               (else (cons (car l)
                           (insertado-a-la-derecha-profundo nuevo viejo (cdr l))))))
        (else (cons (insertado-a-la-derecha-profundo nuevo viejo (car l))
                    (insertado-a-la-derecha-profundo nuevo viejo (cdr l))))))

; La misma, con los dos cons del átomo igual en el otro orden: nuevo y,
; después, viejo.
; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (insertado-a-la-izquierda-profundo nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((equal? (car l) viejo)
                (cons nuevo
                      (cons viejo
                            (insertado-a-la-izquierda-profundo nuevo viejo (cdr l)))))
               (else (cons (car l)
                           (insertado-a-la-izquierda-profundo nuevo viejo (cdr l))))))
        (else (cons (insertado-a-la-izquierda-profundo nuevo viejo (car l))
                    (insertado-a-la-izquierda-profundo nuevo viejo (cdr l))))))
;;; alternativa con-reemplazo
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Cada átomo se cambia por una lista de elementos: viejo y nuevo si es
; viejo, y el átomo solo si no lo es. append pone esos elementos delante
; del resto, ya procesado.
; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (insertado-a-la-derecha-profundo nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (append (if (equal? (car l) viejo)
                     (list viejo nuevo)
                     (list (car l)))
                 (insertado-a-la-derecha-profundo nuevo viejo (cdr l))))
        (else (cons (insertado-a-la-derecha-profundo nuevo viejo (car l))
                    (insertado-a-la-derecha-profundo nuevo viejo (cdr l))))))

; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (insertado-a-la-izquierda-profundo nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (append (if (equal? (car l) viejo)
                     (list nuevo viejo)
                     (list (car l)))
                 (insertado-a-la-izquierda-profundo nuevo viejo (cdr l))))
        (else (cons (insertado-a-la-izquierda-profundo nuevo viejo (car l))
                    (insertado-a-la-izquierda-profundo nuevo viejo (cdr l))))))
;;; pruebas
(define poema '((el mar) dice (((mar))) (y (el (rio)) mar) mar))
(probar "derecha: en todos los niveles"
        (insertado-a-la-derecha-profundo 'azul 'mar poema)
        '((el mar azul) dice (((mar azul))) (y (el (rio)) mar azul) mar azul))
(probar "izquierda: en todos los niveles"
        (insertado-a-la-izquierda-profundo 'el 'rio poema)
        '((el mar) dice (((mar))) (y (el (el rio)) mar) mar))
(probar "derecha: un átomo que no está"
        (insertado-a-la-derecha-profundo 'azul 'lago poema)
        poema)
(probar "izquierda: un átomo que no está"
        (insertado-a-la-izquierda-profundo 'un 'lago poema)
        poema)
(probar "derecha: la lista vacía" (insertado-a-la-derecha-profundo 'b 'a '()) '())
(probar "izquierda: la lista vacía" (insertado-a-la-izquierda-profundo 'b 'a '()) '())
(probar "derecha: una lista plana"
        (insertado-a-la-derecha-profundo 'y 'x '(x a x))
        '(x y a x y))
(probar "izquierda: una lista plana"
        (insertado-a-la-izquierda-profundo 'y 'x '(x a x))
        '(y x a y x))
(probar "derecha: nuevo igual a viejo termina"
        (insertado-a-la-derecha-profundo 'a 'a '(a (b a)))
        '(a a (b a a)))
(probar "izquierda: números en sublistas"
        (insertado-a-la-izquierda-profundo 0 1 '((1 2) (3 (1))))
        '((0 1 2) (3 (0 1))))
(probar "derecha: nuevo es una lista"
        (insertado-a-la-derecha-profundo '(x) 'a '((a) b))
        '((a (x)) b))
