; fuentes: ML-10.2, MIC-ej-notacion-rec
;;; escribir
; comparar: alfa
; Las reglas de MacLennan: (1) let rec f = E in B pasa a
; let f = (Y λf.E) in B, y (2) let x = M in B pasa a (λx.B M). Y se
; escribe entero, λf.(λx.(f (x x)) λx.(f (x x))). si, vacia?, resto y
; xs son variables libres, y los números, constantes.
; ? En let rec largo = λl.(si (vacia? l) 0 (+ 1 (largo (resto l)))) in (largo xs): el funcional λlargo.E que arma la regla 1.
'(λ largo (λ l (si (vacia? l) 0 (+ 1 (largo (resto l))))))
; Se abstrae el nombre que se define: largo pasa a ser un parámetro, y la definición ya no se nombra a sí misma. (si a b c) se lee currificado, (((si a) b) c), como cualquier aplicación de más de dos elementos.
; ? El término que la regla 1 liga a largo: Y aplicado al funcional.
'((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ largo (λ l (si (vacia? l) 0 (+ 1 (largo (resto l)))))))
; let largo = (Y F) in (largo xs): Y busca el punto fijo del funcional, que es el largo.
; ? El programa entero después de la regla 2: una abstracción aplicada.
'((λ largo (largo xs)) ((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ largo (λ l (si (vacia? l) 0 (+ 1 (largo (resto l))))))))
; El cuerpo del let, (largo xs), queda bajo λlargo, y lo que se ligaba a largo es el argumento. Es la regla de la sección 6.4 para let.
; ? El programa después de un paso β, en orden normal.
'(((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ largo (λ l (si (vacia? l) 0 (+ 1 (largo (resto l))))))) xs)
; El redex de más afuera es el programa entero: (Y F) entra en lugar de largo en (largo xs). Lo que queda ya no tiene ningún let: es un término puro, con xs libre.
;;; escribir
; comparar: alfa
; Lo mismo con let rec fact = λn.(si (= n 0) 1 (* n (fact (- n 1)))) in (fact 3).
; ? El funcional λfact.E.
'(λ fact (λ n (si (= n 0) 1 (* n (fact (- n 1))))))
; El cuerpo es el del factorial de siempre, con fact como parámetro: el funcional-del-factorial del ejemplo 6-7-combinador-y.
; ? El programa entero, después de las reglas 1 y 2.
'((λ fact (fact 3)) ((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ fact (λ n (si (= n 0) 1 (* n (fact (- n 1))))))))
; Las dos reglas en un solo paso: el let rec pasa a let con Y, y el let a abstracción aplicada.
; ? Después de un paso β, en orden normal.
'(((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ fact (λ n (si (= n 0) 1 (* n (fact (- n 1))))))) 3)
; Es ((Y F) 3): la recursión, sin nombres, aplicada a 3. El ejercicio 6-7-04 sigue la reducción.
