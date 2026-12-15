; fuentes: ML-9-ej1, TFP-ej-church-rosser, BB-4.9, BB-4.20, PLLC-ej-consistencia, PLLC-ej-formas-normales, MIC-ej-church-rosser
; El término (λx.(x x) (λy.y a)) tiene dos redex, y su grafo de reducción
; seis nodos. Todos los caminos terminan en (a a).
'((λ x (x x)) ((λ y y) a))                    ; ⇒ ((λ x (x x)) ((λ y y) a))
'(((λ y y) a) ((λ y y) a))                    ; ⇒ (((λ y y) a) ((λ y y) a))
'((λ x (x x)) a)                              ; ⇒ ((λ x (x x)) a)
'(a ((λ y y) a))                              ; ⇒ (a ((λ y y) a))
'(((λ y y) a) a)                              ; ⇒ (((λ y y) a) a)
'(a a)                                        ; ⇒ (a a)

; Una expresión de Scheme con la misma forma: el operador usa dos veces
; su argumento, y el operando es otra aplicación. Cada nodo del grafo es
; una expresión, y todas valen lo mismo.
((lambda (x) (* x x)) ((lambda (y) (+ y 1)) 4))          ; ⇒ 25
(* ((lambda (y) (+ y 1)) 4) ((lambda (y) (+ y 1)) 4))    ; ⇒ 25
((lambda (x) (* x x)) (+ 4 1))                           ; ⇒ 25
(* (+ 4 1) ((lambda (y) (+ y 1)) 4))                     ; ⇒ 25
(* ((lambda (y) (+ y 1)) 4) (+ 4 1))                     ; ⇒ 25
(* (+ 4 1) (+ 4 1))                                      ; ⇒ 25

; Los dos órdenes. Scheme calcula el operando antes de entrar (orden
; aplicativo). Con el operando demorado en una lambda sin parámetros, que
; el cuerpo llama cada vez que lo usa, se imita el orden normal: el
; operando se calcula dos veces, y el valor es el mismo.
((lambda (x) (* x x)) ((lambda (y) (+ y 1)) 4))          ; ⇒ 25
((lambda (x) (* (x) (x))) (lambda () ((lambda (y) (+ y 1)) 4)))   ; ⇒ 25
