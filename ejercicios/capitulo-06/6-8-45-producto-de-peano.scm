; fuentes: ML-8.37
; Demostrar las leyes del producto de Peano, el del ejercicio 6-6-10
; escrito sobre los naturales de Scheme: el 1 es neutro, y el producto
; es distributivo respecto de la suma, asociativo y conmutativo. Se usan
; las leyes de la suma de Peano del ejercicio 6-8-35.
;;; contexto
; sucesor y predecesor: los de la sección 6.6, sobre los naturales de Scheme.
; firma: natural -> natural
(define (sucesor n) (+ n 1))
; firma: natural -> natural          precondición: n no es 0
(define (predecesor n) (- n 1))

; suma-de-peano: la suma del ejercicio 6-6-04, recursiva sobre el segundo.
; firma: natural natural -> natural
(define (suma-de-peano m n)
  (if (zero? n)
      m
      (sucesor (suma-de-peano m (predecesor n)))))

; producto-de-peano: el producto del ejercicio 6-6-10, recursivo sobre el
; segundo: m · 0 es 0, y m · n es m + m · (n - 1).
; firma: natural natural -> natural
(define (producto-de-peano m n)
  (if (zero? n)
      0
      (suma-de-peano m (producto-de-peano m (predecesor n)))))

; Los testigos de las filas «escribir».
(define m 4)
(define n 3)
(define k 5)
(define j 2)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; El 1 es neutro por la derecha: (producto-de-peano m 1) = m. Sin
; inducción: solo las definiciones. Elegir lo que justifica cada
; igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-de-peano, definición de producto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-de-peano m 1) = (suma-de-peano m (producto-de-peano m 0))"    ; ⇒ definición de producto-de-peano
; La segunda rama: 1 no es 0, y su predecesor es 0.
"(producto-de-peano m 1) = (suma-de-peano m 1)"                          ; ⇒ no vale
; El segundo argumento de la suma es el producto por 0, no el 1: m + 1 no es m.
"(suma-de-peano m (producto-de-peano m 0)) = (suma-de-peano m 0)"        ; ⇒ definición de producto-de-peano
; La primera rama: el producto por 0 es 0.
"(suma-de-peano m 0) = m"                                                 ; ⇒ definición de suma-de-peano
; La primera rama de la suma.
;;; clasificar
; Lema del cero: (producto-de-peano 0 n) = 0, por inducción sobre n. La
; primera fila es el caso base; en las otras, n no es 0 y la hipótesis
; inductiva es (producto-de-peano 0 (predecesor n)) = 0.
; opciones: definición de suma-de-peano, definición de producto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-de-peano 0 0) = 0"                                             ; ⇒ definición de producto-de-peano
; La primera rama.
"(producto-de-peano 0 n) = (producto-de-peano n 0)"                       ; ⇒ no vale
; Sería la conmutatividad, que todavía no está demostrada: la última tabla la demuestra usando este lema. Usarla aquí es circular.
"(producto-de-peano 0 n) = (suma-de-peano 0 (producto-de-peano 0 (predecesor n)))" ; ⇒ definición de producto-de-peano
; La segunda rama, porque n no es 0.
"(suma-de-peano 0 (producto-de-peano 0 (predecesor n))) = (suma-de-peano 0 0)" ; ⇒ hipótesis inductiva
; El producto de 0 por el predecesor de n es 0, por la hipótesis.
"(suma-de-peano 0 0) = 0"                                                 ; ⇒ definición de suma-de-peano
; La primera rama de la suma.
;;; clasificar
; Distributividad:
;   (producto-de-peano m (suma-de-peano n k))
;     = (suma-de-peano (producto-de-peano m n) (producto-de-peano m k)),
; por inducción sobre k. Las tres primeras filas son el caso base, k = 0;
; en las otras, k no es 0 y la hipótesis inductiva es la propiedad con
; (predecesor k) en lugar de k. «propiedad ya probada» es una ley de la
; suma del ejercicio 6-8-35: (suma-de-peano 0 n) = n,
; (suma-de-peano (sucesor m) n) = (sucesor (suma-de-peano m n)), la
; conmutatividad y la asociatividad.
; opciones: definición de suma-de-peano, definición de producto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-de-peano m (suma-de-peano n 0)) = (producto-de-peano m n)"    ; ⇒ definición de suma-de-peano
; La primera rama: n + 0 es n.
"(producto-de-peano m n) = (suma-de-peano (producto-de-peano m n) 0)"    ; ⇒ definición de suma-de-peano
; La misma rama, de derecha a izquierda.
"(suma-de-peano (producto-de-peano m n) 0) = (suma-de-peano (producto-de-peano m n) (producto-de-peano m 0))" ; ⇒ definición de producto-de-peano
; La primera rama del producto, de derecha a izquierda: el 0 es m · 0.
"(suma-de-peano n k) = (sucesor (suma-de-peano n (predecesor k)))"       ; ⇒ definición de suma-de-peano
; La segunda rama, porque k no es 0.
"(producto-de-peano m (sucesor (suma-de-peano n (predecesor k)))) = (suma-de-peano m (producto-de-peano m (suma-de-peano n (predecesor k))))" ; ⇒ definición de producto-de-peano
; La segunda rama: el sucesor no es 0, y su predecesor es la suma de adentro.
"(suma-de-peano m (producto-de-peano m (suma-de-peano n (predecesor k)))) = (suma-de-peano m (suma-de-peano (producto-de-peano m n) (producto-de-peano m (predecesor k))))" ; ⇒ hipótesis inductiva
; La propiedad para el predecesor de k.
"(producto-de-peano m (suma-de-peano n k)) = (suma-de-peano (producto-de-peano m n) k)" ; ⇒ no vale
; Se perdió el factor m del segundo sumando: con los testigos, 4 · 8 es 32, y 12 + 5 es 17.
"(suma-de-peano m (suma-de-peano (producto-de-peano m n) (producto-de-peano m (predecesor k)))) = (suma-de-peano (producto-de-peano m n) (suma-de-peano m (producto-de-peano m (predecesor k))))" ; ⇒ propiedad ya probada
; La asociatividad y la conmutatividad de la suma (ejercicio 6-8-35): los tres sumandos, reagrupados y con los dos primeros cambiados de lugar.
"(suma-de-peano (producto-de-peano m n) (suma-de-peano m (producto-de-peano m (predecesor k)))) = (suma-de-peano (producto-de-peano m n) (producto-de-peano m k))" ; ⇒ definición de producto-de-peano
; La segunda rama, de derecha a izquierda: m + m · (k - 1) es m · k.
;;; clasificar
; Asociatividad:
;   (producto-de-peano (producto-de-peano m n) k)
;     = (producto-de-peano m (producto-de-peano n k)),
; por inducción sobre k. Las tres primeras filas son el caso base, k = 0;
; en las otras, la hipótesis inductiva es la propiedad con
; (predecesor k). «propiedad ya probada» es la distributividad de la
; tabla anterior.
; opciones: definición de suma-de-peano, definición de producto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-de-peano (producto-de-peano m n) 0) = 0"                      ; ⇒ definición de producto-de-peano
; La primera rama.
"0 = (producto-de-peano m 0)"                                             ; ⇒ definición de producto-de-peano
; La primera rama, de derecha a izquierda.
"(producto-de-peano m 0) = (producto-de-peano m (producto-de-peano n 0))" ; ⇒ definición de producto-de-peano
; El 0 de adentro es n · 0.
"(producto-de-peano (producto-de-peano m n) k) = (suma-de-peano (producto-de-peano m n) (producto-de-peano (producto-de-peano m n) (predecesor k)))" ; ⇒ definición de producto-de-peano
; La segunda rama, con (producto-de-peano m n) como primer argumento.
"(producto-de-peano (producto-de-peano m n) (predecesor k)) = (producto-de-peano m (producto-de-peano n k))" ; ⇒ no vale
; La hipótesis tiene (predecesor k) en los dos lados: (producto-de-peano m (producto-de-peano n (predecesor k))). Con los testigos, 12 · 4 es 48, y 4 · 15 es 60.
"(suma-de-peano (producto-de-peano m n) (producto-de-peano (producto-de-peano m n) (predecesor k))) = (suma-de-peano (producto-de-peano m n) (producto-de-peano m (producto-de-peano n (predecesor k))))" ; ⇒ hipótesis inductiva
; La hipótesis, en el segundo sumando.
"(suma-de-peano (producto-de-peano m n) (producto-de-peano m (producto-de-peano n (predecesor k)))) = (producto-de-peano m (suma-de-peano n (producto-de-peano n (predecesor k))))" ; ⇒ propiedad ya probada
; La distributividad, de derecha a izquierda: m · n + m · x es m · (n + x).
"(producto-de-peano m (suma-de-peano n (producto-de-peano n (predecesor k)))) = (producto-de-peano m (producto-de-peano n k))" ; ⇒ definición de producto-de-peano
; La segunda rama, de derecha a izquierda, adentro: n + n · (k - 1) es n · k.
;;; clasificar
; Lema del sucesor:
;   (producto-de-peano (sucesor j) m)
;     = (suma-de-peano m (producto-de-peano j m)),
; por inducción sobre m. Las tres primeras filas son el caso base,
; m = 0; en las otras, la hipótesis inductiva es la propiedad con
; (predecesor m). «propiedad ya probada» es una ley de la suma del
; ejercicio 6-8-35.
; opciones: definición de suma-de-peano, definición de producto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-de-peano (sucesor j) 0) = 0"                                  ; ⇒ definición de producto-de-peano
; La primera rama.
"(suma-de-peano 0 (producto-de-peano j 0)) = (suma-de-peano 0 0)"        ; ⇒ definición de producto-de-peano
; El producto por 0, adentro.
"(suma-de-peano 0 0) = 0"                                                 ; ⇒ definición de suma-de-peano
; La primera rama de la suma: los dos lados del caso base valen 0.
"(producto-de-peano (sucesor j) m) = (sucesor (producto-de-peano j m))"  ; ⇒ no vale
; (j + 1) · m es j · m + m, no j · m + 1: con los testigos, 12 y 9.
"(producto-de-peano (sucesor j) m) = (suma-de-peano (sucesor j) (producto-de-peano (sucesor j) (predecesor m)))" ; ⇒ definición de producto-de-peano
; La segunda rama, porque m no es 0.
"(suma-de-peano (sucesor j) (producto-de-peano (sucesor j) (predecesor m))) = (suma-de-peano (sucesor j) (suma-de-peano (predecesor m) (producto-de-peano j (predecesor m))))" ; ⇒ hipótesis inductiva
; La propiedad para (predecesor m).
"(suma-de-peano (sucesor j) (suma-de-peano (predecesor m) (producto-de-peano j (predecesor m)))) = (suma-de-peano (sucesor (predecesor m)) (suma-de-peano j (producto-de-peano j (predecesor m))))" ; ⇒ propiedad ya probada
; Las leyes de la suma del ejercicio 6-8-35: el sucesor se pasa de j a (predecesor m), y la asociatividad y la conmutatividad cambian de lugar los dos primeros sumandos.
"(sucesor (predecesor m)) = m"                                            ; ⇒ aritmética
; m no es 0: (m - 1) + 1 es m.
"(suma-de-peano j (producto-de-peano j (predecesor m))) = (producto-de-peano j m)" ; ⇒ definición de producto-de-peano
; La segunda rama, de derecha a izquierda.
;;; clasificar
; Conmutatividad: (producto-de-peano m n) = (producto-de-peano n m), por
; inducción sobre n. Las dos primeras filas son el caso base, n = 0; en
; las otras, la hipótesis inductiva es
;   (producto-de-peano m (predecesor n)) = (producto-de-peano (predecesor n) m).
; «propiedad ya probada» es uno de los dos lemas de este ejercicio.
; opciones: definición de suma-de-peano, definición de producto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-de-peano m 0) = 0"                                             ; ⇒ definición de producto-de-peano
; La primera rama.
"0 = (producto-de-peano 0 m)"                                             ; ⇒ propiedad ya probada
; El lema del cero, de derecha a izquierda. No sale de la definición: el producto recorre el segundo argumento, que aquí es m.
"(producto-de-peano m n) = (producto-de-peano n m)"                       ; ⇒ no vale
; Como paso, es circular: es lo que se quiere demostrar para n.
"(producto-de-peano m n) = (suma-de-peano m (producto-de-peano m (predecesor n)))" ; ⇒ definición de producto-de-peano
; La segunda rama, porque n no es 0.
"(suma-de-peano m (producto-de-peano m (predecesor n))) = (suma-de-peano m (producto-de-peano (predecesor n) m))" ; ⇒ hipótesis inductiva
; Los dos factores, cambiados de lugar para el predecesor de n.
"(suma-de-peano m (producto-de-peano (predecesor n) m)) = (producto-de-peano (sucesor (predecesor n)) m)" ; ⇒ propiedad ya probada
; El lema del sucesor, de derecha a izquierda, con j igual a (predecesor n).
"(producto-de-peano (sucesor (predecesor n)) m) = (producto-de-peano n m)" ; ⇒ aritmética
; n no es 0: (n - 1) + 1 es n.
;;; escribir
; Con los testigos del contexto: m es 4, n es 3, k es 5 y j es 2.
; ? El lado derecho de la distributividad para m, n y k: con suma-de-peano
;   y producto-de-peano.
(suma-de-peano (producto-de-peano m n) (producto-de-peano m k))
; 12 + 20 = 32, que es 4 · (3 + 5). Una respuesta que suma k sin multiplicarlo da 17.
; ? En el paso del lema del sucesor, lo que queda de
;   (producto-de-peano (sucesor j) m) después de aplicar la definición y
;   la hipótesis inductiva, con suma-de-peano y producto-de-peano.
(suma-de-peano (sucesor j) (suma-de-peano (predecesor m) (producto-de-peano j (predecesor m))))
; 3 + (3 + 2 · 3) = 12, que es 3 · 4. La hipótesis se aplica con (predecesor m): con m, el resultado tendría un m de más, 3 + (4 + 8) = 15.
; ? El producto (producto-de-peano 1 n), escrito sin producto-de-peano:
;   la conmutatividad y el neutro por la derecha dicen cuánto vale.
n
; (producto-de-peano 1 n) es (producto-de-peano n 1) por la conmutatividad, y eso es n por la primera tabla: el 1 también es neutro por la izquierda. Con el testigo, 3.
;;; predecir
; Las leyes, comprobadas en muchos casos: la conmutatividad con los dos
; factores de 0 a 12, y la asociatividad y la distributividad con los
; tres de 0 a 5.
(vale-hasta? (lambda (a)
               (vale-hasta? (lambda (b)
                              (= (producto-de-peano a b) (producto-de-peano b a)))
                            12))
             12) ; ⇒ #t
; 169 pares, y ninguno falla; la demostración de las tablas vale para todos los naturales.
(vale-hasta? (lambda (a)
               (vale-hasta? (lambda (b)
                              (vale-hasta? (lambda (c)
                                             (= (producto-de-peano (producto-de-peano a b) c)
                                                (producto-de-peano a (producto-de-peano b c))))
                                           5))
                            5))
             5) ; ⇒ #t
; 216 ternas. La asociatividad necesitó la distributividad, que necesitó las leyes de la suma: cada demostración se apoya en las anteriores.
(vale-hasta? (lambda (a)
               (vale-hasta? (lambda (b)
                              (vale-hasta? (lambda (c)
                                             (= (producto-de-peano a (suma-de-peano b c))
                                                (suma-de-peano (producto-de-peano a b)
                                                               (producto-de-peano a c))))
                                           5))
                            5))
             5) ; ⇒ #t
; Otras 216 ternas. Que coincidan no demuestra nada sobre a = 6; lo demuestra la inducción.
