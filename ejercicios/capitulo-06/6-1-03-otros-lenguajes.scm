; fuentes: ML-12.1, ML-12.2
;;; clasificar
; ¿Cómo trata cada construcción a sus operandos, según la definición de
; su lenguaje? Estricta: calcula todos antes de dar el resultado.
; Indulgente: puede dar el resultado sin calcular alguno. O la definición
; no lo dice y lo deja a cada implementación.
; opciones: estricta, indulgente, no lo especifica
"and de Scheme"                          ; ⇒ indulgente
; R5RS, sección 4.2.1: evalúa de izquierda a derecha y se detiene en el primer #f.
"Un procedimiento de Scheme, como + o max" ; ⇒ estricta
; R5RS, sección 4.1.3: en una llamada se evalúan el operador y todos los operandos, en un orden que no se especifica, antes de aplicar.
"&& de C"                                ; ⇒ indulgente
; El estándar de C dice que si el primer operando es 0 el segundo no se evalúa.
"&& de Haskell"                          ; ⇒ indulgente
; Es una función común, definida por casos: False && _ = False. Con el primero en False no mira el segundo; con True devuelve el segundo.
"andalso de Standard ML"                 ; ⇒ indulgente
; La definición de Standard ML lo escribe como if e1 then e2 else false: un condicional, como el and de Scheme.
"and de Pascal (norma ISO 7185)"          ; ⇒ no lo especifica
; La norma deja a la implementación el orden de los operandos y si se calculan los dos. Muchos compiladores calculan los dos, y el programa que depende de lo contrario no es portable: es el ejemplo de la búsqueda en un arreglo de MacLennan.
"& de Java, entre dos booleanos"         ; ⇒ estricta
; Java tiene dos conjunciones: & evalúa siempre los dos operandos, y && (la siguiente) se detiene.
"&& de Java"                             ; ⇒ indulgente
; El «and condicional» de Java evalúa el segundo operando solo si el primero es verdadero.
"and de Python"                          ; ⇒ indulgente
; x and y calcula y solo si x es verdadero; si no, da x.
;;; clasificar
; Cada frase es una razón para preferir una de las dos semánticas.
; opciones: a favor de la estricta, a favor de la indulgente
"Una función que no necesita un argumento no lo calcula."              ; ⇒ a favor de la indulgente
; Es el caso de la constante aplicada a (/ 1 0).
"Se sabe cuándo se calcula cada argumento: antes de entrar en la función." ; ⇒ a favor de la estricta
; Con efectos (escribir, modificar), saber cuándo pasa cada cosa es indispensable; por eso los lenguajes imperativos son estrictos.
"Un condicional se puede escribir como una función común."             ; ⇒ a favor de la indulgente
; Es el nuevo-si del ejercicio 6-1-02, que en Haskell funciona.
"Cada argumento se calcula una vez, sin guardar cálculos pendientes."   ; ⇒ a favor de la estricta
; La indulgente tiene que guardar el argumento sin calcular, y en orden normal puede calcularlo varias veces.
"Se puede nombrar una lista infinita y usar solo su principio."         ; ⇒ a favor de la indulgente
; Es el tema de las secciones 6.2 y 6.3.
"Es más fácil saber cuánta memoria va a usar un programa."              ; ⇒ a favor de la estricta
; Los cálculos pendientes de la indulgente ocupan memoria hasta que se hacen, y es difícil prever cuántos se juntan.
"Si la otra da un valor, esta da el mismo, y a veces da un valor donde la otra no." ; ⇒ a favor de la indulgente
; Con expresiones puras, la indulgente termina en todos los casos en que termina la estricta, y en algunos más.
