; fuentes: C311-a1-12
;;; propuesto
; Cada lista se puede escribir con la notación de pares con punto: cada
; par como (car . cdr), y la lista vacía como (). Escribir esa forma de
; cada lista como una cadena, entre comillas dobles, con todos los puntos.
; Por ejemplo, la lista (a) se escribe "(a . ())".
;
; Para probar una escritura antes de responder, se la puede citar en una
; línea al final del bloque y pulsar Ejecutar: '(a . ()) vale (a).

; 1. (x y z)
(define con-puntos-1 ...)
; 2. ((x) y)
(define con-puntos-2 ...)
; 3. (x (y z) . w)
(define con-puntos-3 ...)
;;; solucion
(define con-puntos-1 "(x . (y . (z . ())))")
(define con-puntos-2 "((x . ()) . (y . ()))")
(define con-puntos-3 "(x . ((y . (z . ())) . w))")
;;; pruebas
; La cadena sin espacios y sin una comilla inicial.
(define (sin-blancos caracteres)
  (cond ((null? caracteres) '())
        ((char-whitespace? (car caracteres)) (sin-blancos (cdr caracteres)))
        (else (cons (car caracteres) (sin-blancos (cdr caracteres))))))
(define (normalizada texto)
  (let ((caracteres (sin-blancos (string->list texto))))
    (if (and (pair? caracteres) (char=? (car caracteres) #\'))
        (list->string (cdr caracteres))
        (list->string caracteres))))
; Cuántos puntos tiene la cadena.
(define (puntos caracteres)
  (cond ((null? caracteres) 0)
        ((char=? (car caracteres) #\.) (+ 1 (puntos (cdr caracteres))))
        (else (puntos (cdr caracteres)))))
(define (cantidad-de-puntos texto)
  (puntos (string->list texto)))

(probar "1: es una cadena" (string? con-puntos-1) #t)
(probar "1: tiene un punto por cada par de (x y z)" (= (cantidad-de-puntos con-puntos-1) 3) #t)
(probar "1: es (x y z) con todos los puntos" (equal? (normalizada con-puntos-1) "(x.(y.(z.())))") #t)
(probar "2: es una cadena" (string? con-puntos-2) #t)
(probar "2: tiene un punto por cada par de ((x) y)" (= (cantidad-de-puntos con-puntos-2) 3) #t)
(probar "2: es ((x) y) con todos los puntos" (equal? (normalizada con-puntos-2) "((x.()).(y.()))") #t)
(probar "3: es una cadena" (string? con-puntos-3) #t)
(probar "3: tiene un punto por cada par de (x (y z) . w)" (= (cantidad-de-puntos con-puntos-3) 4) #t)
(probar "3: es (x (y z) . w) con todos los puntos" (equal? (normalizada con-puntos-3) "(x.((y.(z.())).w))") #t)
