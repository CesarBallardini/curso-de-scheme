; fuentes: FRM-examen, FRBA-G4-OSL16
;;; propuesto
; hasta-el-anterior: los enteros de 1 a n - 1.
; progresion: k números que empiezan en inicial y suben de a paso.
; Un comercio cobra 1000 en enero y cada mes 50 más; gasta 900 en enero y
; cada mes 80 más.
; saldos: lo cobrado menos lo gastado, mes a mes, de dos listas del mismo
; largo.
; algun-saldo-mayor?: si algún saldo de la lista es mayor que x.
; (hasta-el-anterior 4) ; ⇒ (1 2 3)
; (progresion 1000 50 3) ; ⇒ (1000 1050 1100)
; (saldos '(10 20) '(4 25)) ; ⇒ (6 -5)

; firma: natural -> (lista-de natural)
(define (hasta-el-anterior n)
  ...)

; firma: numero numero natural -> (lista-de numero)
(define (progresion inicial paso k)
  ...)

(define cobros (progresion 1000 50 12))
(define gastos (progresion 900 80 12))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (saldos cobrado gastado)
  ...)

; firma: numero (lista-de numero) -> booleano
(define (algun-saldo-mayor? x l)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural -> (lista-de natural)
(define (hasta-el-anterior n)
  (intervalo 1 (- n 1)))

; firma: numero numero natural -> (lista-de numero)
(define (progresion inicial paso k)
  (if (= k 0)
      '()
      (cons inicial (progresion (+ inicial paso) paso (- k 1)))))

(define cobros (progresion 1000 50 12))
(define gastos (progresion 900 80 12))

; Como suma-de-tuplas de la sección 3.5, restando.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (saldos cobrado gastado)
  (if (null? cobrado)
      '()
      (cons (- (car cobrado) (car gastado))
            (saldos (cdr cobrado) (cdr gastado)))))

; firma: numero (lista-de numero) -> booleano
(define (algun-saldo-mayor? x l)
  (cond ((null? l) #f)
        ((> (car l) x) #t)
        (else (algun-saldo-mayor? x (cdr l)))))
;;; pruebas
(probar "hasta el anterior" (hasta-el-anterior 4) '(1 2 3))
(probar "hasta el anterior de 1" (hasta-el-anterior 1) '())
(probar "progresión" (progresion 1000 50 3) '(1000 1050 1100))
(probar "progresión que baja" (progresion 10 -3 4) '(10 7 4 1))
(probar "diciembre" (car (reverse cobros)) 1550)
(probar "saldos" (saldos '(10 20) '(4 25)) '(6 -5))
(probar "saldos del año" (saldos cobros gastos) '(100 70 40 10 -20 -50 -80 -110 -140 -170 -200 -230))
(probar "alguno mayor que 50" (algun-saldo-mayor? 50 (saldos cobros gastos)) #t)
(probar "ninguno mayor que 100" (algun-saldo-mayor? 100 (saldos cobros gastos)) #f)
