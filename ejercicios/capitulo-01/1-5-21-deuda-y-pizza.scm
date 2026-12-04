; fuentes: COMP210-S03-HW1-3
;;; propuesto
; Una pizza grande tiene 8 porciones.
; 1. deuda recibe las porciones que comió una persona y el precio de la
;    pizza entera, y devuelve lo que tiene que pagar.
(define (deuda porciones precio)
  ...)
; 2. area-pizza recibe el diámetro de una pizza redonda, en cm, y
;    devuelve su área, en cm². Usar pi.
(define pi 3.141592653589793)
(define (area-pizza diametro)
  ...)
; 3. precio-por-cm2 recibe el precio y el diámetro, y devuelve cuánto
;    cuesta cada cm² de pizza.
(define (precio-por-cm2 precio diametro)
  ...)
;;; solucion
(define (deuda porciones precio)
  (* porciones (/ precio 8)))
(define pi 3.141592653589793)
(define (area-pizza diametro)
  (* pi (/ diametro 2) (/ diametro 2)))
(define (precio-por-cm2 precio diametro)
  (/ precio (area-pizza diametro)))
;;; pruebas
(probar-aprox "deuda: 3 porciones de una pizza de $16000" (deuda 3 16000) 6000 1e-9)
(probar-aprox "deuda: la pizza entera" (deuda 8 14500) 14500 1e-9)
(probar-aprox "deuda: ninguna porción" (deuda 0 16000) 0 1e-9)
(probar-aprox "area-pizza: 2 cm de diámetro" (area-pizza 2) 3.141592653589793 1e-9)
(probar-aprox "area-pizza: 40 cm de diámetro" (area-pizza 40) 1256.6370614359173 1e-6)
(probar-aprox "precio-por-cm2: $16000, 40 cm" (precio-por-cm2 16000 40) 12.732395447351628 1e-9)
(probar-aprox "precio-por-cm2: $12000, 30 cm" (precio-por-cm2 12000 30) 16.9765272631355 1e-9)
