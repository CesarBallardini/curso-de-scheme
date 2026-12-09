; fuentes: ML-7-ej9, UNAM-P5-L, TFP-ej-codata
; delay arma una promesa sin calcular nada; force la cumple, una vez.
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; Armar la promesa es inmediato: el factorial todavía no se calcula. Su
; valor es una promesa, que cada intérprete escribe a su manera.
(define enorme (delay (factorial 1000)))
enorme

; Forzarla calcula el factorial, un número de 2568 cifras: se pide solo
; cuántas tiene. La segunda vez, force devuelve el valor guardado.
(string-length (number->string (force enorme)))     ; ⇒ 2568
(string-length (number->string (force enorme)))     ; ⇒ 2568

; Una promesa es un valor como cualquier otro: se nombra, se guarda en una
; lista, se pasa a un procedimiento. Lo que no se fuerza no se calcula.
(define imposible (delay (/ 1 0)))
(define agenda (list 'lunes imposible 'martes))
(car agenda)                                        ; ⇒ lunes
(length agenda)                                     ; ⇒ 3
(force (cadr agenda))                               ; ⇒ error

; Los unos: un par cuyo car es 1 y cuyo cdr es la promesa de sí mismo.
; Cuando se fuerza la promesa, unos ya está definido.
(define unos (cons 1 (delay unos)))
(car unos)                                          ; ⇒ 1
(car (force (cdr unos)))                            ; ⇒ 1
(car (force (cdr (force (cdr unos)))))              ; ⇒ 1
; Forzar la cola devuelve el mismo par: la lista es un ciclo de un par.
(eq? (force (cdr unos)) unos)                       ; ⇒ #t

; Lo mismo con un procedimiento sin argumentos en lugar de la promesa:
; también demora, pero se llama con paréntesis, y no guarda nada.
(define unos-con-lambda (cons 1 (lambda () unos-con-lambda)))
(car ((cdr unos-con-lambda)))                       ; ⇒ 1
