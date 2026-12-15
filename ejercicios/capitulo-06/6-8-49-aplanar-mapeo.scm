; fuentes: C311-a12-B1
; Demostrar, por inducción sobre la lista l, que para todas las
; funciones f y g que devuelven listas
;   (mapeo-aplanado g (mapeo-aplanado f l))
;     = (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) l):
; aplanar después de mapear es asociativo. Primero, un lema: mapeo-aplanado
; distribuye sobre la concatenación.
;;; contexto
; mapeo-aplanado, de la sección 5.2: aplicar f a cada elemento y
; concatenar las listas que salen.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; Los testigos: f y g devuelven listas; g descarta los pares. En el paso
; del teorema, l es (cons x r); en el del lema, a es (cons y s).
; firma: numero -> (lista-de numero)
(define (f n)
  (list n (* 10 n)))

; firma: numero -> (lista-de numero)
(define (g n)
  (if (odd? n) (list n n) '()))

(define x 3)
(define r '(1 2))
(define y 5)
(define s '(6))
(define b '(7 8))

; listas-al-azar, del ejemplo 6-8-listas, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))
;;; clasificar
; Lema: para todas las listas a y b,
;   (mapeo-aplanado g (append a b))
;     = (append (mapeo-aplanado g a) (mapeo-aplanado g b)),
; por inducción sobre a. append con dos listas es concatenada de la
; sección 3.3, y «propiedad ya probada» es una ley de la concatenación
; del ejercicio 6-8-09: '() es neutro, y es asociativa,
;   (append (append u v) w) = (append u (append v w)).
; Las dos primeras filas son el caso base, a = '(); en las otras, a es
; (cons y s), con la hipótesis inductiva para s. Elegir lo que justifica
; cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de mapeo-aplanado, definición de append, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(mapeo-aplanado g (append '() b)) = (mapeo-aplanado g b)"             ; ⇒ definición de append
; La concatenación con la vacía al principio es la segunda lista.
"(mapeo-aplanado g b) = (append '() (mapeo-aplanado g b))"             ; ⇒ definición de append
; La misma ecuación, de derecha a izquierda; y '() es (mapeo-aplanado g '()), por la primera rama de mapeo-aplanado.
"(mapeo-aplanado g (append (cons y s) b)) = (mapeo-aplanado g (cons y (append s b)))" ; ⇒ definición de append
; La segunda rama de la concatenación.
"(mapeo-aplanado g (cons y (append s b))) = (append (g y) (mapeo-aplanado g (append s b)))" ; ⇒ definición de mapeo-aplanado
; La segunda rama: g del primero, concatenado con el resto.
"(append (g y) (mapeo-aplanado g (append s b))) = (append (g y) (append (mapeo-aplanado g s) (mapeo-aplanado g b)))" ; ⇒ hipótesis inductiva
; El lema para s.
"(append (g y) (append (mapeo-aplanado g s) (mapeo-aplanado g b))) = (append (append (mapeo-aplanado g s) (g y)) (mapeo-aplanado g b))" ; ⇒ no vale
; Cambia de orden (g y) y lo que viene de s: la concatenación no es conmutativa. Con y = 5 y s = (7), un lado empieza con 5 y el otro con 7.
"(append (g y) (append (mapeo-aplanado g s) (mapeo-aplanado g b))) = (append (append (g y) (mapeo-aplanado g s)) (mapeo-aplanado g b))" ; ⇒ propiedad ya probada
; La asociatividad de la concatenación (6-8-09), de derecha a izquierda.
"(append (append (g y) (mapeo-aplanado g s)) (mapeo-aplanado g b)) = (append (mapeo-aplanado g (cons y s)) (mapeo-aplanado g b))" ; ⇒ definición de mapeo-aplanado
; La segunda rama, de derecha a izquierda, en la primera lista.
;;; clasificar
; El teorema. Las dos primeras filas son el caso base, l = '(); en las
; otras, l es (cons x r), y la hipótesis inductiva es
;   (mapeo-aplanado g (mapeo-aplanado f r))
;     = (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) r).
; «propiedad ya probada» es el lema de la tabla anterior. Elegir lo que
; justifica cada igualdad, o «no vale».
; opciones: definición de mapeo-aplanado, definición de append, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(mapeo-aplanado g (mapeo-aplanado f '())) = (mapeo-aplanado g '())"   ; ⇒ definición de mapeo-aplanado
; La primera rama, adentro; y (mapeo-aplanado g '()) es '(), otra vez por la primera rama.
"'() = (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) '())"     ; ⇒ definición de mapeo-aplanado
; La primera rama, de derecha a izquierda, con la otra función.
"(mapeo-aplanado g (mapeo-aplanado f (cons x r))) = (mapeo-aplanado g (append (f x) (mapeo-aplanado f r)))" ; ⇒ definición de mapeo-aplanado
; La segunda rama, adentro.
"(mapeo-aplanado g (append (f x) (mapeo-aplanado f r))) = (append (mapeo-aplanado g (f x)) (mapeo-aplanado g (mapeo-aplanado f r)))" ; ⇒ propiedad ya probada
; El lema, con a igual a (f x) y b igual a (mapeo-aplanado f r).
"(mapeo-aplanado g (append (f x) (mapeo-aplanado f r))) = (append (g x) (mapeo-aplanado g (mapeo-aplanado f r)))" ; ⇒ no vale
; g se aplica a cada elemento de (f x), no a x: en general (mapeo-aplanado g (f x)) no es (g x). Con una f que lleve n a (n n), la imagen de x por g aparece dos veces de un lado y una del otro.
"(append (mapeo-aplanado g (f x)) (mapeo-aplanado g (mapeo-aplanado f r))) = (append (mapeo-aplanado g (f x)) (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) r))" ; ⇒ hipótesis inductiva
; El teorema para el resto r.
"(append (mapeo-aplanado g (f x)) (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) r)) = (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) (cons x r))" ; ⇒ definición de mapeo-aplanado
; La segunda rama, de derecha a izquierda: la función aplicada a x es (mapeo-aplanado g (f x)), poniendo x en el lugar de y.
;;; escribir
; Con los testigos del contexto: f lleva n a (n 10n), g lleva un impar n a
; (n n) y un par a (); x es 3, r es (1 2), y es 5, s es (6) y b es (7 8).
; ? Lo que queda de (mapeo-aplanado g (append (f x) (mapeo-aplanado f r)))
;   después de aplicar el lema.
(append (mapeo-aplanado g (f x)) (mapeo-aplanado g (mapeo-aplanado f r)))
; (f 3) es (3 30), y g deja (3 3); (mapeo-aplanado f r) es (1 10 2 20), y g deja (1 1). El resultado es (3 3 1 1).
; ? El lado izquierdo del lema para a = (cons y s), con los testigos:
;   escribirlo con mapeo-aplanado, append, y, s y b.
(mapeo-aplanado g (append (cons y s) b))
; (5 6 7 8) pasa por g: (5 5 7 7). El 6 y el 8 son pares, y g los descarta.
; ? La función del lado derecho del teorema, aplicada a 7.
((lambda (y) (mapeo-aplanado g (f y))) 7)
; (f 7) es (7 70), y g deja (7 7): el 70 es par. Una respuesta con (g (f 7)) aplica g a una lista, y da un error.
;;; predecir
; Los dos lados del teorema, en 200 listas al azar.
(define listas (listas-al-azar 200 49))
(equal? (map (lambda (l) (mapeo-aplanado g (mapeo-aplanado f l))) listas)
        (map (lambda (l) (mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) l)) listas)) ; ⇒ #t
; Coinciden en las 200 listas, con estas f y g; las tablas lo demuestran para todas las listas y todas las funciones que devuelven listas.
