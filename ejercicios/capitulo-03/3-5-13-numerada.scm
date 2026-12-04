; fuentes: PY-sp23-proj04.P15, FRBA08-G3-1.20
;;; propuesto
; numerada: cada elemento de l como lista (indice valor), con los índices
; desde 0. Usa un auxiliar, numerada-desde, que recibe además el índice
; del primero.
; dias-con-lluvia: de una lista de milímetros de lluvia, uno por día, los
; números de los días en que llovió, contando los días desde 1.
; (numerada '(a b c)) ; ⇒ ((0 a) (1 b) (2 c))
; (dias-con-lluvia '(0 12 0 3)) ; ⇒ (2 4)

; firma: numero (lista-de a) -> (lista-de (lista numero a))
(define (numerada-desde i l)
  ...)

; firma: (lista-de a) -> (lista-de (lista numero a))
(define (numerada l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (dias-con-lluvia l)
  ...)
;;; solucion
; firma: numero (lista-de a) -> (lista-de (lista numero a))
(define (numerada-desde i l)
  (if (null? l)
      '()
      (cons (list i (car l))
            (numerada-desde (+ i 1) (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista numero a))
(define (numerada l)
  (numerada-desde 0 l))

; con-lluvia: de una lista numerada, los índices de los pares cuyo valor
; es mayor que 0.
; firma: (lista-de (lista numero numero)) -> (lista-de numero)
(define (con-lluvia numerados)
  (cond ((null? numerados) '())
        ((> (car (cdr (car numerados))) 0)
         (cons (car (car numerados)) (con-lluvia (cdr numerados))))
        (else (con-lluvia (cdr numerados)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (dias-con-lluvia l)
  (con-lluvia (numerada-desde 1 l)))
;;; alternativa en-una-pasada
; firma: numero (lista-de a) -> (lista-de (lista numero a))
(define (numerada-desde i l)
  (if (null? l)
      '()
      (cons (list i (car l))
            (numerada-desde (+ i 1) (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista numero a))
(define (numerada l)
  (numerada-desde 0 l))

; dias-con-lluvia-desde: el día del primero viaja como argumento.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (dias-con-lluvia-desde dia l)
  (cond ((null? l) '())
        ((> (car l) 0) (cons dia (dias-con-lluvia-desde (+ dia 1) (cdr l))))
        (else (dias-con-lluvia-desde (+ dia 1) (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (dias-con-lluvia l)
  (dias-con-lluvia-desde 1 l))
;;; pruebas
(probar "numerada" (numerada '(a b c)) '((0 a) (1 b) (2 c)))
(probar "numerada de la vacía" (numerada '()) '())
(probar "numerada desde 5" (numerada-desde 5 '(x)) '((5 x)))
(probar "lluvia" (dias-con-lluvia '(0 12 0 3)) '(2 4))
(probar "lluvia todos los días" (dias-con-lluvia '(1 1 1)) '(1 2 3))
(probar "sin lluvia" (dias-con-lluvia '(0 0)) '())
