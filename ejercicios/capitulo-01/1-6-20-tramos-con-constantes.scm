; fuentes: HtDP2e-ej-58, CA-1.6
;;; propuesto
; Parte A. El impuesto por tramos de la sección: por debajo de $10000 no se paga;
; desde $10000 y por debajo de $100000, el 10 %; desde $100000, el 21 %.
; Dar un nombre a cada límite y a cada tasa, y escribir impuesto con esos
; nombres.
(define limite-exento ...)
(define limite-general ...)
(define tasa-general ...)
(define tasa-alta ...)

(define (impuesto precio)
  ...)

; Parte B. Para un asado se calculan 400 g de carne por persona si la
; pieza pesa hasta 3 kg, y 300 g por persona si pesa más, porque una
; pieza grande tiene menos hueso en proporción. porciones recibe el peso
; en kg y devuelve para cuántas personas alcanza, sin redondear. Dar un
; nombre al límite y a cada cantidad por persona, en kg.
(define limite-pieza ...)
(define kg-por-persona-pieza-chica ...)
(define kg-por-persona-pieza-grande ...)

(define (porciones peso)
  ...)
;;; solucion
(define limite-exento 10000)
(define limite-general 100000)
(define tasa-general 1/10)
(define tasa-alta 21/100)

(define (impuesto precio)
  (cond ((< precio limite-exento) 0)
        ((< precio limite-general) (* tasa-general precio))
        (else (* tasa-alta precio))))

(define limite-pieza 3)
(define kg-por-persona-pieza-chica 2/5)
(define kg-por-persona-pieza-grande 3/10)

(define (porciones peso)
  (if (<= peso limite-pieza)
      (/ peso kg-por-persona-pieza-chica)
      (/ peso kg-por-persona-pieza-grande)))
;;; pruebas
(probar "el límite exento" (= limite-exento 10000) #t)
(probar "el límite general" (= limite-general 100000) #t)
(probar "la tasa general" (= tasa-general 1/10) #t)
(probar "la tasa alta" (= tasa-alta 21/100) #t)
(probar "5000 no paga" (= (impuesto 5000) 0) #t)
(probar "10000 paga el 10 %" (= (impuesto 10000) 1000) #t)
(probar "45000 paga el 10 %" (= (impuesto 45000) 4500) #t)
(probar "100000 paga el 21 %" (= (impuesto 100000) 21000) #t)
(probar "250000 paga el 21 %" (= (impuesto 250000) 52500) #t)
(probar-aprox "B: el límite" limite-pieza 3 1e-9)
(probar-aprox "B: por persona, pieza chica" kg-por-persona-pieza-chica 0.4 1e-9)
(probar-aprox "B: por persona, pieza grande" kg-por-persona-pieza-grande 0.3 1e-9)
(probar-aprox "B: 2 kg" (porciones 2) 5 1e-9)
(probar-aprox "B: 3 kg, en el límite, es pieza chica" (porciones 3) 7.5 1e-9)
(probar-aprox "B: 3.3 kg" (porciones 3.3) 11 1e-9)
(probar-aprox "B: 6 kg" (porciones 6) 20 1e-9)
