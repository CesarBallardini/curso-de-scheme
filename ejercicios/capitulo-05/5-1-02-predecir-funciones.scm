; fuentes: UA06-C2-E1, CS3-sp94-mt2-P1, CS3-fa00-f-P1b, CS3-fa00-f-P1c, 61A-MT1-1.P1a-2, CS3-sp01-f-P1f, CHI-EJ-1.3
;;; contexto
(define (cuadrado x) (* x x))
(define (dos-veces f) (lambda (x) (f (f x))))
;;; predecir
((lambda (x) (* x 2)) 21)                      ; ⇒ 42
; Una lambda aplicada en el acto: x vale 21 en el cuerpo.
(map reverse '((1 2) (a b c) ()))              ; ⇒ ((2 1) (c b a) ())
; map aplica reverse a cada elemento, que es una lista; la vacía da la vacía.
(map car '((a b) (c d) (e f)))                 ; ⇒ (a c e)
; El primero de cada lista.
(map cuadrado 5)                               ; ⇒ error
; El segundo argumento de map tiene que ser una lista: 5 no lo es.
((lambda (f) (f (f 3))) cuadrado)              ; ⇒ 81
; f vale cuadrado: (cuadrado (cuadrado 3)) es (cuadrado 9), 81.
((if (> 2 1) + *) 3 4)                         ; ⇒ 7
; El if devuelve el procedimiento +, y el resultado se aplica a 3 y 4.
(define (a-mas-abs-b a b) ((if (> b 0) + -) a b))
(a-mas-abs-b 5 -3)                             ; ⇒ 8
; Como b es negativo, el operador es -: 5 menos -3 es 8, que es 5 más el valor absoluto de -3.
(lambda (l) (cuadrado (car l)))                ; ⇒ procedimiento
; Una lambda sin aplicar es un procedimiento; su cuerpo no se evalúa todavía.
((lambda (l) (cuadrado (car l))) '(4 5))       ; ⇒ 16
; Ahora sí se aplica: el cuadrado del primero.
(cuadrado cuadrado)                            ; ⇒ error
; cuadrado multiplica su argumento por sí mismo, y un procedimiento no se puede multiplicar.
((car (list cdr car)) '(a b c))                ; ⇒ (b c)
; La lista se armó con list: su primer elemento es el procedimiento cdr.
((car '(cdr car)) '(a b c))                    ; ⇒ error
; Con la cita, el primer elemento es el símbolo cdr, que no se puede aplicar.
((dos-veces cdr) '(a b c d))                   ; ⇒ (c d)
; dos-veces devuelve el procedimiento que aplica cdr dos veces.
(dos-veces cuadrado)                           ; ⇒ procedimiento
; El resultado de dos-veces es una función: todavía falta el número.
(map (lambda (f) (f -9)) (list abs - cuadrado)) ; ⇒ (9 9 81)
; Cada función de la lista, aplicada a -9: el valor absoluto, el opuesto y el cuadrado.
