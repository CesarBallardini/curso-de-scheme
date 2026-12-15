; fuentes: ML-6.64, ML-6.72, ML-6.73, ML-6.74
; Demostrar, para todos los datos, por ecuaciones y sin inducción: las
; leyes de selección y de reconstrucción del registro de empleados de la
; sección 4.1, y las identidades del producto directo con la composición y
; con la construcción de la sección 5.5. Dos funciones son iguales si dan
; lo mismo con cada argumento.
;;; contexto
; El empleado de la sección 4.1 (ejemplo 4-1-registros y ejercicio
; 4-1-40).
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-nombre e)
  (cadr e))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; componer y construccion, de la sección 5.5; producto-directo,
; par-diagonal y construccion-de-dos, del ejercicio 5-5-17. Un par es una
; lista de dos elementos.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a -> c) (b -> d) -> ((lista a b) -> (lista c d))
(define (producto-directo f g)
  (construccion (componer f car) (componer g cadr)))

; firma: a -> (lista a a)
(define (par-diagonal x)
  (list x x))

; firma: (a -> b) (a -> c) -> (a -> (lista b c))
(define (construccion-de-dos f g)
  (componer (producto-directo f g) par-diagonal))

; Dos funciones para los testigos.
; firma: numero -> numero
(define (doble n)
  (* 2 n))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; Los testigos de las filas «escribir».
(define n "Rita")
(define a "Sosa")
(define t 3100)
(define h 96)
(define u -3)
(define v 4)

