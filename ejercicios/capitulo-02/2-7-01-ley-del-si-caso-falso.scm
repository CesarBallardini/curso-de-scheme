; fuentes: ML-2.1
; La ley del if, (f (if c a b)) = (if c (f a) (f b)), ya está probada
; cuando c es verdadero. Falta el caso en que c es falso. Primero, la prueba
; con letras; después, la misma prueba con un procedimiento y unos valores.
;;; contexto
; firma: numero -> numero
(define (triple x)
  (* 3 x))
;;; clasificar
; La prueba con letras, en el caso en que c vale #f. Cada fila es un paso:
; elegir lo que lo justifica, o «no vale» si el paso es falso.
; opciones: el caso supuesto, regla del if con condición falsa, regla del if con condición verdadera, definición de f, no vale
"(f (if c a b)) = (f (if #f a b))"             ; ⇒ el caso supuesto
; En este caso c vale #f, y un nombre se puede reemplazar por su valor en cualquier lugar: iguales por iguales.
"(f (if #f a b)) = (f b)"                      ; ⇒ regla del if con condición falsa
; El if de adentro tiene la condición #f: vale su alternativa, b. El paso se da dentro de la llamada a f, sin aplicar f.
"(if c (f a) (f b)) = (if #f (f a) (f b))"     ; ⇒ el caso supuesto
; El mismo reemplazo, en el lado derecho.
"(if #f (f a) (f b)) = (f b)"                  ; ⇒ regla del if con condición falsa
; Este if también tiene la condición #f. Los dos lados llegaron a (f b): la ley vale también en este caso.
"(if #f (f a) (f b)) = (f a)"                  ; ⇒ no vale
; Con #f, el if vale la alternativa, no la consecuencia.
"(f (if #f a b)) = (if #f a (f b))"            ; ⇒ no vale
; La f no se puede meter en una sola rama: el lado izquierdo aplica f a lo que valga el if, sea a o b.
;;; clasificar
; La misma prueba con f = triple, c = (> 2 5), a = 4 y b = 10.
; opciones: una primitiva, regla del if con condición falsa, regla del if con condición verdadera, definición de triple, no vale
"(triple (if (> 2 5) 4 10)) = (triple (if #f 4 10))" ; ⇒ una primitiva
; (> 2 5) es una combinación de una primitiva con valores: vale #f. Es la regla 3 de la sección 2.6.
"(triple (if #f 4 10)) = (triple 10)"          ; ⇒ regla del if con condición falsa
; La alternativa del if, 10.
"(triple 10) = (* 3 10)"                        ; ⇒ definición de triple
; El cuerpo de triple, con 10 en el lugar de x.
"(* 3 10) = 30"                                 ; ⇒ una primitiva
; La multiplicación.
"(if (> 2 5) (triple 4) (triple 10)) = (if #f (triple 4) (triple 10))" ; ⇒ una primitiva
; El lado derecho empieza igual: la condición.
"(if #f (triple 4) (triple 10)) = (triple 10)" ; ⇒ regla del if con condición falsa
; Desde aquí, el lado derecho sigue los mismos pasos que el izquierdo: los dos valen 30.
"(if #f (triple 4) (triple 10)) = 12"          ; ⇒ no vale
; 12 es (triple 4), la rama que el if descarta.
;;; escribir
; ? El lado derecho de la ley para f = triple, c = (> 2 5), a = 4 y
;   b = 10, sin simplificar nada.
(if (> 2 5) (triple 4) (triple 10))
; Se escribe el if con f aplicada en cada rama. Verificar compara solo el valor, 30: cualquier expresión que valga 30 pasa.
;;; predecir
; Los dos lados de la ley, con esos valores.
(triple (if (> 2 5) 4 10))                     ; ⇒ 30
; La condición es falsa, el if vale 10 y su triple es 30.
(if (> 2 5) (triple 4) (triple 10))            ; ⇒ 30
; El mismo valor, como dice la ley.
(triple (if (< 2 5) 4 10))                     ; ⇒ 12
; Con la condición verdadera, el caso del ejemplo: el triple de 4.
