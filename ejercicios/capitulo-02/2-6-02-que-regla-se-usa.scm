; fuentes: CS2500-S23-HW3-2, PLLC-ej-solidez
; Tres programas cortos, y la traza de una expresión de cada uno. Cada
; fila es un paso: la expresión de la izquierda se reescribe como la de la
; derecha. Elegir la regla de la sección que se usa en ese paso.
; Primer programa:
;   (define iva 21/100)
;   (define (con-iva precio) (+ precio (* precio iva)))
; Segundo programa:
;   (define (tarifa edad)
;     (cond ((< edad 12) 500) ((< edad 65) 900) (else 450)))
; Tercer programa:
;   (define doble (lambda (x) (* 2 x)))
;;; clasificar
; Primer programa: la traza de (con-iva 200).
; opciones: 2: un nombre por su valor, 3: aplicar una primitiva, 4: aplicar una lambda, 5: una forma especial
"(con-iva 200) → (+ 200 (* 200 iva))"          ; ⇒ 4: aplicar una lambda
; El cuerpo de con-iva, con 200, el argumento efectivo, en el lugar de precio, el nominal. El nombre con-iva se reemplaza por su lambda en el mismo paso, como en las trazas de la sección.
"(+ 200 (* 200 iva)) → (+ 200 (* 200 21/100))"  ; ⇒ 2: un nombre por su valor
; iva es un nombre definido con define: se reemplaza por su valor. No es un argumento: la regla 4 no lo tocó.
"(+ 200 (* 200 21/100)) → (+ 200 42)"           ; ⇒ 3: aplicar una primitiva
; * es una primitiva y sus dos operandos ya son valores: se reemplaza la combinación por el producto, 4200/100, que es 42.
"(+ 200 42) → 242"                              ; ⇒ 3: aplicar una primitiva
; La última suma, también de una primitiva.
;;; clasificar
; Segundo programa: la traza de (tarifa 70).
; opciones: 2: un nombre por su valor, 3: aplicar una primitiva, 4: aplicar una lambda, 5: una forma especial
"(tarifa 70) → (cond ((< 70 12) 500) ((< 70 65) 900) (else 450))" ; ⇒ 4: aplicar una lambda
; 70 reemplaza a edad en las dos condiciones. Las expresiones de las cláusulas no tienen edad, así que no cambian.
"(cond ((< 70 12) 500) …) → (cond (#f 500) …)"  ; ⇒ 3: aplicar una primitiva
; Dentro del cond se calcula solo la primera condición: (< 70 12) es una combinación de una primitiva con valores.
"(cond (#f 500) ((< 70 65) 900) (else 450)) → (cond ((< 70 65) 900) (else 450))" ; ⇒ 5: una forma especial
; La regla del cond: una cláusula cuya condición vale #f se tacha. El 500 no se evalúa.
"(cond ((< 70 65) 900) (else 450)) → (cond (#f 900) (else 450))" ; ⇒ 3: aplicar una primitiva
; La condición de la nueva primera cláusula.
"(cond (#f 900) (else 450)) → (cond (else 450))" ; ⇒ 5: una forma especial
; Otra cláusula falsa, tachada.
"(cond (else 450)) → 450"                        ; ⇒ 5: una forma especial
; La cláusula else siempre se cumple: el cond se reemplaza por su expresión.
;;; clasificar
; Tercer programa: la traza de (doble (doble 3)), con el paso del nombre
; separado del de la aplicación.
; opciones: 2: un nombre por su valor, 3: aplicar una primitiva, 4: aplicar una lambda, 5: una forma especial
"(doble (doble 3)) → (doble ((lambda (x) (* 2 x)) 3))" ; ⇒ 2: un nombre por su valor
; En orden aplicativo, primero el operando, (doble 3), y en él primero el operador: el nombre doble se reemplaza por la lambda que define.
"(doble ((lambda (x) (* 2 x)) 3)) → (doble (* 2 3))" ; ⇒ 4: aplicar una lambda
; La lambda se aplica a 3: el cuerpo, con 3 en el lugar de x.
"(doble (* 2 3)) → (doble 6)"                    ; ⇒ 3: aplicar una primitiva
; El operando ya es un valor.
"(doble 6) → ((lambda (x) (* 2 x)) 6)"           ; ⇒ 2: un nombre por su valor
; Ahora el operador de afuera.
"((lambda (x) (* 2 x)) 6) → (* 2 6)"             ; ⇒ 4: aplicar una lambda
; La misma lambda, otra vez, con otro argumento efectivo.
"(* 2 6) → 12"                                   ; ⇒ 3: aplicar una primitiva
; El último paso.
