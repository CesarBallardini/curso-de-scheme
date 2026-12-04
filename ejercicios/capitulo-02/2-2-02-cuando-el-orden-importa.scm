; fuentes: ML-1.2, UA06-C1-E9
; Con las dos funciones en seudo-Pascal del enunciado, y con contador y
; total en 0 al empezar cada fila, elegir el valor de cada expresión en
; el orden de evaluación que se indica.
;;; clasificar
; Cada fila empieza de nuevo, con contador y total en 0.
; opciones: -2, -1, 1, 2, 3, 4, 5, 8, 12, 21
"siguiente() - siguiente(), con el operando izquierdo primero"     ; ⇒ -1
; El izquierdo da 1 y el derecho 2: 1 - 2.
"siguiente() - siguiente(), con el operando derecho primero"       ; ⇒ 1
; Ahora el derecho da 1 y el izquierdo 2: 2 - 1. La misma expresión vale otra cosa.
"siguiente() + siguiente(), con el operando izquierdo primero"     ; ⇒ 3
; 1 + 2.
"siguiente() + siguiente(), con el operando derecho primero"       ; ⇒ 3
; 2 + 1: la suma conmuta, y aquí el orden no cambia el valor.
"2 * siguiente()"                                                  ; ⇒ 2
; Una sola llamada, que da 1: no es lo mismo que siguiente() + siguiente(), que vale 3.
"10 * siguiente() + siguiente(), con el operando izquierdo primero" ; ⇒ 12
; 10 * 1 + 2.
"10 * siguiente() + siguiente(), con el operando derecho primero"  ; ⇒ 21
; La llamada de la derecha da 1 y la de la izquierda 2: 10 * 2 + 1.
"acumulado(5) - acumulado(2), con el operando izquierdo primero"   ; ⇒ -2
; acumulado(5) deja total en 5 y da 5; acumulado(2) lo deja en 7 y da 7: 5 - 7.
"acumulado(5) - acumulado(2), con el operando derecho primero"     ; ⇒ 5
; acumulado(2) da 2; después acumulado(5) da 7: 7 - 2.
"total + acumulado(4), con el operando izquierdo primero"          ; ⇒ 4
; total todavía vale 0 cuando se lee, y acumulado(4) da 4: 0 + 4.
"total + acumulado(4), con el operando derecho primero"            ; ⇒ 8
; acumulado(4) cambia total a 4 antes de que se lea: 4 + 4.
