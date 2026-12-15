; fuentes: FRSF-mc-1, FRSF-mc-4, FRSF-mc-8, FRSF-mc-9, FRSF-mc-11, FRSF-parcial-2C2022-ej1a, FRSF-parcial-2C2022-ej1b, FRSF-parcial-2C2022-ej1c, FRSF-parcial-2C2022-ej1e, FRSF-parcial-1C2015-ej1.1, FRSF-parcial-1C2015-ej1.2, FRSF-parcial-1C2015-ej1.3
;;; clasificar
; Cada fila es una pregunta con cuatro opciones: elegir la correcta.
; opciones: A, B, C, D
"El término (λz.Q P), con Q y P términos cualesquiera — A: es un redex solo si Q es una abstracción · B: es un redex solo si P es una abstracción · C: es un redex, sea cual sea la forma de Q y de P · D: no es un redex si P tiene variables libres" ; ⇒ C
; Un redex es una abstracción aplicada a un argumento, y (λz.Q P) lo es siempre: la definición no pide nada del cuerpo ni del argumento.
"La regla β se escribe — A: (λx.M N) →β [x/N]M · B: (λx.M N) →β [N/x]M · C: (λx.M N) →β [M/x]N · D: (λx.M N) →β (M N)" ; ⇒ B
; El argumento N ocupa el lugar del parámetro x en el cuerpo M. [N/x]M se lee «N en lugar de x en M». A tiene los papeles al revés; C pone el cuerpo en el argumento, y D se olvida de sustituir.
"El término λf.(λz.(f z) (z f)) — A: está en forma normal · B: es una aplicación · C: f aparece libre · D: z aparece libre y ligada" ; ⇒ D
; La z de (f z) la liga λz; la de (z f) está afuera del cuerpo de λz, y no la liga nada. A es falsa porque (λz.(f z) (z f)) es un redex; B, porque el término empieza con λ; C, porque las dos f están en el cuerpo de λf.
"Si un término tiene forma normal — A: cualquier orden de reducción llega a ella · B: el orden normal llega a ella · C: el orden aplicativo llega siempre a ella · D: puede tener dos formas normales distintas, según el orden" ; ⇒ B
; Es el teorema de normalización. A y C fallan con (λx.a Ω), que el orden aplicativo no termina de reducir; D contradice el teorema de Church-Rosser.
"Un redex — A: tiene siempre alguna variable libre · B: puede no tener variables libres · C: no tiene variables ligadas · D: está en forma normal" ; ⇒ B
; (λx.x λy.y) es un redex cerrado. C falla porque el parámetro del redex aparece en su cuerpo casi siempre, y D, porque un término que contiene un redex no es una forma normal.
"En (λx.(λw.(x w) a) w) — A: hay un solo redex · B: w aparece libre y ligada · C: x aparece libre · D: está en forma normal" ; ⇒ B
; La w de (x w) la liga λw; la última w, el argumento del término entero, es libre. Hay dos redex: el término entero y (λw.(x w) a).
"El término λg.λy.(y (g g)) — A: tiene un redex · B: g aparece libre · C: en Scheme es (lambda (g) (lambda (y) (y (g g)))), una función de orden superior · D: no se puede escribir en Scheme porque no tiene variables libres" ; ⇒ C
; Devuelve una función, y su argumento g se usa como función. No tiene redex: las dos aplicaciones tienen variables como operador.
"La regla que calcula la aplicación de una abstracción a un argumento se llama — A: regla de resolución · B: regla β · C: renombre α · D: regla 6 de la sustitución" ; ⇒ B
; El renombre α cambia el nombre de una variable ligada sin calcular nada, y la regla 6 es una de las de la sustitución, que la regla β usa. La resolución es la regla de cálculo de la programación lógica.
"Un paso β en (λx.(x y) λz.(z y)) da — A: (λz.(z y) y) · B: (y y) · C: λx.(λz.(z y) y) · D: (x λz.(z y))" ; ⇒ A
; [λz.(z y)/x](x y) = (λz.(z y) y). B es la forma normal, que se alcanza con un paso más; C conserva la λx que el paso consume, y D sustituye al revés.
;;; clasificar
; Decidir si cada frase es verdadera o falsa.
; opciones: verdadera, falsa
"Un término en forma normal todavía se puede reducir."                                 ; ⇒ falsa
; Una forma normal no tiene ningún redex: no queda nada a qué aplicar la regla β.
"Un término con un redex se puede reducir con la regla β."                              ; ⇒ verdadera
; Es la definición de redex: un lugar donde se aplica la regla.
"Si un término tiene dos redex, reducir cualquiera de los dos da el mismo término."     ; ⇒ falsa
; Puede dar términos distintos: en (λx.(x x) (λy.y a)), ((λy.y a) (λy.y a)) o (λx.(x x) a). Lo que es único es la forma normal, a la que los dos pueden seguir.
"Dos reducciones de un término que terminan en formas normales llegan a la misma, salvo el nombre de las variables ligadas." ; ⇒ verdadera
; Es la consecuencia del teorema de Church-Rosser.
"Si P es la forma normal de M, la igualdad M = P se demuestra con las reglas del cálculo." ; ⇒ verdadera
; Cada paso β de M a P es una igualdad, y la igualdad es transitiva.
"Ω no tiene forma normal porque cada paso β lo agranda."                                ; ⇒ falsa
; Ω no tiene forma normal, pero su paso β da el mismo término, del mismo tamaño. Otros términos sin forma normal sí crecen.
