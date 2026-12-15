; fuentes: ML-8.9, ROJ-2-numerales, ROJ-2.1-suma, BB-2.14, BB-ej-3.1i, BB-ej-3.4, BB-ej-4.11, TAPL-5.2-numerales, TAPL-5.2.3
;;; escribir
; comparar: beta
; Un término, como lista, que valga el numeral pedido, armado con
; SUCESOR o SUMA aplicados a numerales más chicos. Los términos se
; escriben enteros: UNO es λf.λx.(f x), no la palabra UNO.
; ? El DOS, como el SUCESOR del UNO.
'((λ n (λ f (λ x (f ((n f) x))))) (λ f (λ x (f x))))
; SUCESOR es λn.λf.λx.(f ((n f) x)), y se lo aplica a UNO. La tabla compara formas normales: también vale escribir el DOS directamente, y eso Verificar no lo ve.
; ? El TRES, como la SUMA del UNO y el DOS.
'(((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x (f x)))) (λ f (λ x (f (f x)))))
; SUMA recibe primero m y después n: ((SUMA UNO) DOS). También vale ((SUMA DOS) UNO), que tiene la misma forma normal.
; ? El CERO, como la SUMA del CERO consigo mismo.
'(((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x x))) (λ f (λ x x)))
; CERO es λf.λx.x. Sumado a sí mismo no aplica f ninguna vez: la forma normal es otra vez λf.λx.x.
;;; escribir
; comparar: alfa
; La reducción de ((SUMA UNO) UNO) en orden normal: el término que queda
; después de cada paso β, como lista, uno por fila.
; ? Después del paso 1.
'((λ n (λ f (λ x (((λ f (λ x (f x))) f) ((n f) x))))) (λ f (λ x (f x))))
; El término entero no es un redex: su operador es la aplicación (SUMA UNO). El redex de más afuera a la izquierda es ese operador, y el paso pone UNO en lugar de m.
; ? Después del paso 2.
'(λ f (λ x (((λ f (λ x (f x))) f) (((λ f (λ x (f x))) f) x))))
; Ahora sí el término entero es un redex: el UNO de la derecha entra en lugar de n.
; ? Después del paso 3.
'(λ f (λ x ((λ x (f x)) (((λ f (λ x (f x))) f) x))))
; El cuerpo, ((UNO f) ((UNO f) x)), no es un redex, porque su operador es una aplicación. El redex de más a la izquierda es ese operador, (UNO f), que da λx.(f x).
; ? Después del paso 4.
'(λ f (λ x (f (((λ f (λ x (f x))) f) x))))
; El cuerpo es un redex: (λx.(f x) ((UNO f) x)) pone el argumento entero, sin calcularlo, en lugar de x.
; ? Después del paso 5.
'(λ f (λ x (f ((λ x (f x)) x))))
; Queda un solo redex, (UNO f), adentro del argumento de f.
; ? Después del paso 6.
'(λ f (λ x (f (f x))))
; El último redex, (λx.(f x) x), da (f x). La forma normal es el DOS: uno más uno.
;;; escribir
; comparar: alfa
; La forma normal de cada término, como lista. Conviene reducir primero
; en un papel, un paso por renglón.
; ? ((SUMA CERO) DOS)
'(λ f (λ x (f (f x))))
; (CERO f) es λx.x, la identidad: aplicada a ((DOS f) x), lo deja como está. Queda el DOS.
; ? ((SUMA DOS) UNO)
'(λ f (λ x (f (f (f x)))))
; Primero (UNO f) aplica f una vez a x, y después (DOS f) la aplica dos veces más: el TRES.
; ? ((SUMA UNO) CERO)
'(λ f (λ x (f x)))
; ((CERO f) x) da x, y (UNO f) le aplica f una vez: el UNO.
; ? (SUMA UNO)
'(λ n (λ f (λ x (f ((n f) x)))))
; Con un solo argumento, la suma queda esperando el segundo. Su forma normal es la del SUCESOR: sumar uno es tomar el sucesor.
