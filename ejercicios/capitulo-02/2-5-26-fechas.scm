; fuentes: C211-24-ps4, DP-3.1-3
;;; propuesto
; Una fecha es una lista (dia mes anio). bisiesto? es la del ejercicio
; 2-5-05.
; 1. nombre-del-mes: de 1 a 12, el nombre, por enumeración.
; 2. mes-siguiente: el número del mes que sigue (después de 12 viene 1).
; 3. dias-del-mes: los días del mes m del año dado.
; 4. estacion: verano, otonio, invierno o primavera, en el hemisferio sur:
;    el verano va del 21 de diciembre al 20 de marzo, el otoño del 21 de
;    marzo al 20 de junio, el invierno del 21 de junio al 20 de septiembre
;    y la primavera del 21 de septiembre al 20 de diciembre.
; 5. formato-corto, "3/12/2026", y formato-largo, "3 de diciembre de 2026".
; 6. dia-del-anio: el número de día dentro del año (el 1 de enero es 1),
;    con dias-de-los-primeros, los días de los primeros k meses, que llena
;    la plantilla de un natural sobre k.
; 7. dias-entre: los días que van de una fecha a otra del mismo año.
; 8. fecha-del-dia: la conversión inversa, del número de día y el año a la
;    fecha, con una auxiliar que recorre los meses desde enero.
; (dia-del-anio '(3 12 2026)) ; ⇒ 337
(define (multiplo? a b)
  (= (remainder a b) 0))
(define (bisiesto? anio)
  (and (multiplo? anio 4)
       (or (not (multiplo? anio 100))
           (multiplo? anio 400))))

; firma: numero -> cadena
(define (nombre-del-mes m)
  ...)

; firma: numero -> numero
(define (mes-siguiente m)
  ...)

; firma: numero numero -> numero
(define (dias-del-mes m anio)
  ...)

; firma: (lista-de numero) -> simbolo
(define (estacion fecha)
  ...)

; firma: (lista-de numero) -> cadena
(define (formato-corto fecha)
  ...)

; firma: (lista-de numero) -> cadena
(define (formato-largo fecha)
  ...)

; firma: numero numero -> numero
(define (dias-de-los-primeros k anio)
  ...)

; firma: (lista-de numero) -> numero
(define (dia-del-anio fecha)
  ...)

; firma: (lista-de numero) (lista-de numero) -> numero
(define (dias-entre desde hasta)
  ...)

; firma: numero numero -> (lista-de numero)
(define (fecha-del-dia n anio)
  ...)
;;; solucion
(define (multiplo? a b)
  (= (remainder a b) 0))
(define (bisiesto? anio)
  (and (multiplo? anio 4)
       (or (not (multiplo? anio 100))
           (multiplo? anio 400))))

; firma: numero -> cadena
(define (nombre-del-mes m)
  (case m
    ((1) "enero") ((2) "febrero") ((3) "marzo") ((4) "abril")
    ((5) "mayo") ((6) "junio") ((7) "julio") ((8) "agosto")
    ((9) "septiembre") ((10) "octubre") ((11) "noviembre")
    ((12) "diciembre")))

; firma: numero -> numero
(define (mes-siguiente m)
  (if (= m 12) 1 (+ m 1)))

; firma: numero numero -> numero
(define (dias-del-mes m anio)
  (case m
    ((4 6 9 11) 30)
    ((2) (if (bisiesto? anio) 29 28))
    (else 31)))

; firma: (lista-de numero) -> simbolo
(define (estacion fecha)
  (let ((mes-y-dia (+ (* 100 (cadr fecha)) (car fecha))))
    (cond ((<= mes-y-dia 320) 'verano)
          ((<= mes-y-dia 620) 'otonio)
          ((<= mes-y-dia 920) 'invierno)
          ((<= mes-y-dia 1220) 'primavera)
          (else 'verano))))

; firma: (lista-de numero) -> cadena
(define (formato-corto fecha)
  (string-append (number->string (car fecha)) "/"
                 (number->string (cadr fecha)) "/"
                 (number->string (caddr fecha))))

; firma: (lista-de numero) -> cadena
(define (formato-largo fecha)
  (string-append (number->string (car fecha)) " de "
                 (nombre-del-mes (cadr fecha)) " de "
                 (number->string (caddr fecha))))

; firma: numero numero -> numero
(define (dias-de-los-primeros k anio)
  (cond ((zero? k) 0)
        (else (+ (dias-del-mes k anio)
                 (dias-de-los-primeros (- k 1) anio)))))

; firma: (lista-de numero) -> numero
(define (dia-del-anio fecha)
  (+ (car fecha)
     (dias-de-los-primeros (- (cadr fecha) 1) (caddr fecha))))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (dias-entre desde hasta)
  (- (dia-del-anio hasta) (dia-del-anio desde)))

; firma: numero numero numero -> (lista-de numero)
(define (fecha-desde-el-mes n m anio)
  (if (<= n (dias-del-mes m anio))
      (list n m anio)
      (fecha-desde-el-mes (- n (dias-del-mes m anio)) (+ m 1) anio)))

; firma: numero numero -> (lista-de numero)
(define (fecha-del-dia n anio)
  (fecha-desde-el-mes n 1 anio))
;;; pruebas
(probar "(nombre-del-mes 12)" (nombre-del-mes 12) "diciembre")
(probar "(mes-siguiente 12)" (mes-siguiente 12) 1)
(probar "(mes-siguiente 7)" (mes-siguiente 7) 8)
(probar "febrero, bisiesto y no" (list (dias-del-mes 2 2024) (dias-del-mes 2 2026)) '(29 28))
(probar "abril y julio" (list (dias-del-mes 4 2026) (dias-del-mes 7 2026)) '(30 31))
(probar "(estacion '(3 12 2026))" (estacion '(3 12 2026)) 'primavera)
(probar "los bordes del verano" (map estacion '((21 12 2026) (20 3 2026) (21 3 2026))) '(verano verano otonio))
(probar "invierno" (estacion '(9 7 2026)) 'invierno)
(probar "(formato-corto '(3 12 2026))" (formato-corto '(3 12 2026)) "3/12/2026")
(probar "(formato-largo '(25 5 1810))" (formato-largo '(25 5 1810)) "25 de mayo de 1810")
(probar "(dias-de-los-primeros 2 2024)" (dias-de-los-primeros 2 2024) 60)
(probar "(dia-del-anio '(1 1 2026))" (dia-del-anio '(1 1 2026)) 1)
(probar "(dia-del-anio '(3 12 2026))" (dia-del-anio '(3 12 2026)) 337)
(probar "el último día de un año bisiesto" (dia-del-anio '(31 12 2024)) 366)
(probar "(dias-entre '(9 7 2026) '(3 12 2026))" (dias-entre '(9 7 2026) '(3 12 2026)) 147)
(probar "(fecha-del-dia 337 2026)" (fecha-del-dia 337 2026) '(3 12 2026))
(probar "(fecha-del-dia 60 2024), bisiesto" (fecha-del-dia 60 2024) '(29 2 2024))
(probar "(fecha-del-dia 60 2026)" (fecha-del-dia 60 2026) '(1 3 2026))
(probar "ida y vuelta" (fecha-del-dia (dia-del-anio '(9 7 2026)) 2026) '(9 7 2026))
