; fuentes: ML-6.103, ML-6.105
; Demostrar, por razonamiento ecuacional y sin inducción, identidades
; entre funciones hechas con constante, identidad, componer,
; construccion y las secciones. Dos funciones son iguales si dan lo
; mismo con cualquier argumento z: cada demostración aplica los dos
; lados a z.
;;; contexto
; constante e identidad, de la sección 5.7; componer y construccion, de
; la sección 5.5; seccion-izquierda y seccion-derecha, de la sección 5.3.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; Los testigos de las filas «escribir»: dos constantes, un argumento, una
; función y una operación que no es conmutativa.
(define j 4)
(define k 7)
(define z 5)
; firma: numero -> numero
(define (f n)
  (+ (* 3 n) 1))
(define op -)
;;; clasificar
; A. Componer con una constante a la derecha: para toda función f que
; termina y todo valor k, (componer f (constante k)) es
; (constante (f k)). Se aplican los dos lados a un z cualquiera.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de componer, definición de constante, definición de identidad, definición de construccion, definición de seccion-izquierda, definición de seccion-derecha, definición de apply, propiedad ya probada, aritmética, no vale
"((componer f (constante k)) z) = (f ((constante k) z))"                   ; ⇒ definición de componer
; componer aplica primero la de la derecha, (constante k), y al resultado la de la izquierda, f.
"((componer f (constante k)) z) = ((constante k) (f z))"                   ; ⇒ no vale
; El orden está dado vuelta: la que se aplica primero es la de la derecha. Con los testigos, el lado izquierdo vale 22 y el derecho 7.
"(f ((constante k) z)) = (f k)"                                            ; ⇒ definición de constante
; (constante k) da k reciba lo que reciba: el z no importa.
"(f k) = ((constante (f k)) z)"                                            ; ⇒ definición de constante
; La misma definición, de derecha a izquierda, con (f k) en el lugar de k. Como los dos lados dan (f k) con todo z, las dos funciones son iguales.
;;; clasificar
; B. Tres consecuencias de A, y una constante a la izquierda. A se usa
; como propiedad ya probada, con otra función en el lugar de f.
; opciones: definición de componer, definición de constante, definición de identidad, definición de construccion, definición de seccion-izquierda, definición de seccion-derecha, definición de apply, propiedad ya probada, aritmética, no vale
"(componer (constante j) (constante k)) = (constante ((constante j) k))"  ; ⇒ propiedad ya probada
; La parte A, con (constante j) en el lugar de f.
"(constante ((constante j) k)) = (constante j)"                            ; ⇒ definición de constante
; (constante j) aplicada a k da j: componer dos constantes da la de la izquierda.
"(componer identidad (constante k)) = (constante (identidad k))"           ; ⇒ propiedad ya probada
; La parte A, con identidad en el lugar de f.
"(constante (identidad k)) = (constante k)"                                ; ⇒ definición de identidad
; La identidad devuelve k tal como llegó.
"(componer (seccion-izquierda op j) (constante k)) = (constante ((seccion-izquierda op j) k))" ; ⇒ propiedad ya probada
; La parte A, con la sección en el lugar de f.
"(constante ((seccion-izquierda op j) k)) = (constante (op j k))"          ; ⇒ definición de seccion-izquierda
; La sección fija el primer argumento de op en j, y k ocupa el segundo: con los testigos, (constante -3), porque 4 − 7 es −3.
"((componer (constante k) f) z) = ((constante k) (f z))"                   ; ⇒ definición de componer
; Ahora la constante está a la izquierda: se aplica después de f.
"((constante k) (f z)) = k"                                                ; ⇒ definición de constante
; Da k sin mirar (f z). Pero Scheme evalúa (f z) antes de llamar a la constante: la igualdad vale solo si (f z) termina sin error (sección 5.7). Con f total, (componer (constante k) f) es (constante k).
"(componer (constante k) f) = (constante (f k))"                           ; ⇒ no vale
; La parte A habla de la constante a la derecha, no a la izquierda. Con los testigos, el lado izquierdo da 7 y el derecho 22.
;;; clasificar
; C. La construcción de dos constantes es una constante: para todos j y
; k, (construccion (constante j) (constante k)) es
; (constante (list j k)). Se aplican los dos lados a un z cualquiera.
; opciones: definición de componer, definición de constante, definición de identidad, definición de construccion, definición de seccion-izquierda, definición de seccion-derecha, definición de apply, propiedad ya probada, aritmética, no vale
"((construccion (constante j) (constante k)) z) = (list ((constante j) z) ((constante k) z))" ; ⇒ definición de construccion
; La construcción aplica cada función al mismo argumento, con map, y junta los resultados en una lista, en el orden de las funciones.
"((construccion (constante j) (constante k)) z) = (list (constante j) (constante k))" ; ⇒ no vale
; Falta aplicar las funciones a z: la construcción no devuelve sus funciones, sino lo que dan.
"(list ((constante j) z) ((constante k) z)) = (list j k)"                  ; ⇒ definición de constante
; Cada constante da su valor, sin mirar z.
"(list j k) = ((constante (list j k)) z)"                                  ; ⇒ definición de constante
; De derecha a izquierda, con la lista (j k) como valor constante.
"(componer f (construccion (constante j) (constante k))) = (constante (f (list j k)))" ; ⇒ propiedad ya probada
; Primero C, que cambia la construcción por (constante (list j k)), y después A, con (list j k) en el lugar de k: es la última identidad de MacLennan, f compuesta con una construcción de constantes.
;;; clasificar
; D. Componer con la construcción de una constante y la identidad es fijar
; el primer argumento: con g = (seccion-izquierda apply op), que aplica op
; a los dos elementos de una lista, (componer g (construccion (constante k)
; identidad)) es (seccion-izquierda op k). Se aplican los dos lados a z.
; opciones: definición de componer, definición de constante, definición de identidad, definición de construccion, definición de seccion-izquierda, definición de seccion-derecha, definición de apply, propiedad ya probada, aritmética, no vale
"((componer (seccion-izquierda apply op) (construccion (constante k) identidad)) z) = ((seccion-izquierda apply op) ((construccion (constante k) identidad) z))" ; ⇒ definición de componer
; Primero la construcción, después la sección.
"((construccion (constante k) identidad) z) = (list ((constante k) z) (identidad z))" ; ⇒ definición de construccion
; Las dos funciones, aplicadas a z, en ese orden.
"(list ((constante k) z) (identidad z)) = (list k (identidad z))"          ; ⇒ definición de constante
; La primera da k.
"(list k (identidad z)) = (list k z)"                                      ; ⇒ definición de identidad
; La segunda devuelve z.
"((seccion-izquierda apply op) (list k z)) = (apply op (list k z))"        ; ⇒ definición de seccion-izquierda
; La sección fija apply en el primer lugar y op en el segundo; la lista llega como tercer argumento de apply.
"(apply op (list k z)) = (op k z)"                                         ; ⇒ definición de apply
; apply llama a op con los elementos de la lista como argumentos (sección 5.3).
"(op k z) = ((seccion-derecha op k) z)"                                    ; ⇒ no vale
; seccion-derecha fija el segundo argumento: ((seccion-derecha op k) z) es (op z k). Con op = -, 7 − 5 = 2 y 5 − 7 = −2.
"(op k z) = ((seccion-izquierda op k) z)"                                  ; ⇒ definición de seccion-izquierda
; De derecha a izquierda: la sección izquierda pone k en el primer lugar y z en el segundo.
;;; escribir
; Con los testigos del contexto: j es 4, k es 7, z es 5, f suma 1 al
; triple, y op es la resta.
; ? El valor de ((componer f (constante k)) z), escrito sin componer ni
;   constante.
(f k)
; La parte A: f recibe k, no z. Vale 22. (f z), el orden dado vuelta, da 16.
; ? El valor de ((construccion (constante j) identidad (constante k)) z),
;   escrito con list y sin las funciones de la construcción.
(list j z k)
; Una componente por función, en su orden: (4 5 7). Una respuesta que pone las constantes juntas, (list j k z), da (4 7 5).
; ? La otra identidad de MacLennan: el valor de
;   ((componer (seccion-izquierda apply op) (construccion identidad (constante k))) z),
;   escrito con una sola llamada a op.
(op z k)
; Ahora la constante es la segunda componente: queda fijo el segundo argumento, y la composición es (seccion-derecha op k). Vale 5 − 7 = −2; (op k z), la respuesta de la parte D, da 2.
;;; predecir
; Los dos lados de A y de D, comparados en muchos argumentos: las
; funciones no se comparan con equal?, sus valores sí.
(define numeros '(0 1 2 3 5 8 13 21 -4 -9 1/2 2/3 100))
(equal? (map (componer f (constante k)) numeros)
        (map (constante (f k)) numeros))                                   ; ⇒ #t
; Coinciden en trece argumentos. El #t no demuestra nada sobre el argumento catorce: lo demuestra la tabla A, que vale para cualquier z.
(equal? (map (componer (seccion-izquierda apply op)
                       (construccion (constante k) identidad))
             numeros)
        (map (seccion-izquierda op k) numeros))                            ; ⇒ #t
; Lo mismo para D. Comprobar con muchos argumentos es la manera de buscar un error antes de demostrar; la demostración es la que vale para todos.
