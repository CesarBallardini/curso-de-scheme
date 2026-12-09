; fuentes: 61A-L11.3, WFM-ej-pegar-programas, WFM-ej-pereza-y-efectos, WFM-ej-podar, DP-Q2.3-5, DP-ej-control-de-evaluacion, DP-Q7.1-6
;;; contexto
; El resto de una lista cuyo cdr es una promesa.
(define (cola s)
  (force (cdr s)))
; Tres maneras de demorar la lista (1 2 (/ 6 0) 4).
; La lista entera, con una sola promesa.
(define entera
  (delay (list 1 2 (/ 6 0) 4)))
; Cada resto, con su promesa: un flujo que termina en '().
(define por-colas
  (cons 1 (delay (cons 2 (delay (cons (/ 6 0) (delay (cons 4 (delay '())))))))))
; Cada elemento, con su promesa: una lista común de promesas.
(define por-elementos
  (list (delay 1) (delay 2) (delay (/ 6 0)) (delay 4)))
;;; predecir
entera                                  ; ⇒ promesa
; Definir entera no calcula nada: su valor es la promesa de la lista.
(car (force entera))                    ; ⇒ error
; Forzar la promesa calcula la expresión entera, (list 1 2 (/ 6 0) 4), y list es un procedimiento: calcula sus cuatro argumentos antes de armar la lista. La división por cero se detiene, y no hay lista de la que sacar el car, aunque el primer elemento no tenga nada de malo.
(car por-colas)                         ; ⇒ 1
; El primer elemento se calculó al definir por-colas; el resto está prometido.
(car (cola por-colas))                  ; ⇒ 2
; Forzar la primera cola calcula solo el par siguiente, (cons 2 (delay …)): su resto queda prometido.
(car (cola (cola por-colas)))           ; ⇒ error
; La segunda cola es (cons (/ 6 0) (delay …)): para armar el par, cons calcula su car, y la división falla. El error está en el tercer elemento, y aparece recién cuando se lo alcanza.
(length por-elementos)                  ; ⇒ 4
; La lista de promesas es una lista común, de cuatro elementos: se puede contar sin forzar ninguno.
(car por-elementos)                     ; ⇒ promesa
; Cada elemento es una promesa, que todavía no se cumplió.
(force (car (cdr (cdr (cdr por-elementos))))) ; ⇒ 4
; El cuarto elemento se fuerza solo: la promesa del tercero, que fallaría, no se toca.
(force (car (cdr (cdr por-elementos)))) ; ⇒ error
; Forzar el tercero sí calcula la división.
;;; clasificar
; ¿De cuál de las tres maneras de demorar habla cada frase?
; opciones: entera, por-colas, por-elementos
"Pedir el primer elemento obliga a calcular todos."                       ; ⇒ entera
; Una sola promesa guarda toda la lista: o se calcula entera, o no se calcula nada.
"Se sabe cuántos elementos tiene sin calcular ninguno."                   ; ⇒ por-elementos
; La estructura de la lista está armada; solo los elementos están demorados. En por-colas, contar obliga a forzar cada resto, y en entera, a calcular todo.
"Un elemento que da error impide llegar a los que lo siguen, pero no a los anteriores." ; ⇒ por-colas
; Para llegar al cuarto hay que pasar por el par del tercero, que no se puede armar. En por-elementos se llega al cuarto sin tocar el tercero; en entera, ni el primero se alcanza.
"Puede tener infinitos elementos, y calcular solo los que se piden."      ; ⇒ por-colas
; Es la forma de los naturales de la sección: el resto se arma cuando se lo pide. Una lista de promesas tiene una cantidad fija de elementos, y una lista entera demorada se calcula entera.
"Se puede pedir el cuarto elemento aunque el tercero dé error."           ; ⇒ por-elementos
; Cada elemento es independiente: forzar uno no fuerza los otros.
