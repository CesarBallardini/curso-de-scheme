; fuentes: CA-10.13
;;; escribir
; La expresión E = ((lambda (x) (+ x ((lambda (x) (* x x)) 4))) 12), de la
; sección, evaluada con el modelo de sustitución de la sección 2.6. En el
; árbol de una expresión, cada número, cada nombre (también + y *), cada
; lambda y cada combinación es un nodo; la lista de parámetros de una
; lambda no lo es. Las expresiones van citadas, y las cantidades, como
; números.
; ? La cantidad de nodos del árbol de E.
13
; La combinación de afuera, su lambda y el 12; el cuerpo, (+ x …), con +, x y la combinación de adentro; esa, con su lambda y el 4; el cuerpo de la de adentro, (* x x), con *, x y x.
; ? La expresión que queda después de aplicar la lambda de afuera a 12.
'(+ 12 ((lambda (x) (* x x)) 4))
; La regla β, con la sustitución [12/x]. En la lambda de adentro, la regla 4: liga su propia x, y queda igual.
; ? La cantidad de nodos de ese árbol.
10
; Desaparecen la combinación de afuera y su lambda, y la x libre pasa a ser el 12, que ya no está aparte: 13 - 3.
; ? La expresión que queda después de aplicar la lambda de adentro a 4.
'(+ 12 (* 4 4))
; [4/x](* x x).
; ? La cantidad de nodos de ese árbol.
7
; La combinación, +, 12, y la combinación (* 4 4) con sus tres nodos.
; ? La expresión que queda después de calcular el producto.
'(+ 12 16)
; Un paso de la aritmética de Scheme, que no es un paso β.
; ? La expresión que da el reemplazo ingenuo, que cambia todas las x del cuerpo de afuera por 12.
'(+ 12 ((lambda (x) (* 12 12)) 4))
; El 12 entra también en la lambda de adentro, donde la x no era la del parámetro de afuera.
;;; predecir
; Otra expresión con la misma forma, y su reemplazo ingenuo.
((lambda (x) (* x ((lambda (x) (+ x x)) 5))) 3)   ; ⇒ 30
; La x de adentro vale 5: (* 3 (+ 5 5)).
(* 3 ((lambda (x) (+ 3 3)) 5))                    ; ⇒ 18
; El reemplazo ingenuo: el 5 no se usa, y la suma es (+ 3 3).
