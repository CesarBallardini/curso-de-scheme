; fuentes: CS017-F17-HW4-8
; Escribir en papel las reglas de reescritura de and, or y cond, como la
; del if de la sección: qué parte se evalúa primero, y por qué expresión
; se reemplaza la forma según el valor de esa parte. Después, comprobarlas
; con la tabla: en varias filas, una parte que no se evalúa daría error.
;;; predecir
(and #f (/ 1 0))                               ; ⇒ #f
; (and #f e …) se reemplaza por #f, sin mirar el resto.
(and (/ 1 0) #f)                               ; ⇒ error
; La primera parte se evalúa siempre: el error aparece antes de llegar al #f.
(and 1 2 'tres)                                ; ⇒ tres
; (and v e …), con v distinto de #f, se reemplaza por (and e …); con una sola parte, (and e) es e. Por eso el valor es la última parte, no #t.
(and)                                          ; ⇒ #t
; Sin partes, and vale #t: el neutro de la conjunción.
(or 7 (car '()))                               ; ⇒ 7
; (or v e …), con v distinto de #f, se reemplaza por v: el car de la lista vacía no se calcula.
(or #f (+ 1 2))                                ; ⇒ 3
; (or #f e …) se reemplaza por (or e …), y (or e) es e.
(or #f '() 0)                                  ; ⇒ ()
; La lista vacía no es #f, así que cuenta como verdadera, y or la devuelve.
(or)                                           ; ⇒ #f
; Sin partes, or vale #f: el neutro de la disyunción.
(cond ((> 2 1) 'si) (else (car '())))          ; ⇒ si
; La primera condición vale #t: el cond se reemplaza por su expresión, y el else no se mira.
(cond ((car '()) 1) (else 2))                  ; ⇒ error
; La condición de la primera cláusula se evalúa siempre, y da error.
(cond (#f (/ 1 0)) (else 'nada-que-dividir))   ; ⇒ nada-que-dividir
; Una cláusula falsa se tacha sin evaluar su expresión.
(cond ((assv 2 '((1 . uno) (2 . dos)))))        ; ⇒ (2 . dos)
; Una cláusula sin expresión vale lo que vale su condición, si no es #f: (cond (v)) se reemplaza por v.
(cond (#f 1))                                  ; ⇒ nada
; Ninguna cláusula se cumple y no hay else: el informe R5RS no especifica el valor. Hoot no devuelve ninguno; Racket con R5RS devuelve #<void>.
