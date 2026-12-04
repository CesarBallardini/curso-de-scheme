; fuentes: P0-5.2, CS3-su98-mt1-P2, TLS-10.25-10.35, CA-10.1
;;; clasificar
; Parte A. Las expresiones del ejercicio 1-1-01 usan estos operadores.
; Para cada uno, elegir si es una forma especial o un procedimiento.
; opciones: forma especial, procedimiento
+                ; ⇒ procedimiento
sqrt             ; ⇒ procedimiento
=                ; ⇒ procedimiento
not              ; ⇒ procedimiento
remainder        ; ⇒ procedimiento
and              ; ⇒ forma especial
odd?             ; ⇒ procedimiento
if               ; ⇒ forma especial
;;; clasificar
; Parte B. Elegir si cada afirmación es verdadera o falsa.
; opciones: verdadera, falsa
"if evalúa siempre sus tres operandos."                    ; ⇒ falsa
"null? es una forma especial."                             ; ⇒ falsa
"Si cuadrado es un procedimiento, (cuadrado (car '())) da un error antes de que cuadrado empiece a calcular." ; ⇒ verdadera
"quote es un procedimiento que devuelve su argumento."     ; ⇒ falsa
"(and #f (car '())) da un error."                          ; ⇒ falsa
"El nombre de una forma especial, escrito solo, tiene un valor, como lo tiene +." ; ⇒ falsa
"define es una forma especial: no evalúa el nombre que define." ; ⇒ verdadera
"(null? '()) y (null? ()) valen lo mismo."                 ; ⇒ falsa
"Toda forma que empieza con un paréntesis es una combinación." ; ⇒ falsa
"En una combinación, el operador se evalúa con la misma regla que los operandos." ; ⇒ verdadera
;;; clasificar
; Parte C. Clasificar cada expresión, tal como está escrita: autoevaluada
; (un número, un booleano, un carácter o una cadena), cita (una forma con
; quote o con la comilla), nombre (un símbolo sin comilla), forma especial
; (una forma con otra palabra clave: lambda, if, define…) o combinación
; (cualquier otra lista entre paréntesis).
; opciones: autoevaluada, cita, nombre, forma especial, combinación
1810                       ; ⇒ autoevaluada
#f                         ; ⇒ autoevaluada
'ceibo                     ; ⇒ cita
cdr                        ; ⇒ nombre
(lambda (x) (* x x))       ; ⇒ forma especial
((lambda (x) (* x x)) 9)   ; ⇒ combinación
(if (> 3 2) 'si 'no)       ; ⇒ forma especial
(cdr '(ceibo tala))        ; ⇒ combinación
(quote (cdr x))            ; ⇒ cita
;;; clasificar
; Parte D. Para cada símbolo, elegir «palabra clave» si es la primera
; palabra de una forma especial, o «nombre» si es un nombre que se puede
; ligar a un valor con define.
; opciones: palabra clave, nombre
quote                      ; ⇒ palabra clave
cuadrado                   ; ⇒ nombre
lambda                     ; ⇒ palabra clave
x                          ; ⇒ nombre
