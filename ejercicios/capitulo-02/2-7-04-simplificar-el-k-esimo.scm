; fuentes: ML-3.4, ML-3.5
; Con la definición de k-esimo de la sección 1.8 (el primero es el
; elemento 1), simplificar dos expresiones sin conocer los valores de x,
; y, s ni k: solo con la definición, la regla del if y las leyes de los
; pares. El contexto les da valores para que Verificar pueda comparar.
;;; contexto
; firma: (lista-de a) numero -> a
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))
(define x 'pera)
(define y 'uva)
(define s '(kiwi higo mango lima))
(define k 3)
(define n 3)
;;; clasificar
; La simplificación de (k-esimo (cons x s) k), sabiendo que k > 1. Elegir
; lo que justifica cada paso, o «no vale» si el paso es falso.
; opciones: definición de k-esimo, la hipótesis k > 1, regla del if con condición falsa, regla del if con condición verdadera, ley del car, ley del cdr, no vale
"(k-esimo (cons x s) k) = (if (= k 1) (car (cons x s)) (k-esimo (cdr (cons x s)) (- k 1)))" ; ⇒ definición de k-esimo
; El cuerpo de k-esimo, con (cons x s) en el lugar de l. El argumento se sustituye sin desarrollar: en una demostración se puede.
"(if (= k 1) … …) = (if #f … …)"              ; ⇒ la hipótesis k > 1
; Si k es mayor que 1, (= k 1) vale #f. No se sabe cuánto vale k, pero alcanza con saber eso.
"(if #f (car (cons x s)) (k-esimo (cdr (cons x s)) (- k 1))) = (k-esimo (cdr (cons x s)) (- k 1))" ; ⇒ regla del if con condición falsa
; Queda la alternativa. La consecuencia, (car (cons x s)), se descarta sin calcularla.
"(k-esimo (cdr (cons x s)) (- k 1)) = (k-esimo s (- k 1))" ; ⇒ ley del cdr
; El cdr de (cons x s) es s.
"(k-esimo (cons x s) k) = x"                   ; ⇒ no vale
; Eso vale solo cuando k es 1: es la consecuencia del if, que con k > 1 se descarta.
;;; escribir
; ? La forma simplificada de (k-esimo (cons x s) k), sabiendo que k > 1:
;   una llamada a k-esimo, sin cons.
(k-esimo s (- k 1))
; El k-ésimo de una lista que empieza con x es el (k - 1)-ésimo del resto. Con los valores del contexto, los dos valen higo.
; ? La forma simplificada de (k-esimo (cons x (cons y s)) (+ n 2)),
;   sabiendo que n ≥ 1: una llamada a k-esimo, sin cons.
(k-esimo s n)
; Se aplica dos veces la simplificación de arriba: con k = n + 2, que es mayor que 1, y después con k = n + 1, que también lo es porque n ≥ 1. Con los valores del contexto, mango.
