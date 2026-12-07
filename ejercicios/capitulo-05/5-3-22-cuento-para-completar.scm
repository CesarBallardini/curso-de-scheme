; fuentes: 61A-MT1-3.P5
;;; propuesto
; Una plantilla es una lista de símbolos en la que algunos son marcas:
; _sustantivo y _adjetivo.
; A. completador: recibe una plantilla y devuelve la función que recibe
;    dos listas, la de los sustantivos y la de los adjetivos, y da el
;    cuento: la plantilla con cada _sustantivo cambiado por el siguiente
;    sustantivo, y cada _adjetivo por el siguiente adjetivo, en orden.
;    Cada lista trae exactamente tantas palabras como marcas de su clase
;    tiene la plantilla.
; B. cuentos-completados: con completador y map, la lista de los cuentos
;    de una plantilla, uno por cada par de listas de sustantivos y de
;    adjetivos (la primera de cada una con la primera de la otra, y así).
; ((completador '(el _sustantivo _adjetivo come _sustantivo)) '(perro pan) '(flaco))
; ; ⇒ (el perro flaco come pan)

(define cuento
  '(era una noche _adjetivo y _adjetivo y el _sustantivo esperaba en el _sustantivo))

; firma: (lista-de simbolo) -> ((lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo))
(define (completador plantilla)
  ...)

; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (cuentos-completados plantilla juegos-de-sustantivos juegos-de-adjetivos)
  ...)
;;; solucion
(define cuento
  '(era una noche _adjetivo y _adjetivo y el _sustantivo esperaba en el _sustantivo))

; La función devuelta mira el primer símbolo de la plantilla y completa
; el resto con el completador del resto, al que le pasa las palabras que
; quedan: si usó un sustantivo, sin ese sustantivo.
; firma: (lista-de simbolo) -> ((lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo))
(define (completador plantilla)
  (lambda (sustantivos adjetivos)
    (cond ((null? plantilla) '())
          ((eq? (car plantilla) '_sustantivo)
           (cons (car sustantivos)
                 ((completador (cdr plantilla)) (cdr sustantivos) adjetivos)))
          ((eq? (car plantilla) '_adjetivo)
           (cons (car adjetivos)
                 ((completador (cdr plantilla)) sustantivos (cdr adjetivos))))
          (else
           (cons (car plantilla)
                 ((completador (cdr plantilla)) sustantivos adjetivos))))))

; map con dos listas: el completador recibe dos argumentos, uno de cada
; lista.
; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (cuentos-completados plantilla juegos-de-sustantivos juegos-de-adjetivos)
  (map (completador plantilla) juegos-de-sustantivos juegos-de-adjetivos))
;;; alternativa de-primer-orden
(define cuento
  '(era una noche _adjetivo y _adjetivo y el _sustantivo esperaba en el _sustantivo))

; Primero, con los tres datos juntos; después, completador solo separa
; la plantilla de las palabras.
; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (completado plantilla sustantivos adjetivos)
  (cond ((null? plantilla) '())
        ((eq? (car plantilla) '_sustantivo)
         (cons (car sustantivos)
               (completado (cdr plantilla) (cdr sustantivos) adjetivos)))
        ((eq? (car plantilla) '_adjetivo)
         (cons (car adjetivos)
               (completado (cdr plantilla) sustantivos (cdr adjetivos))))
        (else
         (cons (car plantilla)
               (completado (cdr plantilla) sustantivos adjetivos)))))

; firma: (lista-de simbolo) -> ((lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo))
(define (completador plantilla)
  (lambda (sustantivos adjetivos)
    (completado plantilla sustantivos adjetivos)))

; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (cuentos-completados plantilla juegos-de-sustantivos juegos-de-adjetivos)
  (map (completador plantilla) juegos-de-sustantivos juegos-de-adjetivos))
;;; alternativa con-define-interno
(define cuento
  '(era una noche _adjetivo y _adjetivo y el _sustantivo esperaba en el _sustantivo))

; La recursión va dentro de la fábrica: completado recorre la plantilla
; que recibió completador, con su propio resto.
; firma: (lista-de simbolo) -> ((lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo))
(define (completador plantilla)
  (define (completado resto sustantivos adjetivos)
    (cond ((null? resto) '())
          ((eq? (car resto) '_sustantivo)
           (cons (car sustantivos)
                 (completado (cdr resto) (cdr sustantivos) adjetivos)))
          ((eq? (car resto) '_adjetivo)
           (cons (car adjetivos)
                 (completado (cdr resto) sustantivos (cdr adjetivos))))
          (else
           (cons (car resto)
                 (completado (cdr resto) sustantivos adjetivos)))))
  (lambda (sustantivos adjetivos)
    (completado plantilla sustantivos adjetivos)))

; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (cuentos-completados plantilla juegos-de-sustantivos juegos-de-adjetivos)
  (map (completador plantilla) juegos-de-sustantivos juegos-de-adjetivos))
;;; pruebas
(define almuerzo '(el _sustantivo _adjetivo come _sustantivo))

(probar "A: el cuento" ((completador cuento) '(gato puerto) '(larga tranquila))
        '(era una noche larga y tranquila y el gato esperaba en el puerto))
(probar "A: el mismo cuento, otras palabras" ((completador cuento) '(tren muelle) '(fresca corta))
        '(era una noche fresca y corta y el tren esperaba en el muelle))
(probar "A: otra plantilla" ((completador almuerzo) '(perro pan) '(flaco))
        '(el perro flaco come pan))
(probar "A: solo adjetivos" ((completador '(_adjetivo _adjetivo _adjetivo)) '() '(uno dos tres))
        '(uno dos tres))
(probar "A: solo sustantivos" ((completador '(_sustantivo y _sustantivo)) '(pan vino) '())
        '(pan y vino))
(probar "A: sin marcas" ((completador '(nada que completar)) '() '())
        '(nada que completar))
(probar "A: la plantilla vacía" ((completador '()) '() '()) '())
(probar "A: dos completadores a la vez"
        (let ((noche (completador cuento)) (mesa (completador almuerzo)))
          (list (mesa '(loro trigo) '(verde)) (noche '(barco lago) '(clara tibia))))
        '((el loro verde come trigo)
          (era una noche clara y tibia y el barco esperaba en el lago)))
(probar "B: dos cuentos" (cuentos-completados almuerzo '((perro pan) (gato queso)) '((flaco) (gordo)))
        '((el perro flaco come pan) (el gato gordo come queso)))
(probar "B: ninguno" (cuentos-completados almuerzo '() '()) '())
(probar "B: tres cuentos"
        (cuentos-completados '(una _sustantivo _adjetivo) '((casa) (nube) (puerta)) '((roja) (gris) (abierta)))
        '((una casa roja) (una nube gris) (una puerta abierta)))
