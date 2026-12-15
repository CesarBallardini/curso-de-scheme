; fuentes: ML-8.2
;;; clasificar
; En cada fila, una expresión y un cambio de nombre. Salvo que la fila
; diga otra cosa, se renombran el sitio de ligadura y todas las apariciones
; que liga. ¿La expresión renombrada significa lo mismo?
; opciones: no cambia, cambia
"En {p | p < q}, renombrar p como r" ; ⇒ no cambia
; Da {r | r < q}: el conjunto de los números menores que q. p es la variable que el conjunto liga, y r es un nombre nuevo.
"En {p | p < q}, renombrar p como q" ; ⇒ cambia
; Da {q | q < q}: la q libre, que decía con qué se compara, quedó ligada. El conjunto pasa a ser el de los números menores que sí mismos, que es vacío.
"En ∑ i·k, con i de 1 a n, renombrar i como j" ; ⇒ no cambia
; Da ∑ j·k, con j de 1 a n: la misma suma, k + 2k + … + nk. El índice de una sumatoria es una variable ligada.
"En ∑ i·k, con i de 1 a n, renombrar i como k" ; ⇒ cambia
; Da ∑ k·k, con k de 1 a n: la suma de los cuadrados, que ya no depende del k de afuera. La k libre quedó capturada por la sumatoria.
"En la integral de t² dt, con t entre 0 y x, renombrar t como u" ; ⇒ no cambia
; Da la integral de u² du entre 0 y x, que vale x³/3 como antes. La variable de integración la liga el dt.
"En la integral de t² dt, con t entre 0 y x, renombrar t como x" ; ⇒ cambia
; El límite de arriba, x, es libre: el valor depende de él. Al llamar x a la variable de integración, ese límite y la variable se confunden, y la expresión deja de decir de qué depende.
"En la derivada d/dx (x²·y), renombrar x como t en todas sus apariciones" ; ⇒ cambia
; Su valor es 2x·y, que depende de x: la derivada se toma respecto de x y se calcula en el punto x, así que x también es libre. Renombrada, vale 2t·y, que depende de t. Es el caso sutil: un nombre que parece ligado y también es libre.
"En ∀x ∃y (y > x), renombrar y como x" ; ⇒ cambia
; Da ∀x ∃x (x > x): las dos x de la comparación las liga ahora el ∃, y la x del ∀ ya no aparece. La primera dice que no hay un número más grande que todos (es verdadera en los enteros); la segunda, que hay un número mayor que sí mismo (es falsa).
"En λx.(λy.(y x) x), renombrar x como y" ; ⇒ cambia
; Da λy.(λy.(y y) y). La x de (y x) estaba dentro de λy: al llamarla y, la liga la λ de adentro. Es renombrar a un nombre que ya está ligado más adentro, en un lugar donde hay una aparición.
"En λx.(λy.y x), renombrar x como y" ; ⇒ no cambia
; Da λy.(λy.y y). También hay una λy más adentro, pero el cuerpo de esa λ, y, no contiene ninguna x: la única x está en el operando, afuera de λy, y no la captura nadie.
"En λx.(x λx.x), renombrar como z la x de la λ de afuera" ; ⇒ no cambia
; Da λz.(z λx.x). Se renombran el parámetro y las apariciones que liga, y la x de λx.x no es una de ellas: la liga la λ de adentro, y se queda como está.
"En λx.(x x), renombrar como z el parámetro y solo la primera x del cuerpo" ; ⇒ cambia
; Da λz.(z x): la segunda x quedó libre. Un renombre cambia el sitio de ligadura y todas las apariciones que liga, nunca algunas.
