; fuentes: ML-10.16
;;; clasificar
; Aplicar λx.M a un argumento N da [N/x]M. ¿Hace falta una regla aparte
; cuando el argumento es otra abstracción? Decidir si cada frase es
; verdadera o falsa.
; opciones: verdadero, falso
"Una abstracción es un término como cualquier otro, y puede ser el operando de una aplicación, como en (λx.(x x) λy.y)." ; ⇒ verdadero
; La gramática dice que una aplicación es (M N) con M y N términos cualesquiera, y una abstracción es un término.
"Para aplicar λx.(x x) a λy.y hace falta una regla distinta de la que aplica λx.(x x) a una variable." ; ⇒ falso
; En los dos casos el resultado es [N/x](x x), con N la variable o la abstracción. La misma regla sirve para cualquier argumento, porque no mira qué clase de término es.
"Las seis reglas de la sustitución [N/x]M se eligen según la forma de M, no según la de N." ; ⇒ verdadero
; Hay una regla por cada forma de M: variable (1 y 2), aplicación (3) y abstracción (4, 5 y 6). N se copia como está.
"La sustitución [N/x]M necesita reglas distintas para cuando N es una variable, una aplicación o una abstracción." ; ⇒ falso
; Ninguna regla pregunta por la forma de N. En la regla 1, [N/x]x = N, N puede ser cualquier término.
"De N, la sustitución [N/x]M solo mira qué variables tiene libres, para decidir entre las reglas 5 y 6." ; ⇒ verdadero
; Es lo único que importa de N: si alguna de sus variables libres quedaría capturada al copiarla adentro de una λ.
"Si N es una abstracción, [N/x]M nunca necesita renombrar, porque una abstracción no tiene variables libres." ; ⇒ falso
; Una abstracción puede tener variables libres: en λy.(y z), z es libre. Si M tiene una λz que encierra una x, hay que renombrarla (la última fila de la segunda tabla).
"Después de poner una abstracción en lugar de una variable, lo que queda puede no ser un término." ; ⇒ falso
; Una variable es un término, y una abstracción también: cambiar un término por otro dentro de un término da un término. Puede haber nuevas aplicaciones de una abstracción a algo, pero eso es un término como cualquiera.
"En Scheme, ((lambda (f) (f 3)) (lambda (n) (* n n))) se calcula con la misma regla de aplicación que ((lambda (f) (+ f 3)) 4): un procedimiento se pasa como cualquier otro valor." ; ⇒ verdadero
; La regla de la sección 2.6 calcula el operador y los operandos y aplica, sea el operando un número o un procedimiento. Es la idea de las funciones de orden superior del capítulo 5.
"Una sustitución dentro de otra, [N/y]([P/x]M), tampoco necesita regla propia: se calcula primero la de adentro, que da un término, y a ese término se le aplica la de afuera." ; ⇒ verdadero
; Es la pregunta original de MacLennan. La sustitución no es un término del cálculo: es una operación que, aplicada a un término, da otro. Por eso alcanza con reglas para cada forma de término.
;;; escribir
; comparar: alfa
; El resultado de cada sustitución, en la que el término que entra es una
; abstracción, como lista de Scheme. No se pide seguir calculando: lo que
; quede es el resultado.
; ? [λy.(y y)/f] (f a)
'((λ y (y y)) a)
; Regla 3, y después la 1 en f y la 2 en a. Queda la aplicación de λy.(y y) a a: la sustitución no la calcula.
; ? [λy.y/x] λz.(x (x z))
'(λ z ((λ y y) ((λ y y) z)))
; Regla 5 (z no está libre en λy.y), y adentro la 3 dos veces, la 1 en cada x y la 2 en z. Cada x recibe su propia copia de la identidad.
; ? [λy.(y z)/x] λz.(x z), con w como nombre nuevo
'(λ w ((λ y (y z)) w))
; Regla 6: z está libre en λy.(y z) y x está libre en el cuerpo. Se renombra el parámetro, [w/z](x z) = (x w), y después se sustituye: λw.(λy.(y z) w). Sin el renombre, la z de adentro de la abstracción que entra quedaría ligada por λz.
