; fuentes: FRBA-G4-OSL17
;;; propuesto
; Lo que crece una persona en un año, en cm, según su edad en años:
;   menos de 3: 18;  de 3 a 9: 6;  de 10 a 15: 8;  de 16 a 18: 2;
;   19 o más: 0.
; crecimiento-anual: lo que crece en el año en que tiene esa edad.
; crecimiento-entre: lo que crece desde una edad hasta otra (los años desde,
;   desde + 1, ..., hasta - 1); 0 si desde no es menor que hasta.
; altura-en-un-anio: la altura dentro de un año.
; alturas: las alturas que tendrá en cada una de las edades de una lista,
;   con map.
; (alturas 120 8 '(9 10 12)) ; ⇒ (126 132 148)

; firma: numero -> numero
(define (crecimiento-anual edad)
  ...)

; firma: numero numero -> numero
(define (crecimiento-entre desde hasta)
  ...)

; firma: numero numero -> numero
(define (altura-en-un-anio altura edad)
  ...)

; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (alturas altura edad edades)
  ...)
;;; solucion
; firma: numero -> numero
(define (crecimiento-anual edad)
  (cond ((< edad 3) 18)
        ((< edad 10) 6)
        ((< edad 16) 8)
        ((< edad 19) 2)
        (else 0)))

; firma: numero numero -> numero
(define (crecimiento-entre desde hasta)
  (cond ((>= desde hasta) 0)
        (else (+ (crecimiento-anual desde)
                 (crecimiento-entre (+ desde 1) hasta)))))

; firma: numero numero -> numero
(define (altura-en-un-anio altura edad)
  (+ altura (crecimiento-anual edad)))

; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (alturas altura edad edades)
  (map (lambda (otra-edad) (+ altura (crecimiento-entre edad otra-edad)))
       edades))
;;; pruebas
(probar "(crecimiento-anual 1)" (crecimiento-anual 1) 18)
(probar "(crecimiento-anual 5)" (crecimiento-anual 5) 6)
(probar "(crecimiento-anual 12)" (crecimiento-anual 12) 8)
(probar "(crecimiento-anual 17)" (crecimiento-anual 17) 2)
(probar "(crecimiento-anual 30)" (crecimiento-anual 30) 0)
(probar "los bordes de los tramos"
        (map crecimiento-anual '(3 10 16 19)) '(6 8 2 0))
(probar "(crecimiento-entre 8 12)" (crecimiento-entre 8 12) 28)
(probar "(crecimiento-entre 5 5)" (crecimiento-entre 5 5) 0)
(probar "(crecimiento-entre 0 20), toda la vida" (crecimiento-entre 0 20) 150)
(probar "(altura-en-un-anio 130 12)" (altura-en-un-anio 130 12) 138)
(probar "(alturas 120 8 '(9 10 12))" (alturas 120 8 '(9 10 12)) '(126 132 148))
