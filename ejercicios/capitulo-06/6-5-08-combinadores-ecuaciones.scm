; fuentes: BB-ej-2.8, BB-ej-2.9
;;; escribir
; comparar: beta
; Un término cerrado, como lista, que cumpla la ecuación para todos los
; términos a, b y c. I es la identidad, λy.y.
; ? F, con ((F a) b) = (b a)
'(λ x (λ y (y x)))
; Recibe dos argumentos y aplica el segundo al primero.
; ? G, con ((G a) b) = ((a b) b)
'(λ x (λ y ((x y) y)))
; Repite el segundo argumento: lo usa dos veces.
; ? H, con (((H a) b) c) = ((a c) b)
'(λ x (λ y (λ z ((x z) y))))
; Recibe una función de dos argumentos y la devuelve con los argumentos intercambiados.
; ? D, con (D a) = (a a)
'(λ x (x x))
; La autoaplicación de la sección.
; ? J, con (J a) = (a I)
'(λ x (x (λ y y)))
; Aplica su argumento a la identidad. Un término cerrado no puede tener a I como variable libre: va escrita entera.
; ? K, con ((K a) b) = (b I)
'(λ x (λ y (y (λ z z))))
; Descarta el primer argumento, y aplica el segundo a la identidad.
