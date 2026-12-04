; fuentes: UA-P03-E4, CS2500-S23-HW9-1, HtDP2e-ej-195
;;; propuesto
; cantidad-con-componentes-iguales: en una lista de pares con punto, cuántos
; tienen el car igual al cdr.
; aparece-par-de-veces?: si la cadena s aparece en l una cantidad par de
; veces (cero es par).
; cantidad-con-inicial: cuántas palabras de l empiezan con el carácter c.
; apariciones, de la sección, ya está escrita.
; (cantidad-con-componentes-iguales '((1 . 1) (2 . 3) (4 . 4))) ; ⇒ 2
; (aparece-par-de-veces? "sol" '("sol" "mar" "sol")) ; ⇒ #t
; (cantidad-con-inicial #\c diccionario) ; ⇒ 3

(define diccionario
  '("abeja" "agua" "barco" "casa" "cielo" "copa" "dedo" "lago"))

; firma: a (lista-de a) -> numero
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de (par-de a a)) -> numero
(define (cantidad-con-componentes-iguales l)
  ...)

; firma: cadena (lista-de cadena) -> booleano
(define (aparece-par-de-veces? s l)
  ...)

; firma: caracter (lista-de cadena) -> numero
(define (cantidad-con-inicial c l)
  ...)
;;; solucion
(define diccionario
  '("abeja" "agua" "barco" "casa" "cielo" "copa" "dedo" "lago"))

; firma: a (lista-de a) -> numero
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de (par-de a a)) -> numero
(define (cantidad-con-componentes-iguales l)
  (cond ((null? l) 0)
        ((equal? (car (car l)) (cdr (car l)))
         (+ 1 (cantidad-con-componentes-iguales (cdr l))))
        (else (cantidad-con-componentes-iguales (cdr l)))))

; firma: cadena (lista-de cadena) -> booleano
(define (aparece-par-de-veces? s l)
  (even? (apariciones s l)))

; empieza-con?: si la palabra p, no vacía, empieza con el carácter c.
; firma: caracter cadena -> booleano
(define (empieza-con? c p)
  (char=? (string-ref p 0) c))

; firma: caracter (lista-de cadena) -> numero
(define (cantidad-con-inicial c l)
  (cond ((null? l) 0)
        ((empieza-con? c (car l)) (+ 1 (cantidad-con-inicial c (cdr l))))
        (else (cantidad-con-inicial c (cdr l)))))
;;; pruebas
(probar "componentes iguales: dos"
        (cantidad-con-componentes-iguales '((1 . 1) (2 . 3) (4 . 4)))
        2)
(probar "componentes iguales: con símbolos"
        (cantidad-con-componentes-iguales '((a . b) (c . c)))
        1)
(probar "componentes iguales: la vacía" (cantidad-con-componentes-iguales '()) 0)
(probar "par de veces: dos" (aparece-par-de-veces? "sol" '("sol" "mar" "sol")) #t)
(probar "par de veces: tres"
        (aparece-par-de-veces? "sol" '("sol" "sol" "luna" "sol"))
        #f)
(probar "par de veces: ninguna" (aparece-par-de-veces? "sol" '("mar")) #t)
(probar "inicial c" (cantidad-con-inicial #\c diccionario) 3)
(probar "inicial a" (cantidad-con-inicial #\a diccionario) 2)
(probar "inicial z" (cantidad-con-inicial #\z diccionario) 0)
(probar "inicial en la vacía" (cantidad-con-inicial #\a '()) 0)
