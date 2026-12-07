; fuentes: TLS-insert-g, TLS-insertL-f, TLS-mandamiento-9
; Dos funciones de la sección 3.5 (el ejemplo 3-5-insertar y el
; ejercicio 3-5-06): nuevo justo después, o justo antes, de la primera
; aparición de viejo.

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-derecha nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons viejo (cons nuevo (cdr l))))
        (else (cons (car l) (insertado-a-la-derecha nuevo viejo (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (cons viejo (cdr l))))
        (else (cons (car l) (insertado-a-la-izquierda nuevo viejo (cdr l))))))

(insertado-a-la-derecha 'dulce 'leche '(pan con leche y queso)) ; ⇒ (pan con leche dulce y queso)
(insertado-a-la-izquierda 'dulce 'leche '(pan con leche y queso)) ; ⇒ (pan con dulce leche y queso)

; Difieren en una sola línea: cómo se arma el resultado cuando aparece
; viejo, a partir de nuevo, viejo y el resto de la lista. Esa cuenta
; pasa a ser un parámetro, armado, una función de tres argumentos.
; firma: (a a (lista-de a) -> (lista-de a)) a a (lista-de a) -> (lista-de a)
(define (insertado-segun armado nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (armado nuevo viejo (cdr l)))
        (else (cons (car l) (insertado-segun armado nuevo viejo (cdr l))))))

; Las dos maneras de armar, con nombre.
; firma: a a (lista-de a) -> (lista-de a)
(define (viejo-primero nuevo viejo resto)
  (cons viejo (cons nuevo resto)))

; firma: a a (lista-de a) -> (lista-de a)
(define (nuevo-primero nuevo viejo resto)
  (cons nuevo (cons viejo resto)))

(viejo-primero 'b 'a '(c d))                   ; ⇒ (a b c d)
(nuevo-primero 'b 'a '(c d))                   ; ⇒ (b a c d)

; Las dos funciones de antes, como casos particulares.
; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-derecha nuevo viejo l)
  (insertado-segun viejo-primero nuevo viejo l))

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda nuevo viejo l)
  (insertado-segun nuevo-primero nuevo viejo l))

(insertado-a-la-derecha 'dulce 'leche '(pan con leche y queso)) ; ⇒ (pan con leche dulce y queso)
(insertado-a-la-izquierda 'dulce 'leche '(pan con leche y queso)) ; ⇒ (pan con dulce leche y queso)
(insertado-a-la-derecha 'z 'x '(a b c))        ; ⇒ (a b c)

; Las funciones de armar se usan una sola vez: se pueden escribir en el
; lugar, sin nombre.
(insertado-segun (lambda (nuevo viejo resto) (cons viejo (cons nuevo resto)))
                 3 2 '(1 2 4))                 ; ⇒ (1 2 3 4)
(insertado-segun (lambda (nuevo viejo resto) (cons nuevo (cons viejo resto)))
                 1 2 '(2 3))                   ; ⇒ (1 2 3)

; Otra manera de armar, que nadie había escrito: nuevo a los dos lados.
(insertado-segun (lambda (nuevo viejo resto) (cons nuevo (cons viejo (cons nuevo resto))))
                 '* 'centro '(arriba centro abajo)) ; ⇒ (arriba * centro * abajo)
