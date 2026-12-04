; fuentes: TLS-insertL, TLS-subst2, TLS-multiinsertR, TLS-multiinsertL, TLS-multiinsertLR, C311-a1-2
;;; propuesto
; Cada función sale de la anterior con un cambio chico. Todas comparan
; con equal?.
; insertado-a-la-izquierda: nuevo agregado justo antes de la primera
; aparición de viejo.
; sustituido-el-primero-de-dos: la primera aparición de v1 o de v2,
; la que esté antes, cambiada por nuevo.
; insertado-a-la-derecha-de-todos: nuevo después de cada aparición de viejo.
; insertado-a-la-izquierda-de-todos: nuevo antes de cada aparición de viejo.
; insertado-a-los-costados: nuevo antes de cada aparición de izq y después
; de cada aparición de der, en una sola pasada.
; (insertado-a-la-izquierda 'c 'd '(a b d e d)) ; ⇒ (a b c d e d)
; (sustituido-el-primero-de-dos 'x 'b 'c '(a c b c)) ; ⇒ (a x b c)
; (insertado-a-la-derecha-de-todos 'y 'x '(x a x)) ; ⇒ (x y a x y)
; (insertado-a-la-izquierda-de-todos 'y 'x '(x a x)) ; ⇒ (y x a y x)
; (insertado-a-los-costados '* 'a 'b '(a b c)) ; ⇒ (* a b * c)

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda nuevo viejo l)
  ...)

; firma: a a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero-de-dos nuevo v1 v2 l)
  ...)

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-derecha-de-todos nuevo viejo l)
  ...)

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda-de-todos nuevo viejo l)
  ...)

; firma: a a a (lista-de a) -> (lista-de a)
(define (insertado-a-los-costados nuevo izq der l)
  ...)
;;; solucion
; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo l))
        (else (cons (car l) (insertado-a-la-izquierda nuevo viejo (cdr l))))))

; firma: a a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero-de-dos nuevo v1 v2 l)
  (cond ((null? l) '())
        ((or (equal? (car l) v1) (equal? (car l) v2)) (cons nuevo (cdr l)))
        (else (cons (car l) (sustituido-el-primero-de-dos nuevo v1 v2 (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-derecha-de-todos nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons viejo (cons nuevo (insertado-a-la-derecha-de-todos nuevo viejo (cdr l)))))
        (else (cons (car l) (insertado-a-la-derecha-de-todos nuevo viejo (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda-de-todos nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons nuevo (cons viejo (insertado-a-la-izquierda-de-todos nuevo viejo (cdr l)))))
        (else (cons (car l) (insertado-a-la-izquierda-de-todos nuevo viejo (cdr l))))))

; firma: a a a (lista-de a) -> (lista-de a)
(define (insertado-a-los-costados nuevo izq der l)
  (cond ((null? l) '())
        ((equal? (car l) izq)
         (cons nuevo (cons izq (insertado-a-los-costados nuevo izq der (cdr l)))))
        ((equal? (car l) der)
         (cons der (cons nuevo (insertado-a-los-costados nuevo izq der (cdr l)))))
        (else (cons (car l) (insertado-a-los-costados nuevo izq der (cdr l))))))
;;; alternativa sin-simplificar
; Las dos primeras antes de simplificar: insertado-a-la-izquierda vuelve a
; armar el par del viejo, y sustituido-el-primero-de-dos tiene una cláusula
; por cada viejo, antes de juntarlas con or. Las demás, como en la solución.
; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (cons viejo (cdr l))))
        (else (cons (car l) (insertado-a-la-izquierda nuevo viejo (cdr l))))))

; firma: a a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero-de-dos nuevo v1 v2 l)
  (cond ((null? l) '())
        ((equal? (car l) v1) (cons nuevo (cdr l)))
        ((equal? (car l) v2) (cons nuevo (cdr l)))
        (else (cons (car l) (sustituido-el-primero-de-dos nuevo v1 v2 (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-derecha-de-todos nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons viejo (cons nuevo (insertado-a-la-derecha-de-todos nuevo viejo (cdr l)))))
        (else (cons (car l) (insertado-a-la-derecha-de-todos nuevo viejo (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (insertado-a-la-izquierda-de-todos nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons nuevo (cons viejo (insertado-a-la-izquierda-de-todos nuevo viejo (cdr l)))))
        (else (cons (car l) (insertado-a-la-izquierda-de-todos nuevo viejo (cdr l))))))

; firma: a a a (lista-de a) -> (lista-de a)
(define (insertado-a-los-costados nuevo izq der l)
  (cond ((null? l) '())
        ((equal? (car l) izq)
         (cons nuevo (cons izq (insertado-a-los-costados nuevo izq der (cdr l)))))
        ((equal? (car l) der)
         (cons der (cons nuevo (insertado-a-los-costados nuevo izq der (cdr l)))))
        (else (cons (car l) (insertado-a-los-costados nuevo izq der (cdr l))))))
;;; pruebas
(probar "a la izquierda" (insertado-a-la-izquierda 'c 'd '(a b d e d)) '(a b c d e d))
(probar "a la izquierda, al principio" (insertado-a-la-izquierda 0 1 '(1 2)) '(0 1 2))
(probar "a la izquierda, no está" (insertado-a-la-izquierda 0 9 '(1 2)) '(1 2))
(probar "el primero de dos" (sustituido-el-primero-de-dos 'x 'b 'c '(a c b c)) '(a x b c))
(probar "el primero de dos, el otro" (sustituido-el-primero-de-dos 'x 'b 'c '(b c)) '(x c))
(probar "ninguno de los dos" (sustituido-el-primero-de-dos 'x 'b 'c '(a d)) '(a d))
(probar "a la derecha de todos" (insertado-a-la-derecha-de-todos 'y 'x '(x a x)) '(x y a x y))
(probar "a la derecha de ninguno" (insertado-a-la-derecha-de-todos 'y 'x '(a b)) '(a b))
(probar "a la izquierda de todos" (insertado-a-la-izquierda-de-todos 'y 'x '(x a x)) '(y x a y x))
(probar "a la izquierda de todos, seguidos" (insertado-a-la-izquierda-de-todos 0 1 '(1 1)) '(0 1 0 1))
(probar "a los costados" (insertado-a-los-costados '* 'a 'b '(a b c)) '(* a b * c))
(probar "a los costados, repetidos" (insertado-a-los-costados '* 'a 'b '(b a b a)) '(b * * a b * * a))
(probar "a los costados, la vacía" (insertado-a-los-costados '* 'a 'b '()) '())
;;; contexto
; Un intento de insertado-a-la-izquierda-de-todos con un error: en la
; cláusula del viejo, la llamada recursiva recibe la lista entera.
(define (intento nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (intento nuevo viejo l)))
        (else (cons (car l) (intento nuevo viejo (cdr l))))))
;;; predecir
(intento 'y 'x '(a b c))                       ; ⇒ (a b c)
; Sin ninguna x, la cláusula equivocada no se usa nunca: el intento copia la lista y termina.
(intento 'y 'x '())                            ; ⇒ ()
; La vacía no llega a la cláusula equivocada.
(intento 'y 'x '(a x))                         ; ⇒ no-termina
; Al llegar a (x), la llamada recursiva recibe otra vez (x): la lista no se acorta, y cada vuelta agrega un y pendiente.
