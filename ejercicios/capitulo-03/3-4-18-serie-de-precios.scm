; fuentes: FT98-PS2-C1, FT98-PS2-C2, FT98-PS2-C3, FT98-PS2-C5
;;; propuesto
; El precio de cierre de una acción, un número por día, del primero al
; último. Las listas no son vacías.
; tendencia: el último precio menos el primero.
; promedio: el promedio de los precios.
; maximo: el mayor precio.
; mayor-rango: dadas la lista de los mínimos y la de los máximos de cada
; día, del mismo largo, la mayor diferencia entre el máximo y el mínimo de
; un mismo día.
; ultimo, de la sección 3.2, ya está escrita.
; (tendencia '(102 98 105 110 107)) ; ⇒ 5
; (mayor-rango '(98 95 101) '(104 99 112)) ; ⇒ 11

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de numero) -> numero
(define (tendencia precios)
  ...)

; firma: (lista-no-vacia-de numero) -> numero
(define (promedio precios)
  ...)

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo precios)
  ...)

; firma: (lista-no-vacia-de numero) (lista-no-vacia-de numero) -> numero
(define (mayor-rango minimos maximos)
  ...)
;;; solucion
; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de numero) -> numero
(define (tendencia precios)
  (- (ultimo precios) (car precios)))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (promedio precios)
  (/ (suma precios) (length precios)))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo precios)
  (if (null? (cdr precios))
      (car precios)
      (let ((maximo-del-resto (maximo (cdr precios))))
        (if (> (car precios) maximo-del-resto)
            (car precios)
            maximo-del-resto))))

; firma: (lista-no-vacia-de numero) (lista-no-vacia-de numero) -> numero
(define (mayor-rango minimos maximos)
  (let ((rango-del-dia (- (car maximos) (car minimos))))
    (if (null? (cdr minimos))
        rango-del-dia
        (max rango-del-dia (mayor-rango (cdr minimos) (cdr maximos))))))
;;; pruebas
(probar "tendencia en alza" (tendencia '(102 98 105 110 107)) 5)
(probar "tendencia en baja" (tendencia '(50 61 44)) -6)
(probar "tendencia de un día" (tendencia '(80)) 0)
(probar "promedio" (promedio '(102 98 105 110 107)) 522/5)
(probar "promedio de un día" (promedio '(80)) 80)
(probar "máximo" (maximo '(102 98 105 110 107)) 110)
(probar "máximo el primer día" (maximo '(120 98 105)) 120)
(probar "mayor rango" (mayor-rango '(98 95 101) '(104 99 112)) 11)
(probar "mayor rango el primer día" (mayor-rango '(90 95) '(110 99)) 20)
(probar "mayor rango de un día" (mayor-rango '(98) '(104)) 6)
