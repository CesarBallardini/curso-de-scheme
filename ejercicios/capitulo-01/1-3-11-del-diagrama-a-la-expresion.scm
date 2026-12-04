; fuentes: TSPL-2.2.5, UA-P03-E3, PY-fa22-lab10.make-structure
;;; propuesto
; estructura: la estructura del diagrama, armada con cons y list. Solo se
; citan los símbolos: 'a, 'b, ... Ninguna lista va citada.
(define estructura ...)
; llamadas: cuántas llamadas a cons y a list tiene la expresión más corta.
(define llamadas ...)
; atomo-b y atomo-d: una expresión con car, cdr y sus abreviaturas,
; aplicadas a estructura, que llega a b y otra que llega a d.
(define atomo-b ...)
(define atomo-d ...)
;;; solucion
(define estructura (cons (cons 'a 'b) (cons (list 'c 'd) 'e)))
(define llamadas 4)
(define atomo-b (cdar estructura))
(define atomo-d (cadadr estructura))
;;; alternativa sin-abreviaturas
(define estructura (cons (cons 'a 'b) (cons (list 'c 'd) 'e)))
(define llamadas 4)
(define atomo-b (cdr (car estructura)))
(define atomo-d (car (cdr (car (cdr estructura)))))
;;; pruebas
(probar "estructura es la del diagrama" (equal? estructura (cons (cons 'a 'b) (cons (cons 'c (cons 'd '())) 'e))) #t)
(probar "estructura no es una lista propia" (list? estructura) #f)
(probar "llamadas es la cantidad mínima de cons y list" (equal? llamadas 4) #t)
(probar "atomo-b es el símbolo b" (eq? atomo-b 'b) #t)
(probar "atomo-d es el símbolo d" (eq? atomo-d 'd) #t)
