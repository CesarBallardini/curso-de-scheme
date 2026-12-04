; fuentes: CHI-T11-2
;;; propuesto
; Un resumen es una tabla de frecuencias ordenada por palabra, como el
; índice de un libro: ((palabra . veces) ...), con un par por palabra.
; fusionados: el resumen de los dos textos juntos, ordenado por palabra;
; una palabra que está en los dos suma sus frecuencias.
; resumen-de-todos: el resumen de todos los textos de una lista de
; resúmenes.
; palabra-anterior?, de la sección, ya está escrita.
; (fusionados '((agua . 2) (pan . 3)) '((pan . 2) (te . 4)))
; ; ⇒ ((agua . 2) (pan . 5) (te . 4))

; palabra-anterior?: si la palabra del par a va antes que la del par b
; en el diccionario.
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (fusionados a b)
  ...)

; firma: (lista-de (tabla-de simbolo natural)) -> (tabla-de simbolo natural)
(define (resumen-de-todos resumenes)
  ...)
;;; solucion
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; La mezcla de la sección 3.6, con un caso más: la misma palabra en los
; dos resúmenes da un solo par, con la suma, y avanzan los dos.
; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (fusionados a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((equal? (car (car a)) (car (car b)))
         (cons (cons (car (car a)) (+ (cdr (car a)) (cdr (car b))))
               (fusionados (cdr a) (cdr b))))
        ((palabra-anterior? (car a) (car b))
         (cons (car a) (fusionados (cdr a) b)))
        (else (cons (car b) (fusionados a (cdr b))))))

; El primer resumen fusionado con el de todos los demás.
; firma: (lista-de (tabla-de simbolo natural)) -> (tabla-de simbolo natural)
(define (resumen-de-todos resumenes)
  (if (null? resumenes)
      '()
      (fusionados (car resumenes) (resumen-de-todos (cdr resumenes)))))
;;; alternativa por-insercion
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; con-cuenta-sumada: el resumen con el par agregado en su lugar; si la
; palabra ya estaba, con las dos cuentas sumadas. Es agregado-en-orden
; del ejemplo 3-8-ordenados, sobre pares.
; firma: (par-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-cuenta-sumada par resumen)
  (cond ((null? resumen) (list par))
        ((equal? (car par) (car (car resumen)))
         (cons (cons (car par) (+ (cdr par) (cdr (car resumen))))
               (cdr resumen)))
        ((palabra-anterior? par (car resumen)) (cons par resumen))
        (else (cons (car resumen) (con-cuenta-sumada par (cdr resumen))))))

; Cada par de b se agrega a a, uno por uno.
; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (fusionados a b)
  (if (null? b)
      a
      (fusionados (con-cuenta-sumada (car b) a) (cdr b))))

; firma: (lista-de (tabla-de simbolo natural)) -> (tabla-de simbolo natural)
(define (resumen-de-todos resumenes)
  (if (null? resumenes)
      '()
      (fusionados (car resumenes) (resumen-de-todos (cdr resumenes)))))
;;; pruebas
(probar "una palabra en los dos"
        (fusionados '((agua . 2) (pan . 3)) '((pan . 2) (te . 4)))
        '((agua . 2) (pan . 5) (te . 4)))
(probar "intercaladas"
        (fusionados '((agua . 2) (pan . 3) (sal . 1)) '((arroz . 1) (pan . 2) (te . 4)))
        '((agua . 2) (arroz . 1) (pan . 5) (sal . 1) (te . 4)))
(probar "sin palabras comunes"
        (fusionados '((luna . 1) (sol . 2)) '((mar . 3)))
        '((luna . 1) (mar . 3) (sol . 2)))
(probar "todas comunes"
        (fusionados '((rio . 1) (sol . 2)) '((rio . 4) (sol . 1)))
        '((rio . 5) (sol . 3)))
(probar "uno vacío" (fusionados '() '((pan . 2))) '((pan . 2)))
(probar "el otro vacío" (fusionados '((pan . 2)) '()) '((pan . 2)))
(probar "una palabra al final de uno solo"
        (fusionados '((agua . 1)) '((agua . 1) (vino . 2)))
        '((agua . 2) (vino . 2)))
(probar "tres resúmenes"
        (resumen-de-todos '(((pan . 1) (sal . 2)) ((agua . 3) (pan . 1)) ((pan . 4) (te . 1))))
        '((agua . 3) (pan . 6) (sal . 2) (te . 1)))
(probar "un resumen solo" (resumen-de-todos '(((te . 1)))) '((te . 1)))
(probar "ningún resumen" (resumen-de-todos '()) '())
