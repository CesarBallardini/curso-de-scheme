; fuentes: HtDP2e-ej-511, ML-8.25
;;; clasificar
; Las λ de cada término llevan un número. En cada fila, ¿qué λ liga la
; aparición marcada entre corchetes? Si no la liga ninguna, es libre.
; opciones: λ₁, λ₂, λ₃, libre
"λ₁x.λ₂y.(λ₃x.([x] y) (x z))"   ; ⇒ λ₃
; Dos λ ligan x, y esta x está en el alcance de las dos. La liga la más cercana hacia arriba, λ₃, que tapa a λ₁ en su cuerpo.
"λ₁x.λ₂y.(λ₃x.(x [y]) (x z))"   ; ⇒ λ₂
; Ninguna λ entre ella y λ₂ liga y.
"λ₁x.λ₂y.(λ₃x.(x y) ([x] z))"   ; ⇒ λ₁
; El cuerpo de λ₃ es solo (x y). Esta x está en el operando, (x z), afuera de λ₃: la liga λ₁.
"λ₁x.λ₂y.(λ₃x.(x y) (x [z]))"   ; ⇒ libre
; Ninguna λ del término tiene z como parámetro.
"λ₁f.(λ₂x.λ₃f.([f] x) (f x))"   ; ⇒ λ₃
; El cuerpo de λ₂x es λ₃f.(f x), y λ₃ vuelve a ligar f: la de adentro gana.
"λ₁f.(λ₂x.λ₃f.(f x) ([f] x))"   ; ⇒ λ₁
; El operando (f x) está afuera de λ₂ y de λ₃, pero adentro del cuerpo de λ₁.
"λ₁f.(λ₂x.λ₃f.(f x) (f [x]))"   ; ⇒ libre
; λ₂ liga x solo en su cuerpo, λ₃f.(f x). Esta x está en el operando, afuera: nadie la liga.
;;; clasificar
; La misma pregunta en Scheme, con let anidados. En cada fila, ¿qué forma
; liga el nombre marcado entre corchetes: el lambda, el let de afuera, el
; let de adentro, o ninguna (y su valor viene del entorno global)?
; opciones: el lambda, el let de afuera, el let de adentro, global
"(lambda (n) (let ((n (+ [n] 1)) (m 10)) (let ((m (* n m))) (list n m k))))" ; ⇒ el lambda
; La expresión de un nombre del let está afuera del alcance del let: esa n es el parámetro del lambda.
"(lambda (n) (let ((n (+ n 1)) (m 10)) (let ((m (* [n] m))) (list n m k))))" ; ⇒ el let de afuera
; Está adentro del cuerpo del let de afuera, que vuelve a ligar n. El let de adentro no liga n.
"(lambda (n) (let ((n (+ n 1)) (m 10)) (let ((m (* n [m]))) (list n m k))))" ; ⇒ el let de afuera
; Es la expresión del nombre m del let de adentro, y está afuera de su alcance: es la m del let de afuera, que vale 10.
"(lambda (n) (let ((n (+ n 1)) (m 10)) (let ((m (* n m))) (list n [m] k))))" ; ⇒ el let de adentro
; En el cuerpo del let de adentro, m es la que ese let define.
"(lambda (n) (let ((n (+ n 1)) (m 10)) (let ((m (* n m))) (list n m [k]))))" ; ⇒ global
; Ninguna de las tres formas liga k: es una variable libre de la expresión, como list y +, y su valor se busca afuera.
