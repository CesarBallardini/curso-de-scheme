; fuentes: CS3-fa05-mt1-P5b
;;; propuesto
; Hay monedas de 10, 50, 100, 500 y 1000 pesos. moneda-que-alcanza recibe
; un monto positivo y devuelve el valor de la moneda más chica que alcanza
; para pagarlo sola, o el símbolo ninguna si ninguna alcanza.
(define (moneda-que-alcanza monto)
  ...)
;;; solucion
(define (moneda-que-alcanza monto)
  (cond ((<= monto 10) 10)
        ((<= monto 50) 50)
        ((<= monto 100) 100)
        ((<= monto 500) 500)
        ((<= monto 1000) 1000)
        (else 'ninguna)))
;;; pruebas
(probar "7 pesos" (moneda-que-alcanza 7) 10)
(probar "10 pesos" (moneda-que-alcanza 10) 10)
(probar "11 pesos" (moneda-que-alcanza 11) 50)
(probar "99.5 pesos" (moneda-que-alcanza 99.5) 100)
(probar "300 pesos" (moneda-que-alcanza 300) 500)
(probar "1000 pesos" (moneda-que-alcanza 1000) 1000)
(probar "1001 pesos" (moneda-que-alcanza 1001) 'ninguna)
