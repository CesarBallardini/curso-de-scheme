; fuentes: ML-5.6
; Una tupla de n componentes es una lista de largo n. Demostrar, por
; inducción sobre n, que para todas las tuplas de n componentes
;   (iguales? (list x1 x2 … xn) (list y1 y2 … yn))
;   = (and (eqv? x1 y1) (eqv? x2 y2) … (eqv? xn yn)):
; dos tuplas son iguales si y solo si lo son componente a componente.
;;; contexto
; iguales?, de la sección 3.6 (ejercicio 3-6-03).
; firma: (lista-de atomo) (lista-de atomo) -> booleano
(define (iguales? l1 l2)
  (cond ((and (null? l1) (null? l2)) #t)
        ((or (null? l1) (null? l2)) #f)
        ((eqv? (car l1) (car l2)) (iguales? (cdr l1) (cdr l2)))
        (else #f)))

; Los testigos de las filas «escribir»: dos tuplas de 4 componentes.
(define u '(3 mate 7 sol))
(define v '(3 mate 8 sol))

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
; Las partes de la demostración. Elegir qué es cada afirmación.
; opciones: caso base, hipótesis inductiva, lo que prueba el paso, conclusión
"(iguales? '() '()) = (and)"                                                           ; ⇒ caso base
; Las tuplas de 0 componentes: una sola, la lista vacía, y la conjunción de ninguna comparación.
"(iguales? (list x2 … xn) (list y2 … yn)) = (and (eqv? x2 y2) … (eqv? xn yn))"         ; ⇒ hipótesis inductiva
; La propiedad para las tuplas de n - 1 componentes, los restos: se supone, para usarla en el paso.
"(iguales? (list x1 x2 … xn) (list y1 y2 … yn)) = (and (eqv? x1 y1) (eqv? x2 y2) … (eqv? xn yn))" ; ⇒ lo que prueba el paso
; La propiedad para n componentes, con n mayor que 0.
"Para todo natural n y todas las tuplas de n componentes, iguales? da lo mismo que la conjunción de las comparaciones." ; ⇒ conclusión
; Con el caso base y el paso, vale para 0, 1, 2… componentes.
;;; clasificar
; El caso base, n = 0. Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de iguales?, definición de and, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(iguales? '() '()) = #t"                                                               ; ⇒ definición de iguales?
; La primera cláusula del cond: las dos listas están vacías.
"#t = (and)"                                                                            ; ⇒ definición de and
; Un and sin operandos vale #t (R5RS 4.2.1): la conjunción de ninguna condición es verdadera, como la suma de ningún número es 0.
"(and) = #f"                                                                            ; ⇒ no vale
; Es el error de pensar que «ninguna comparación» es falso. Con #f, la propiedad fallaría en las tuplas vacías, que son iguales.
;;; clasificar
; El paso: n mayor que 0, la primera tupla es (cons x1 r) y la segunda
; (cons y1 q), con r = (list x2 … xn) y q = (list y2 … yn), de n - 1
; componentes. La hipótesis inductiva:
;   (iguales? r q) = (and (eqv? x2 y2) … (eqv? xn yn)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de iguales?, definición de and, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(iguales? (cons x1 r) (cons y1 q)) = (if (eqv? x1 y1) (iguales? r q) #f)"              ; ⇒ definición de iguales?
; Ninguna de las dos está vacía: las dos primeras cláusulas fallan, y las otras dos son este if.
"(iguales? (cons x1 r) (cons y1 q)) = (and (eqv? x1 y1) (eqv? r q))"                    ; ⇒ no vale
; Los restos no se comparan con eqv?: dos listas armadas por separado no son eqv? aunque tengan los mismos elementos. Con u y una copia de u, el lado izquierdo da #t y el derecho #f.
"(if (eqv? x1 y1) (iguales? r q) #f) = (and (eqv? x1 y1) (iguales? r q))"               ; ⇒ definición de and
; (and a b) es (if a b #f) (R5RS 7.3): si la primera es falsa, el and da #f sin mirar la segunda.
"(and (eqv? x1 y1) (iguales? r q)) = (or (eqv? x1 y1) (iguales? r q))"                  ; ⇒ no vale
; Con or, dos tuplas que solo comparten la primera componente serían iguales.
"(and (eqv? x1 y1) (iguales? r q)) = (and (eqv? x1 y1) (and (eqv? x2 y2) … (eqv? xn yn)))" ; ⇒ hipótesis inductiva
; La llamada sobre los restos, de n - 1 componentes, reemplazada por lo que la hipótesis dice que vale.
"(and (eqv? x1 y1) (and (eqv? x2 y2) … (eqv? xn yn))) = (and (eqv? x1 y1) (eqv? x2 y2) … (eqv? xn yn))" ; ⇒ definición de and
; Un and anidado a la derecha es un solo and con todas las condiciones (R5RS 7.3: (and a b …) es (if a (and b …) #f)).
;;; escribir
; Con los testigos del contexto: u es (3 mate 7 sol) y v es (3 mate 8 sol).
; ? El lado derecho de la propiedad para u y v: la conjunción de las
;   cuatro comparaciones, con and, eqv? y list-ref.
(and (eqv? (list-ref u 0) (list-ref v 0))
     (eqv? (list-ref u 1) (list-ref v 1))
     (eqv? (list-ref u 2) (list-ref v 2))
     (eqv? (list-ref u 3) (list-ref v 3)))
; Vale #f, como (iguales? u v): la tercera comparación, 7 con 8, es falsa.
; ? La posición, contando desde 0, de la componente que hace falsa la
;   conjunción.
2
; La de 7 y 8. iguales? recorre las tuplas en el mismo orden y se detiene ahí, como el and.
; ? Lo que queda de (iguales? u v) después de aplicar la definición de
;   iguales? una vez, con car y cdr.
(if (eqv? (car u) (car v)) (iguales? (cdr u) (cdr v)) #f)
; La primera fila del paso, con los testigos: las dos empiezan con 3, y queda (iguales? '(mate 7 sol) '(mate 8 sol)), que vale #f.
;;; predecir
; La propiedad en 200 pares de tuplas al azar del mismo largo: cada
; segunda tupla cambia por 0 las componentes de 90 en adelante. La
; conjunción se escribe comparando la lista de las comparaciones con una
; lista de #t del mismo largo.
(define primeras (listas-al-azar 200 24))
(define segundas (map (lambda (l) (map (lambda (k) (if (< k 90) k 0)) l)) primeras))
(equal? (map iguales? primeras segundas)
        (map (lambda (l1 l2) (equal? (map eqv? l1 l2) (map (lambda (k) #t) l1)))
             primeras segundas)) ; ⇒ #t
; Coinciden en los 200 pares, con tuplas iguales y distintas, de 0 a 7 componentes; pero 200 pares no son todos. Lo demuestran las tablas, para cualquier n.
