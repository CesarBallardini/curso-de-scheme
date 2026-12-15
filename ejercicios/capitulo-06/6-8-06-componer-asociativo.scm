; fuentes: ML-6.45, ML-6.62, ML-6.63
; Demostrar, sin inducción, con las definiciones de componer y construccion
; de la sección 5.5, que para todas las funciones f, g y h de un argumento:
; A. (componer f (componer g h)) = (componer (componer f g) h);
; B. (componer (construccion f g) h)
;      = (construccion (componer f h) (componer g h));
; C. (componer car (construccion f g)) = f y
;    (componer cadr (construccion f g)) = g.
; Dos funciones son iguales si dan lo mismo con cada argumento a.
;;; contexto
; componer y construccion, del ejemplo 5-5-a-nivel-de-funciones.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; Los testigos de las filas «escribir»: tres funciones y un argumento.
; firma: numero -> numero
(define (f x) (* 3 x))
; firma: numero -> numero
(define (g x) (+ x 5))
; firma: numero -> numero
(define (h x) (- x))
(define a 2)

; numeros-al-azar, de la sección 3.7, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))
;;; clasificar
; A. La composición es asociativa. Los dos lados, aplicados al mismo
; argumento a, llegan a la misma expresión.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de componer, definición de construccion, definición de map, definición de car, definición de cadr, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"((componer f (componer g h)) a) = (f ((componer g h) a))" ; ⇒ definición de componer
; La lambda de componer, aplicada a a: f después de (componer g h).
"(f ((componer g h) a)) = (f (g (h a)))"                  ; ⇒ definición de componer
; Otra vez, para la composición de adentro.
"((componer (componer f g) h) a) = ((componer f g) (h a))" ; ⇒ definición de componer
; El otro lado: (componer f g) después de h.
"((componer f g) (h a)) = (f (g (h a)))"                  ; ⇒ definición de componer
; La composición de afuera, aplicada a (h a). Los dos lados llegan a (f (g (h a))).
"((componer f g) (h a)) = (g (f (h a)))"                  ; ⇒ no vale
; El orden se invirtió: componer aplica primero la de la derecha. Con los testigos, 9 de un lado y −1 del otro.
"(componer f g) = (componer g f)"                         ; ⇒ no vale
; Componer es asociativa, pero no conmutativa: con a = 2, f después de g da 21, y g después de f, 11.
;;; clasificar
; B. Componer una construcción después de h es aplicar h primero en cada
; componente. Los dos lados, aplicados al mismo argumento a.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de componer, definición de construccion, definición de map, definición de car, definición de cadr, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"((componer (construccion f g) h) a) = ((construccion f g) (h a))" ; ⇒ definición de componer
; La construcción después de h.
"((construccion f g) (h a)) = (map (lambda (k) (k (h a))) (list f g))" ; ⇒ definición de construccion
; fs es la lista (f g); la variable de la lambda se llama k para no confundirla con la f de la prueba.
"(map (lambda (k) (k (h a))) (list f g)) = (list (f (h a)) (g (h a)))" ; ⇒ definición de map
; map aplica la lambda a cada función de la lista, en orden.
"((construccion (componer f h) (componer g h)) a) = (list ((componer f h) a) ((componer g h) a))" ; ⇒ definición de construccion
; El otro lado, con la construcción y map en un solo paso.
"(list ((componer f h) a) ((componer g h) a)) = (list (f (h a)) (g (h a)))" ; ⇒ definición de componer
; Cada composición, aplicada a a. Los dos lados llegan a la misma lista.
"((componer (construccion f g) h) a) = (list (h (f a)) (h (g a)))" ; ⇒ no vale
; Del lado derecho, h se aplica después de f y de g, no antes: es la construcción de (componer h f) y (componer h g), otra función. Con los testigos, (−6 3) de un lado y (−6 −7) del otro.
;;; clasificar
; C. car y cadr recuperan las componentes de una construcción de dos
; funciones. Aplicadas a a.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de componer, definición de construccion, definición de map, definición de car, definición de cadr, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"((componer car (construccion f g)) a) = (car ((construccion f g) a))" ; ⇒ definición de componer
; car después de la construcción.
"(car ((construccion f g) a)) = (car (list (f a) (g a)))" ; ⇒ definición de construccion
; Con la de map en el mismo paso, como en B.
"(car (list (f a) (g a))) = (f a)"                        ; ⇒ definición de car
; El car de una lista es su primer elemento: la ley del car de la sección 2.7.
"(cadr (list (f a) (g a))) = (g a)"                       ; ⇒ definición de cadr
; cadr es el car del cdr: el segundo elemento.
"(cdr (list (f a) (g a))) = (g a)"                        ; ⇒ no vale
; El cdr es la lista (g a), de un elemento, no el elemento: con los testigos, (7) y 7.
;;; escribir
; Con los testigos del contexto: f triplica, g suma 5, h cambia el signo y
; a es 2.
; ? ((componer f (componer g h)) a), sin componer: con f, g y h aplicadas.
(f (g (h a)))
; Primero h: −2; después g: 3; después f: 9. Una respuesta con el orden al revés, (h (g (f a))), da −11.
; ? ((componer (construccion f g) h) a), sin componer ni construccion: una
;   lista hecha con list.
(list (f (h a)) (g (h a)))
; h se aplica primero, una vez por componente: (−6 3). La respuesta (list (h (f a)) (h (g a))) da (−6 −7).
; ? ((componer cadr (construccion f g)) a), con una sola de las tres
;   funciones aplicada a a.
(g a)
; 7. La respuesta (f a), 6, es la de car.
;;; predecir
; Las tres leyes, con 40 números al azar y todas las combinaciones de
; cinco funciones: cada lado, aplicado a cada número con map.
(define numeros (car (numeros-al-azar 40 100 5)))
(define funciones (list f g h abs (lambda (x) (* x x))))
(equal? (map (lambda (f1) (map (lambda (f2) (map (lambda (f3) (map (componer f1 (componer f2 f3)) numeros)) funciones)) funciones)) funciones)
        (map (lambda (f1) (map (lambda (f2) (map (lambda (f3) (map (componer (componer f1 f2) f3) numeros)) funciones)) funciones)) funciones)) ; ⇒ #t
; A: 125 ternas de funciones, cada una en 40 números.
(equal? (map (lambda (f1) (map (lambda (f2) (map (lambda (f3) (map (componer (construccion f1 f2) f3) numeros)) funciones)) funciones)) funciones)
        (map (lambda (f1) (map (lambda (f2) (map (lambda (f3) (map (construccion (componer f1 f3) (componer f2 f3)) numeros)) funciones)) funciones)) funciones)) ; ⇒ #t
; B, en las mismas ternas.
(equal? (map (lambda (f1) (map (lambda (f2) (list (map (componer car (construccion f1 f2)) numeros) (map (componer cadr (construccion f1 f2)) numeros))) funciones)) funciones)
        (map (lambda (f1) (map (lambda (f2) (list (map f1 numeros) (map f2 numeros))) funciones)) funciones)) ; ⇒ #t
; C, en todos los pares. Cinco funciones y 40 números son pocos: la demostración vale para cualquier función y cualquier argumento, sin probar ninguno.
