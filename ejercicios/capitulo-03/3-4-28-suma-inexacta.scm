; fuentes: HtDP2e-ej-419
; suma, de la sección, suma desde la derecha: el último elemento se suma
; primero, con el 0 del caso base. Con la lista dada vuelta, se suma desde
; la izquierda. Con números exactos el orden no cambia nada; con inexactos,
; cada suma redondea, y el orden puede cambiar el resultado.
;;; contexto
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))
;;; predecir
(+ 0.1 0.2)                                    ; ⇒ 0.30000000000000004
; El ejemplo del ejercicio 1-2-06: ni 0.1 ni 0.2 se pueden escribir exactos en binario, y la suma redondea.
(suma '(0.1 0.2 0.3))                          ; ⇒ 0.6
; Desde la derecha: primero 0.3 + 0, después 0.2 + 0.3, que da 0.5 justo, y al final 0.1 + 0.5.
(suma (reverse '(0.1 0.2 0.3)))                ; ⇒ 0.6000000000000001
; Desde la izquierda: primero 0.1 + 0.2, que ya arrastra un error, y después más 0.3.
(= (suma '(0.1 0.2 0.3)) (suma (reverse '(0.1 0.2 0.3)))) ; ⇒ #f
; Los mismos tres números, en otro orden, y la suma no es igual. Por eso dos inexactos no se comparan con =.
(suma (list 1e16 -1e16 1.0))                   ; ⇒ 0.0
; Desde la derecha: -1e16 + 1.0 no se puede escribir con la precisión de un inexacto, y redondea a -1e16. El 1.0 se pierde.
(suma (reverse (list 1e16 -1e16 1.0)))         ; ⇒ 1.0
; Desde la izquierda: 1e16 + -1e16 da 0.0 justo, y después se suma el 1.0 sin perder nada.
(suma (list 10000000000000000 -10000000000000000 1)) ; ⇒ 1
; Con exactos, la suma no redondea nunca: cualquier orden da 1.
(suma '(1/10 2/10 3/10))                       ; ⇒ 3/5
; Las fracciones exactas tampoco redondean: 1/10 + 2/10 + 3/10 es 3/5.
(exact->inexact (suma '(1/10 2/10 3/10)))      ; ⇒ 0.6
; Sumar exacto y convertir al final da el inexacto más cercano al valor verdadero.
;;; clasificar
; opciones: siempre, a veces, nunca
"¿La suma de una lista de exactos depende del orden de los elementos?" ; ⇒ nunca
; La suma de exactos es asociativa y conmutativa: el resultado es el mismo en cualquier orden.
"¿La suma de una lista de inexactos depende del orden de los elementos?" ; ⇒ a veces
; Depende de los números: con (0.5 0.25 1.0) cada suma es exacta en binario y el orden no importa; con (0.1 0.2 0.3), sí.
