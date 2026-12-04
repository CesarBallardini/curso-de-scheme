; fuentes: 61A-MT2-2.P2, ML-2.7, FT96-PS3-T, ST98-PS3-T1
; Sacar un elemento de una lista anidada con car y cdr, y leer qué saca
; una cadena de selectores.
;;; contexto
(define l1 '(te (cafe mate) cocido))
(define l2 '((mate)))
(define l3 '(te (cafe (cocido (mate)))))
(define l4 '(te (cafe cocido) ((mate))))
(define l5 '(((((mate))))))
(define grilla '((1 2 3) (4 5 6) (7 8 9)))
;;; escribir
; ? El símbolo mate, sacado de l1 solo con car y cdr.
(car (cdr (car (cdr l1))))
; El cdr deja ((cafe mate) cocido); su car es (cafe mate); el cdr de esa lista es (mate), y su car, mate.
; ? El símbolo mate, sacado de l2 solo con car y cdr.
(car (car l2))
; l2 es una lista de un elemento, (mate): su car. Y el car de (mate) es mate.
; ? El símbolo mate, sacado de l3 solo con car y cdr.
(car (car (cdr (car (cdr (car (cdr l3)))))))
; Cada sublista tiene dos elementos y mate está en la segunda: cdr y car para entrar en (cafe (cocido (mate))), otra vez para (cocido (mate)), otra para (mate), y un car final.
; ? El símbolo mate, sacado de l4 solo con car y cdr.
(car (car (car (cdr (cdr l4)))))
; Dos cdr llegan al resto (((mate))); tres car atraviesan ((mate)), (mate) y mate.
; ? El símbolo mate, sacado de l5 solo con car y cdr.
(car (car (car (car (car l5)))))
; Cinco niveles de paréntesis, cada uno con un solo elemento: cinco car.
;;; predecir
; Una cadena de selectores sobre la grilla.
(car (cdr (car (cdr grilla))))                 ; ⇒ 5
; El segundo elemento de la segunda fila: el centro de la grilla.
(car (car (cdr (cdr grilla))))                 ; ⇒ 7
; El primer elemento de la tercera fila: la esquina de abajo a la izquierda.
(cdr (car grilla))                             ; ⇒ (2 3)
; La primera fila sin su primer elemento.
(car (cdr (cdr (car (cdr (cdr grilla))))))     ; ⇒ 9
; El tercer elemento de la tercera fila: la otra esquina.
(car (cdr (cdr grilla)))                       ; ⇒ (7 8 9)
; La tercera fila entera.
(list 5 (list 6 (list 7 8)))                   ; ⇒ (5 (6 (7 8)))
; Una lista de dos elementos, cuyo segundo elemento es otra lista de dos, y así: la solución la dibuja.
