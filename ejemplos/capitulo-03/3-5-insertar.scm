; fuentes: TLS-insertR, TLS-subst, ML-3.28
; insertado-a-la-derecha: la lista l con nuevo agregado justo después de
; la primera aparición de viejo. Si viejo no está, l queda igual.
; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-derecha nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons viejo (cons nuevo (cdr l))))
        (else (cons (car l) (insertado-a-la-derecha nuevo viejo (cdr l))))))

(insertado-a-la-derecha 'jueves 'miercoles '(lunes martes miercoles viernes))
; ⇒ (lunes martes miercoles jueves viernes)
(insertado-a-la-derecha 'dulce 'leche '(pan con leche y queso)) ; ⇒ (pan con leche dulce y queso)
(insertado-a-la-derecha 'z 'x '(a b c))        ; ⇒ (a b c)
(insertado-a-la-derecha 'y 'x '(x a x))        ; ⇒ (x y a x)

; Primer intento: la cláusula del viejo devuelve el resto. Se pierde el
; viejo, y el nuevo no aparece: es sin-primero.
(define (primer-intento nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cdr l))
        (else (cons (car l) (primer-intento nuevo viejo (cdr l))))))

(primer-intento 'jueves 'miercoles '(lunes martes miercoles viernes))
; ⇒ (lunes martes viernes)

; Segundo intento: el nuevo va delante del resto, pero el viejo sigue
; perdido. El nuevo ocupa su lugar.
(define (segundo-intento nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (cdr l)))
        (else (cons (car l) (segundo-intento nuevo viejo (cdr l))))))

(segundo-intento 'jueves 'miercoles '(lunes martes miercoles viernes))
; ⇒ (lunes martes jueves viernes)

; El segundo intento no inserta, pero sustituye: con su nombre propio,
; es una función útil.
; sustituido-el-primero: l con la primera aparición de viejo cambiada
; por nuevo.
; firma: a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (cdr l)))
        (else (cons (car l) (sustituido-el-primero nuevo viejo (cdr l))))))

(sustituido-el-primero 'te 'mate '(agua mate leche mate)) ; ⇒ (agua te leche mate)
(sustituido-el-primero 'te 'cafe '(agua mate))  ; ⇒ (agua mate)
