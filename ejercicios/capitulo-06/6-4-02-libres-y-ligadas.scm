; fuentes: FRSF-guia1-ej2, ML-8.1, TSPL-2.5.3, RFSE-ej-variables-ligadas, PLLC-ej-valores-y-beta-v, MIC-ej-libres-y-ligadas, MIC-2.5
;;; clasificar
; En cada fila, la aparición de la variable marcada entre corchetes: ¿es
; el sitio de ligadura (la variable que sigue a una λ), una aparición
; ligada o una aparición libre?
; opciones: sitio de ligadura, ligada, libre
"(λ[x].(x y) x)"                ; ⇒ sitio de ligadura
; La variable que sigue a la λ no es una aparición más: es el lugar donde se declara el nombre.
"(λx.([x] y) x)"                ; ⇒ ligada
; Está en el cuerpo de λx, que es su alcance.
"(λx.(x [y]) x)"                ; ⇒ libre
; Ninguna λ del término liga y.
"(λx.(x y) [x])"                ; ⇒ libre
; El alcance de λx es solo su cuerpo, (x y). Esta x es el operando de la aplicación, afuera de la abstracción: es libre, aunque otra x del mismo término esté ligada.
"λf.(λx.([f] x) (x f))"         ; ⇒ ligada
; La liga la λf de afuera, cuyo cuerpo es todo lo que sigue al punto.
"λf.(λx.(f [x]) (x f))"         ; ⇒ ligada
; La liga λx, y su alcance es (f x).
"λf.(λx.(f x) ([x] f))"         ; ⇒ libre
; El alcance de λx termina con (f x). La segunda aplicación, (x f), está afuera: su x no la liga nadie.
"λf.(λx.(f x) (x [f]))"         ; ⇒ ligada
; Está dentro del cuerpo de λf.
"λx.λx.([x] y)"                 ; ⇒ ligada
; Dos λ ligan x, y esta aparición está en el alcance de las dos. La liga la más cercana, la de adentro (el ejercicio 6-4-05 lo pregunta), pero en cualquier caso es ligada.
;;; escribir
; Las variables libres de cada término, como lista de símbolos en orden
; alfabético; un nombre que empieza con un signo, como + o *, va antes que
; las letras. Sin variables libres, la lista vacía.
; ? Las variables libres de (λx.(x y) x).
'(x y)
; La x de la derecha y la y son libres; la x del cuerpo, no. Una variable que aparece libre al menos una vez es una variable libre del término.
; ? Las variables libres de λf.(λx.(f x) (x f)).
'(x)
; Solo la x de (x f): las dos f están ligadas por λf, y la x de (f x) por λx.
; ? Las variables libres de λx.λy.(y x).
'()
; Las dos variables del cuerpo están ligadas. Un término sin variables libres se llama cerrado, o combinador.
; ? Las variables libres de ((λx.(x z) λz.(z w)) z).
'(w z)
; La z de (x z) es libre, porque λz liga solo su propio cuerpo, (z w). La w también, y la última z.
; ? Las variables libres de la expresión de Scheme (lambda (x) (+ x 1)).
'(+)
; En Scheme los nombres de las primitivas también son variables, y libres: su valor viene del entorno global.
; ? Las variables libres de (lambda (f) (lambda (l) (f (car l) resto))).
'(car resto)
; f y l están ligadas; car y resto no las liga ningún lambda.
; ? Las variables libres de (let ((y 2)) (lambda (x) (* x y z))).
'(* z)
; El let liga y en su cuerpo, y el lambda liga x. Quedan * y z. Las palabras let y lambda no son variables: son las de las formas especiales.
