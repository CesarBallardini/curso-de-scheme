; fuentes: FRSF-rkt01-molde3, ML-3-ej4, ML-3.43, ML-3.48, 61A-H1.2, CS3-fa96-mt2-P1a, CHI-EJ-2.12/2.13, UCO13-P4-E15, FT96-PS3-T, ST96-PS3, 6090-HW5-1, DP-5.2-18
; El molde «transformar»: cada elemento se convierte en otro, y el
; resultado tiene un elemento por cada elemento de la lista.

; cuadrados: la lista de los cuadrados de los números de l, en el mismo
; orden.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l))
            (cuadrados (cdr l)))))

(cuadrados '(2 5 3))                           ; ⇒ (4 25 9)
(cuadrados '(-4 1/2 0.5))                      ; ⇒ (16 1/4 0.25)
(cuadrados '(7))                               ; ⇒ (49)
(cuadrados '())                                ; ⇒ ()

; Primera ley: transformar no cambia el largo.
; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

(largo (cuadrados '(7 8 9 10)))                ; ⇒ 4

; Segunda ley: transformar una concatenación es concatenar las
; transformadas.
(cuadrados (append '(1 2) '(3 4)))             ; ⇒ (1 4 9 16)
(append (cuadrados '(1 2)) (cuadrados '(3 4))) ; ⇒ (1 4 9 16)

; La misma plantilla, con otra cuenta en el lugar del cuadrado.
; mitades: la mitad de cada número.
; firma: (lista-de numero) -> (lista-de numero)
(define (mitades l)
  (if (null? l)
      '()
      (cons (/ (car l) 2)
            (mitades (cdr l)))))

(mitades '(10 7 3))                            ; ⇒ (5 7/2 3/2)
(mitades '(10.0 7))                            ; ⇒ (5.0 7/2)

; sucesores: cada número, más uno.
; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  (if (null? l)
      '()
      (cons (+ (car l) 1)
            (sucesores (cdr l)))))

(sucesores '(1 9 -1))                          ; ⇒ (2 10 0)

; numeros-y-cuadrados: cada número convertido en la lista (n n²). El
; elemento nuevo puede ser de otro tipo que el original.
; firma: (lista-de numero) -> (lista-de (lista-de numero))
(define (numeros-y-cuadrados l)
  (if (null? l)
      '()
      (cons (list (car l) (* (car l) (car l)))
            (numeros-y-cuadrados (cdr l)))))

(numeros-y-cuadrados '(1 2 3))                 ; ⇒ ((1 1) (2 4) (3 9))

; map, de la sección 1.8, hace la misma recursión: recibe la cuenta como
; procedimiento.
(map (lambda (x) (* x x)) '(2 5 3))            ; ⇒ (4 25 9)
