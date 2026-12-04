; fuentes: ML-2-ej2, L6-ej1, L6-ej2, L6-ej3, L6-ej23, MK-TD-1..15, CA-ej-type-checking-sidebar, TFP-regla-1, BB-5.1, BB-5.5, TAPL-1.1-tipos, DP-Q1.1-12, DP-Q3.1-7, DP-Q4.1-7, PLLC-ej-juicios-de-tipo, MIC-ej-tipos-y-programacion, MIC-ej-chequeo-repetido
; Un tipo es un conjunto de valores con sus operaciones. Cada operación
; tiene su firma: qué tipos recibe y qué tipo devuelve.

; numero.  firma de -: numero numero -> numero
(- 10 3/4)                                     ; ⇒ 37/4
; firma de <: numero numero -> booleano
(< 3/4 0.8)                                    ; ⇒ #t
; booleano.  firma de not: booleano -> booleano
(not (< 3/4 0.8))                              ; ⇒ #f
; caracter.  firma de char-upcase: caracter -> caracter
(char-upcase #\s)                              ; ⇒ #\S
; firma de char->integer: caracter -> numero
(char->integer #\A)                            ; ⇒ 65
; cadena.  firma de string-append: cadena cadena -> cadena
(string-append "Santa" " Fe")                  ; ⇒ "Santa Fe"
; firma de string-length: cadena -> numero
(string-length "Santa Fe")                     ; ⇒ 8
; simbolo.  firma de symbol->string: simbolo -> cadena
(symbol->string 'mate)                         ; ⇒ "mate"

; Un predicado por tipo responde si un valor es de ese tipo.
; firma de number? y de string?: a -> booleano
(map number? (list 3 "3" #\3 'tres #t))        ; ⇒ (#t #f #f #f #f)
(map string? (list 3 "3" #\3 'tres #t))        ; ⇒ (#f #t #f #f #f)

; Una forma especial no tiene firma: and no exige booleanos ni devuelve
; siempre un booleano.
(and 3 "no")                                   ; ⇒ "no"

; Tipos compuestos.  (par-de simbolo numero):
(define existencia (cons 'yerba 12))
; (lista-de numero): o es '(), o es el cons de un numero y una (lista-de numero).
(define precios (cons 1200 (cons 950 '())))
precios                                        ; ⇒ (1200 950)
; firma de car: (par-de a b) -> a.  Sirve para pares de cualquier tipo.
(car existencia)                               ; ⇒ yerba
(car precios)                                  ; ⇒ 1200

; Los tipos no ven todo: la pila y la jugada son las dos números.
; firma: numero numero -> numero
(define (fichas-restantes pila jugada)
  (- pila jugada))
(fichas-restantes 10 3)                        ; ⇒ 7
(fichas-restantes 3 10)                        ; ⇒ -7

; Para qué sirven los tipos: una operación con un valor de otro tipo.
; firma: numero -> numero
(define (siguiente n)
  (+ n 1))
(siguiente 41)                                 ; ⇒ 42
(siguiente "41")                               ; ⇒ error
