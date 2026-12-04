; fuentes: FRBA08-G2-4.6/4.7
;;; propuesto
; saldos: el saldo de cada mes, de la lista de ingresos y la de egresos,
; mes a mes (las dos del mismo largo).
; saldo-del-mes: el saldo del mes n, contando los meses desde 1.
; cantidad-de-dias-secos: cuántos días de una lista de milímetros no llovió.
; suma-de-lluvias-significativas: la suma de las lluvias de u milímetros
; o más.
; (saldos '(100 80 120) '(90 95 100)) ; ⇒ (10 -15 20)
; (saldo-del-mes 2 '(100 80 120) '(90 95 100)) ; ⇒ -15
; (suma-de-lluvias-significativas 10 '(0 12 3 25)) ; ⇒ 37

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (saldos ingresos egresos)
  ...)

; firma: numero (lista-de numero) (lista-de numero) -> numero
(define (saldo-del-mes n ingresos egresos)
  ...)

; firma: (lista-de numero) -> numero
(define (cantidad-de-dias-secos l)
  ...)

; firma: numero (lista-de numero) -> numero
(define (suma-de-lluvias-significativas u l)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (saldos ingresos egresos)
  (if (null? ingresos)
      '()
      (cons (- (car ingresos) (car egresos))
            (saldos (cdr ingresos) (cdr egresos)))))

; firma: numero (lista-de numero) (lista-de numero) -> numero
(define (saldo-del-mes n ingresos egresos)
  (list-ref (saldos ingresos egresos) (- n 1)))

; firma: (lista-de numero) -> numero
(define (cantidad-de-dias-secos l)
  (cond ((null? l) 0)
        ((= (car l) 0) (+ 1 (cantidad-de-dias-secos (cdr l))))
        (else (cantidad-de-dias-secos (cdr l)))))

; significativas: las lluvias de u milímetros o más (filtrar).
; firma: numero (lista-de numero) -> (lista-de numero)
(define (significativas u l)
  (cond ((null? l) '())
        ((>= (car l) u) (cons (car l) (significativas u (cdr l))))
        (else (significativas u (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: numero (lista-de numero) -> numero
(define (suma-de-lluvias-significativas u l)
  (suma (significativas u l)))
;;; alternativa sin-recorrer-todo
; saldo-del-mes baja hasta el mes n por las dos listas a la vez, sin
; calcular los saldos de los otros meses.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (saldos ingresos egresos)
  (if (null? ingresos)
      '()
      (cons (- (car ingresos) (car egresos))
            (saldos (cdr ingresos) (cdr egresos)))))

; firma: numero (lista-de numero) (lista-de numero) -> numero
(define (saldo-del-mes n ingresos egresos)
  (if (= n 1)
      (- (car ingresos) (car egresos))
      (saldo-del-mes (- n 1) (cdr ingresos) (cdr egresos))))

; firma: (lista-de numero) -> numero
(define (cantidad-de-dias-secos l)
  (cond ((null? l) 0)
        ((= (car l) 0) (+ 1 (cantidad-de-dias-secos (cdr l))))
        (else (cantidad-de-dias-secos (cdr l)))))

; firma: numero (lista-de numero) -> numero
(define (suma-de-lluvias-significativas u l)
  (cond ((null? l) 0)
        ((>= (car l) u) (+ (car l) (suma-de-lluvias-significativas u (cdr l))))
        (else (suma-de-lluvias-significativas u (cdr l)))))
;;; pruebas
(probar "saldos" (saldos '(100 80 120) '(90 95 100)) '(10 -15 20))
(probar "saldos de ningún mes" (saldos '() '()) '())
(probar "saldo de un mes" (saldo-del-mes 2 '(100 80 120) '(90 95 100)) -15)
(probar "saldo del primer mes" (saldo-del-mes 1 '(100 80 120) '(90 95 100)) 10)
(probar "días secos" (cantidad-de-dias-secos '(0 12 0 3 0)) 3)
(probar "sin días secos" (cantidad-de-dias-secos '(1 2)) 0)
(probar "significativas" (suma-de-lluvias-significativas 10 '(0 12 3 25)) 37)
(probar "justo en el umbral" (suma-de-lluvias-significativas 10 '(10 9)) 10)
(probar "ninguna significativa" (suma-de-lluvias-significativas 50 '(1 2)) 0)
