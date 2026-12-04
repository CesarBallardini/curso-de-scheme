; fuentes: FRT-py
; Para cada par de expresiones, decidir si una se puede poner en lugar de
; la otra en cualquier programa sin cambiar su resultado. Las funciones
; con_iva y con_iva_pura son las de Python del enunciado; contador,
; mas-tres y otro-mas-tres son los de la sección (contador usa set!), y
; a y b son dos nombres definidos con define.
;;; clasificar
; opciones: sí, no
"(+ (f 2) (f 2)) y (* 2 (f 2)), con f cualquier función escrita como en la Parte I"   ; ⇒ sí
; Sin set!, (f 2) vale siempre lo mismo, sea cual sea f: llamarla dos veces o duplicar una llamada da el mismo número.
"con_iva(100), antes de la asignación tasa = 10.5, y con_iva(100), después"            ; ⇒ no
; La primera vale 121.0 y la segunda 110.5: con_iva lee tasa, que no es un argumento.
"(let ((s (+ a b))) (* s s)) y (* (+ a b) (+ a b))"                                    ; ⇒ sí
; Es el ejemplo de la sección: el let le pone nombre a la subexpresión repetida y la calcula una vez.
"(+ (contador) (contador)) y (* 2 (contador))"                                         ; ⇒ no
; Con el contador en 0, la primera vale 1 + 2 = 3 y la segunda 2 × 1 = 2.
"(cuadrado (+ 4 5)) y (* (+ 4 5) (+ 4 5)), con el cuadrado de la sección 1.5"         ; ⇒ sí
; Es la copia del operando que hace el orden normal (sección 2.2): las dos valen 81.
"(* 0 (/ 1 0)) y 0"                                                                    ; ⇒ no
; En álgebra 0 · x = 0, pero (/ 1 0) no tiene valor: Scheme calcula los operandos antes de multiplicar, y la primera da un error.
"mas-tres y otro-mas-tres, los sumadores de la sección, en una expresión que los aplica" ; ⇒ sí
; Los dos se hicieron con (sumador 3) y suman 3 a cualquier argumento. Solo eq? los distingue, y eq? no aplica el procedimiento: lo compara.
"(- (contador) (contador)) y 0"                                                        ; ⇒ no
; Vale -1 o 1, según qué operando se evalúe primero, y nunca 0: x - x = 0 dejó de valer.
"(if #t 1 (/ 1 0)) y 1"                                                                ; ⇒ sí
; El if no evalúa la rama que no elige: la división por cero no se calcula nunca.
"(car (cons 1 (/ 1 0))) y 1"                                                           ; ⇒ no
; La misma trampa: cons calcula sus dos operandos, y el segundo da un error antes de que car elija el primero.
"con_iva_pura(100, 21) y 121.0"                                                         ; ⇒ sí
; Todo lo que usa entra por sus argumentos, así que la llamada vale 121.0 en cualquier lugar del programa.