; numeros-al-azar, de la sección 3.7, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))
;;; clasificar
; La ley de selección (ejercicio 4-1-40, ML-6.64): para todos los campos
; n, a, t y h, cada selector aplicado a (crea-empleado n a t h) da su campo.
; Las filas hacen el nombre y las horas; el apellido y la tarifa son
; iguales. «Propiedad ya probada» son las leyes de los pares de la sección
; 2.7: (car (cons x y)) es x y (cdr (cons x y)) es y; una lista es un cons
; de su primero y su resto.
; opciones: definición de crea-empleado, definición de empleado-nombre, definición de empleado-horas, definición de componer, definición de construccion, definición de producto-directo, definición de par-diagonal, definición de construccion-de-dos, propiedad ya probada, aritmética, no vale
"(empleado-nombre (crea-empleado n a t h)) = (cadr (crea-empleado n a t h))" ; ⇒ definición de empleado-nombre
; El cuerpo del selector.
"(cadr (crea-empleado n a t h)) = (cadr (list 'empleado n a t h))"          ; ⇒ definición de crea-empleado
; El cuerpo del constructor.
"(cadr (list 'empleado n a t h)) = n"                                       ; ⇒ propiedad ya probada
; cadr es el car del cdr: el cdr saca la etiqueta, y el car da n.
"(cadr (list 'empleado n a t h)) = 'empleado"                               ; ⇒ no vale
; Eso es el car: la etiqueta. El cadr es el segundo elemento.
"(empleado-horas (crea-empleado n a t h)) = (car (cddddr (crea-empleado n a t h)))" ; ⇒ definición de empleado-horas
; El cuerpo del selector.
"(car (cddddr (crea-empleado n a t h))) = (car (cddddr (list 'empleado n a t h)))" ; ⇒ definición de crea-empleado
; El cuerpo del constructor.
"(car (cddddr (list 'empleado n a t h))) = h"                               ; ⇒ propiedad ya probada
; Cuatro cdr sacan la etiqueta, n, a y t; queda (h), y su car es h.
;;; clasificar
; La ley de reconstrucción (ejercicio 4-1-40, ML-6.64): para todo empleado
; e, es decir, todo valor armado con crea-empleado, e = (crea-empleado n a t h)
; para algunos campos, y entonces
;   (crea-empleado (empleado-nombre e) (empleado-apellido e) (empleado-tarifa e) (empleado-horas e)) = e.
; «Propiedad ya probada» incluye la ley de selección de la tabla anterior.
; opciones: definición de crea-empleado, definición de empleado-nombre, definición de empleado-horas, definición de componer, definición de construccion, definición de producto-directo, definición de par-diagonal, definición de construccion-de-dos, propiedad ya probada, aritmética, no vale
"(crea-empleado (empleado-nombre e) (empleado-apellido e) (empleado-tarifa e) (empleado-horas e)) = (crea-empleado n a t h)" ; ⇒ propiedad ya probada
; Con e = (crea-empleado n a t h), la ley de selección, cuatro veces: cada selector da su campo.
"(crea-empleado n a t h) = e"                                               ; ⇒ propiedad ya probada
; Es cómo se eligieron n, a, t y h: los campos con que se armó e.
"(crea-empleado (empleado-nombre e) (empleado-apellido e) (empleado-tarifa e) (empleado-horas e)) = e, para toda lista e" ; ⇒ no vale
; Solo para los empleados: con (empleado "Rita" "Sosa" 3100 96 extra), la reconstrucción pierde el sexto elemento, como mostró el ejercicio 4-1-40.
"((construccion empleado-nombre empleado-apellido empleado-tarifa empleado-horas) (crea-empleado n a t h)) = (list (empleado-nombre (crea-empleado n a t h)) (empleado-apellido (crea-empleado n a t h)) (empleado-tarifa (crea-empleado n a t h)) (empleado-horas (crea-empleado n a t h)))" ; ⇒ definición de construccion
; La construcción de los cuatro selectores aplica cada uno al empleado y junta los resultados.
"(list (empleado-nombre (crea-empleado n a t h)) (empleado-apellido (crea-empleado n a t h)) (empleado-tarifa (crea-empleado n a t h)) (empleado-horas (crea-empleado n a t h))) = (list n a t h)" ; ⇒ propiedad ya probada
; La ley de selección, cuatro veces. Es la forma de MacLennan: la construcción de los selectores, después del constructor, da los campos tal como entraron.
;;; clasificar
; El producto directo de dos composiciones (ML-6.72, ejercicio 5-5-17):
;   (componer (producto-directo f1 f2) (producto-directo g1 g2))
;   = (producto-directo (componer f1 g1) (componer f2 g2)),
; aplicadas a cualquier par (list u v). Las cuatro primeras filas valen
; para todas las f, g, u y v: son la ecuación del producto directo.
; opciones: definición de crea-empleado, definición de empleado-nombre, definición de empleado-horas, definición de componer, definición de construccion, definición de producto-directo, definición de par-diagonal, definición de construccion-de-dos, propiedad ya probada, aritmética, no vale
"((producto-directo f g) (list u v)) = ((construccion (componer f car) (componer g cadr)) (list u v))" ; ⇒ definición de producto-directo
; El cuerpo de producto-directo.
"((construccion (componer f car) (componer g cadr)) (list u v)) = (list ((componer f car) (list u v)) ((componer g cadr) (list u v)))" ; ⇒ definición de construccion
; La construcción aplica cada función al argumento, y junta los resultados en una lista.
"(list ((componer f car) (list u v)) ((componer g cadr) (list u v))) = (list (f (car (list u v))) (g (cadr (list u v))))" ; ⇒ definición de componer
; ((componer f car) p) es (f (car p)).
"(list (f (car (list u v))) (g (cadr (list u v)))) = (list (f u) (g v))"    ; ⇒ propiedad ya probada
; Las leyes de los pares: el car de (list u v) es u, y su cadr, v.
"((componer (producto-directo f1 f2) (producto-directo g1 g2)) (list u v)) = ((producto-directo f1 f2) ((producto-directo g1 g2) (list u v)))" ; ⇒ definición de componer
; Primero se aplica la de la derecha.
"((producto-directo f1 f2) ((producto-directo g1 g2) (list u v))) = ((producto-directo f1 f2) (list (g1 u) (g2 v)))" ; ⇒ propiedad ya probada
; La ecuación del producto directo, con g1, g2, u y v.
"((producto-directo f1 f2) (list (g1 u) (g2 v))) = (list (f1 (g1 u)) (f2 (g2 v)))" ; ⇒ propiedad ya probada
; Otra vez, con f1, f2, (g1 u) y (g2 v).
"((producto-directo f1 f2) (list (g1 u) (g2 v))) = (list (f1 (g2 v)) (f2 (g1 u)))" ; ⇒ no vale
; Cada función se queda en su lado: f1 recibe lo que dio g1, y f2 lo que dio g2.
"(list (f1 (g1 u)) (f2 (g2 v))) = (list ((componer f1 g1) u) ((componer f2 g2) v))" ; ⇒ definición de componer
; De derecha a izquierda.
"(list ((componer f1 g1) u) ((componer f2 g2) v)) = ((producto-directo (componer f1 g1) (componer f2 g2)) (list u v))" ; ⇒ propiedad ya probada
; La ecuación del producto directo, de derecha a izquierda, con las dos composiciones.
;;; clasificar
; El producto directo después de una construcción (ML-6.73):
;   (componer (producto-directo f1 f2) (construccion-de-dos g1 g2))
;   = (construccion-de-dos (componer f1 g1) (componer f2 g2)),
; aplicadas a cualquier x. Las cuatro primeras filas valen para todas las
; f, g y x. «Propiedad ya probada» incluye la ecuación del producto directo
; de la tabla anterior.
; opciones: definición de crea-empleado, definición de empleado-nombre, definición de empleado-horas, definición de componer, definición de construccion, definición de producto-directo, definición de par-diagonal, definición de construccion-de-dos, propiedad ya probada, aritmética, no vale
"((construccion-de-dos f g) x) = ((componer (producto-directo f g) par-diagonal) x)" ; ⇒ definición de construccion-de-dos
; El cuerpo de construccion-de-dos.
"((componer (producto-directo f g) par-diagonal) x) = ((producto-directo f g) (par-diagonal x))" ; ⇒ definición de componer
; Primero se aplica par-diagonal.
"((producto-directo f g) (par-diagonal x)) = ((producto-directo f g) (list x x))" ; ⇒ definición de par-diagonal
; x, dos veces.
"((producto-directo f g) (list x x)) = (list (f x) (g x))"                  ; ⇒ propiedad ya probada
; La ecuación del producto directo, con u = v = x.
"((componer (producto-directo f1 f2) (construccion-de-dos g1 g2)) x) = ((producto-directo f1 f2) ((construccion-de-dos g1 g2) x))" ; ⇒ definición de componer
; Primero se aplica la construcción.
"((producto-directo f1 f2) ((construccion-de-dos g1 g2) x)) = ((producto-directo f1 f2) (list (g1 x) (g2 x)))" ; ⇒ propiedad ya probada
; Las primeras filas de esta tabla, con g1 y g2.
"((producto-directo f1 f2) (list (g1 x) (g2 x))) = (list (f1 (g1 x)) (f2 (g2 x)))" ; ⇒ propiedad ya probada
; La ecuación del producto directo.
"((producto-directo f1 f2) (list (g1 x) (g2 x))) = (list (f1 (g1 x)) (f1 (g2 x)))" ; ⇒ no vale
; La segunda componente pasa por f2, no por f1.
"(list (f1 (g1 x)) (f2 (g2 x))) = (list ((componer f1 g1) x) ((componer f2 g2) x))" ; ⇒ definición de componer
; De derecha a izquierda.
"(list ((componer f1 g1) x) ((componer f2 g2) x)) = ((construccion-de-dos (componer f1 g1) (componer f2 g2)) x)" ; ⇒ propiedad ya probada
; Las primeras filas de esta tabla, de derecha a izquierda, con las dos composiciones.
;;; clasificar
; Izquierda y derecha del producto directo (ML-6.74): con un par p,
;   (car ((producto-directo f g) p)) = (f (car p))
;   (cadr ((producto-directo f g) p)) = (g (cadr p)).
; En Scheme, los argumentos se evalúan antes de la llamada (sección 6.1).
; Para cada expresión, elegir cuándo termina sin error, con p = (list u v).
; opciones: f termina con u y g termina con v, solo f termina con u, solo g termina con v
(car ((producto-directo f g) p))                                            ; ⇒ f termina con u y g termina con v
; El producto directo arma el par entero antes de que car tome el primero.
(f (car p))                                                                 ; ⇒ solo f termina con u
; g ni se llama.
(cadr ((producto-directo f g) p))                                           ; ⇒ f termina con u y g termina con v
; Otra vez el par entero.
(g (cadr p))                                                                ; ⇒ solo g termina con v
; f ni se llama.
;;; predecir
; Un lado definido y el otro no: el producto directo de abs y de sucesor,
; con un par cuyo segundo elemento no es un número.
(define raro (list -3 'cuatro))
(abs (car raro))                                       ; ⇒ 3
; Solo se aplica abs al -3.
(car ((producto-directo abs sucesor) raro))            ; ⇒ error
; El producto directo también suma 1 a cuatro, que es un símbolo: error, aunque car no lo use.
;;; escribir
; Con los testigos del contexto: n es "Rita", a es "Sosa", t es 3100, h es
; 96, u es -3 y v es 4; doble y sucesor son las del contexto.
; ? Lo que queda de (empleado-horas (crea-empleado n a t h)) después de
;   aplicar las definiciones de empleado-horas y crea-empleado, con car,
;   cddddr y list.
(car (cddddr (list 'empleado n a t h)))
; 96. Con cdddr en lugar de cddddr da la tarifa, 3100.
; ? ((producto-directo doble sucesor) (list u v)), sin producto-directo, con
;   list.
(list (doble u) (sucesor v))
; (-6 5). Cruzar las funciones da (-2 8).
; ? ((componer (producto-directo doble sucesor) (producto-directo sucesor doble)) (list u v)),
;   con un solo producto-directo y dos componer.
((producto-directo (componer doble sucesor) (componer sucesor doble)) (list u v))
; (-4 9): el doble del sucesor de -3, y el sucesor del doble de 4. Con (componer sucesor doble) a la izquierda da (-5 10).
;;; predecir
; Las leyes en 200 empleados y 200 pares al azar.
(define primeros (car (numeros-al-azar 200 100 31)))
(define segundos (car (numeros-al-azar 200 100 13)))
(define empleados
  (map (lambda (j k) (crea-empleado (number->string j) (number->string k) (* 10 j) k))
       primeros segundos))
(equal? (map (lambda (e)
               (crea-empleado (empleado-nombre e) (empleado-apellido e)
                              (empleado-tarifa e) (empleado-horas e)))
             empleados)
        empleados) ; ⇒ #t
; La reconstrucción, en 200 empleados.
(define pares (map list primeros segundos))
(equal? (map (componer (producto-directo doble sucesor) (producto-directo sucesor doble)) pares)
        (map (producto-directo (componer doble sucesor) (componer sucesor doble)) pares)) ; ⇒ #t
; ML-6.72, en 200 pares.
(equal? (map (componer (producto-directo doble sucesor) (construccion-de-dos sucesor doble)) primeros)
        (map (construccion-de-dos (componer doble sucesor) (componer sucesor doble)) primeros)) ; ⇒ #t
; ML-6.73, en 200 números. Ninguna falla; las demuestran las tablas, para todos los datos.
