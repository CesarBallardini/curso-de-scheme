; fuentes: PY-fa22-disc11.make-make-or
;;; propuesto
; A. definicion-de-expansion-de-or: la definición de expansion-de-or del
;    ejercicio 6-4-13, como lista, escrita con una cuasicita. Es esta:
;    (define (expansion-de-or e1 e2)
;      `(let ((v ,e1))
;         (if v v ,e2)))
; B. definicion-de-or-con-nombre: la misma definición, con el nombre que
;    se recibe en lugar de expansion-de-or.
;    (definicion-de-or-con-nombre 'o-calculado-una-vez)
;    ; ⇒ (define (o-calculado-una-vez e1 e2)
;    ;     (quasiquote (let ((v (unquote e1))) (if v v (unquote e2)))))

; firma: s-expresion
(define definicion-de-expansion-de-or
  ...)

; firma: simbolo -> s-expresion
(define (definicion-de-or-con-nombre nombre)
  ...)
;;; solucion
; Una cuasicita dentro de otra. Las comas del cuerpo pertenecen a la de
; adentro: la de afuera las deja como están.
; firma: s-expresion
(define definicion-de-expansion-de-or
  `(define (expansion-de-or e1 e2)
     `(let ((v ,e1))
        (if v v ,e2))))

; Una coma en el nivel de afuera pone el nombre; las de adentro no
; cambian.
; firma: simbolo -> s-expresion
(define (definicion-de-or-con-nombre nombre)
  `(define (,nombre e1 e2)
     `(let ((v ,e1))
        (if v v ,e2))))
;;; alternativa con-cita-y-list
; Como ninguna coma está en el nivel de afuera, la cita da la misma lista.
(define definicion-de-expansion-de-or
  '(define (expansion-de-or e1 e2)
     `(let ((v ,e1))
        (if v v ,e2))))

; La cabecera se arma con list, y el cuerpo, que no cambia, va citado.
(define (definicion-de-or-con-nombre nombre)
  (list 'define
        (list nombre 'e1 'e2)
        '`(let ((v ,e1))
            (if v v ,e2))))
;;; pruebas
(probar "la definición completa, con las formas largas"
        definicion-de-expansion-de-or
        '(define (expansion-de-or e1 e2)
           (quasiquote (let ((v (unquote e1))) (if v v (unquote e2))))))
(probar "la cabecera: el nombre y los dos parámetros"
        (cadr definicion-de-expansion-de-or)
        '(expansion-de-or e1 e2))
(probar "el cuerpo es una cuasicita"
        (car (caddr definicion-de-expansion-de-or))
        'quasiquote)
(probar "con otro nombre"
        (definicion-de-or-con-nombre 'o-calculado-una-vez)
        '(define (o-calculado-una-vez e1 e2)
           (quasiquote (let ((v (unquote e1))) (if v v (unquote e2))))))
(probar "con el nombre de 6-4-13, la misma definición que A"
        (definicion-de-or-con-nombre 'expansion-de-or)
        definicion-de-expansion-de-or)
(probar "el nombre cambia solo la cabecera"
        (caddr (definicion-de-or-con-nombre 'cualquiera))
        '`(let ((v ,e1)) (if v v ,e2)))
;;; contexto
(define x 5)
(define nombre 'doble)
;;; predecir
`(a ,x)                                 ; ⇒ (a 5)
; Una sola cuasicita: la coma pone el valor de x.
`(a `(b ,x))                            ; ⇒ (a (quasiquote (b (unquote x))))
; La coma pertenece a la cuasicita de adentro, que no se calcula: queda en la lista, con su forma larga, y x también.
`(a `(b ,,x))                           ; ⇒ (a (quasiquote (b (unquote 5))))
; Cada coma baja un nivel. La primera sale de la cuasicita de adentro, y la segunda, de la de afuera: esa x se calcula, y la primera coma queda en la lista.
`(define (,nombre y) `(* 2 ,y))         ; ⇒ (define (doble y) (quasiquote (* 2 (unquote y))))
; La coma de nombre está en el nivel de afuera y se calcula; la de y, en el de adentro, y queda. Es la forma de la parte B.
(cadr '`(b ,x))                         ; ⇒ (b (unquote x))
; '`(b ,x) es la lista (quasiquote (b (unquote x))), de dos elementos; su segundo elemento es (b (unquote x)).
(car (caddr `(define (f e) `(g ,e))))   ; ⇒ quasiquote
; El tercer elemento de la definición es su cuerpo, la cuasicita de adentro, y su primer elemento es el símbolo quasiquote.
