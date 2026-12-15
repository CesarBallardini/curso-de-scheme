; fuentes: ML-4.16, ML-4.19
; Demostrar, por inducción sobre la lista a: que (subconjunto? a b) es
; preguntar si la diferencia de a y b es vacía; que dos conjuntos con los
; mismos elementos son iguales; que el cardinal de la unión más el de la
; intersección es la suma de los cardinales; y que las tres definiciones
; de subconjunto del ejercicio 3-8-17 dan lo mismo.
;;; contexto
; pertenece?, subconjunto?, conjuntos-iguales?, interseccion, union y
; cardinal, de la sección 3.8; diferencia, del ejercicio 3-8-05 (la que
; recurre sobre el primero); subconjunto-por-interseccion? y
; subconjunto-por-union?, del ejercicio 3-8-17.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) -> natural
(define (cardinal s)
  (length s))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-por-interseccion? a b)
  (= (length (interseccion a b)) (length a)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-por-union? a b)
  (= (length (union a b)) (length b)))

; Los testigos de las filas «escribir»: en el paso, a es (cons x r).
(define x 3)
(define r '(5 1))
(define a (cons x r))
(define b '(1 3 7))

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
; A. Estar incluido es que la diferencia sea vacía:
; (subconjunto? a b) = (null? (diferencia a b)), por inducción sobre a,
; para todo b. En el paso, a es (cons x r), con la hipótesis inductiva
; (subconjunto? r b) = (null? (diferencia r b)), y dos casos: si x
; pertenece a b o no.
; opciones: definición de pertenece?, definición de subconjunto?, definición de conjuntos-iguales?, definición de interseccion, definición de union, definición de cardinal, definición de diferencia, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subconjunto? '() b) = #t"                                                ; ⇒ definición de subconjunto?
; El caso base: la vacía está incluida en todo conjunto.
"#t = (null? (diferencia '() b))"                                          ; ⇒ definición de diferencia
; La diferencia de la vacía es la vacía.
"Si x pertenece a b: (subconjunto? (cons x r) b) = (subconjunto? r b)"     ; ⇒ definición de subconjunto?
; La segunda cláusula: x está, y se sigue con el resto.
"Si x pertenece a b: (subconjunto? r b) = (null? (diferencia r b))"        ; ⇒ hipótesis inductiva
; La pregunta sobre el resto.
"Si x pertenece a b: (null? (diferencia r b)) = (null? (diferencia (cons x r) b))" ; ⇒ definición de diferencia
; De derecha a izquierda: la diferencia descarta x, que está en b.
"Si x no pertenece a b: (subconjunto? (cons x r) b) = (subconjunto? r b)"  ; ⇒ no vale
; Si x no está en b, la respuesta ya es #f, mire lo que mire el resto: con r = (1) y b = (1 7), el lado izquierdo da #f y el derecho #t.
"Si x no pertenece a b: (subconjunto? (cons x r) b) = #f"                  ; ⇒ definición de subconjunto?
; La tercera cláusula.
"Si x no pertenece a b: #f = (null? (cons x (diferencia r b)))"            ; ⇒ definición de null?
; Un cons nunca es vacío.
"Si x no pertenece a b: (null? (cons x (diferencia r b))) = (null? (diferencia (cons x r) b))" ; ⇒ definición de diferencia
; De derecha a izquierda: la diferencia conserva x, que no está en b.
;;; clasificar
; B. Dos conjuntos con los mismos elementos son iguales: si, para todo y,
; (pertenece? y s) = (pertenece? y t), entonces (conjuntos-iguales? s t)
; es #t. Se usa la pertenencia a una diferencia del ejercicio 6-8-26:
; (pertenece? y (diferencia s t)) = (and (pertenece? y s) (not (pertenece? y t))).
; opciones: definición de pertenece?, definición de subconjunto?, definición de conjuntos-iguales?, definición de interseccion, definición de union, definición de cardinal, definición de diferencia, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"Si s y t tienen los mismos elementos: (pertenece? y (diferencia s t)) = #f, para todo y" ; ⇒ propiedad ya probada
; Por la pertenencia a una diferencia: y tendría que estar en s y no en t, y los dos dan la misma respuesta.
"Si ningún y pertenece a la lista l: (null? l) = #t"                       ; ⇒ definición de pertenece?
; Si l fuera un cons, su car le pertenecería: (pertenece? (car l) l) es #t por la segunda cláusula.
"Si s y t tienen los mismos elementos: (subconjunto? s t) = #t"            ; ⇒ propiedad ya probada
; La parte A: (subconjunto? s t) es (null? (diferencia s t)), y la diferencia es vacía por las dos filas de arriba. Igual con t y s.
"Si s y t tienen los mismos elementos: (conjuntos-iguales? s t) = (and (subconjunto? s t) (subconjunto? t s))" ; ⇒ definición de conjuntos-iguales?
; Las dos inclusiones, que valen #t.
"Si s y t tienen los mismos elementos: (equal? s t) = #t"                  ; ⇒ no vale
; Pueden estar en otro orden: (3 1) y (1 3) tienen los mismos elementos y no son equal?.
;;; clasificar
; C. El cardinal de la unión más el de la intersección es la suma de los
; cardinales: (+ (cardinal (union a b)) (cardinal (interseccion a b))) =
; (+ (cardinal a) (cardinal b)), por inducción sobre a, para todo b. La
; hipótesis inductiva es la misma igualdad con r en el lugar de a. Se
; abrevia U = (cardinal (union r b)) e I = (cardinal (interseccion r b)).
; opciones: definición de pertenece?, definición de subconjunto?, definición de conjuntos-iguales?, definición de interseccion, definición de union, definición de cardinal, definición de diferencia, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(+ (cardinal (union '() b)) (cardinal (interseccion '() b))) = (+ (cardinal b) 0)" ; ⇒ definición de union
; El caso base: la unión con la vacía es b, y la intersección es vacía (las dos definiciones, en el mismo renglón).
"(+ (cardinal b) 0) = (+ (cardinal '()) (cardinal b))"                     ; ⇒ aritmética
; El cardinal de la vacía es 0, y la suma conmuta.
"Si x pertenece a b: (cardinal (union (cons x r) b)) = U"                  ; ⇒ definición de union
; x ya lo pone b: la unión es la del resto.
"Si x pertenece a b: (cardinal (interseccion (cons x r) b)) = (+ 1 I)"     ; ⇒ definición de interseccion
; x está en los dos: la intersección lo pone delante de la del resto, y el cardinal, que es length, cuenta uno más.
"Si x no pertenece a b: (cardinal (union (cons x r) b)) = (+ 1 U)"         ; ⇒ definición de union
; x no está en b: la unión lo pone delante.
"Si x no pertenece a b: (cardinal (interseccion (cons x r) b)) = (+ 1 I)"  ; ⇒ no vale
; Si x no está en b, no está en la intersección: es I. Con r = (5 1) y b = (1 7), la intersección de (3 5 1) es (1), de cardinal 1, y no 2.
"(+ U I) = (+ (cardinal r) (cardinal b))"                                  ; ⇒ hipótesis inductiva
; En los dos casos, el 1 está una sola vez, en la unión o en la intersección, y queda U + I + 1.
"(+ 1 (+ (cardinal r) (cardinal b))) = (+ (cardinal (cons x r)) (cardinal b))" ; ⇒ definición de cardinal
; El cardinal de (cons x r) es el largo de r más 1.
;;; clasificar
; D. Las tres definiciones de subconjunto del ejercicio 3-8-17 dan lo
; mismo. Primero, por inducción sobre a,
; (subconjunto-por-interseccion? a b) = (subconjunto? a b), usando que la
; intersección nunca es más larga que a:
; (length (interseccion a b)) ≤ (length a), que se demuestra por inducción
; igual que C. Después, la de la unión, sin inducción.
; opciones: definición de pertenece?, definición de subconjunto?, definición de conjuntos-iguales?, definición de interseccion, definición de union, definición de cardinal, definición de diferencia, definición de null?, definición de subconjunto-por-interseccion?, definición de subconjunto-por-union?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subconjunto-por-interseccion? '() b) = (= 0 0)"                          ; ⇒ definición de interseccion
; El caso base: la intersección de la vacía es vacía (y la definición de subconjunto-por-interseccion?, en el mismo renglón).
"Si x pertenece a b: (subconjunto-por-interseccion? (cons x r) b) = (= (+ 1 (length (interseccion r b))) (+ 1 (length r)))" ; ⇒ definición de interseccion
; x pasa a la intersección: uno más en los dos lados.
"(= (+ 1 (length (interseccion r b))) (+ 1 (length r))) = (subconjunto-por-interseccion? r b)" ; ⇒ aritmética
; Restar 1 de los dos lados no cambia la comparación.
"Si x pertenece a b: (subconjunto-por-interseccion? r b) = (subconjunto? (cons x r) b)" ; ⇒ hipótesis inductiva
; La hipótesis da (subconjunto? r b), que es (subconjunto? (cons x r) b) porque x está en b.
"Si x no pertenece a b: (subconjunto-por-interseccion? (cons x r) b) = (= (length (interseccion r b)) (+ 1 (length r)))" ; ⇒ definición de interseccion
; x no pasa a la intersección.
"Si x no pertenece a b: (= (length (interseccion r b)) (+ 1 (length r))) = (subconjunto-por-interseccion? r b)" ; ⇒ no vale
; El 1 está de un solo lado: no se puede quitar. Con r = (1) y b = (1 7), el lado izquierdo da #f y el derecho #t.
"Si x no pertenece a b: (= (length (interseccion r b)) (+ 1 (length r))) = #f" ; ⇒ propiedad ya probada
; La intersección de r no es más larga que r, así que nunca llega a (length r) + 1.
"(subconjunto-por-union? a b) = (subconjunto-por-interseccion? a b)"       ; ⇒ propiedad ya probada
; La parte C: el largo de la unión más el de la intersección es el de a más el de b. Entonces el de la unión es el de b exactamente cuando el de la intersección es el de a.
;;; escribir
; Con los testigos del contexto: x es 3, r es (5 1), a es (3 5 1) y b es
; (1 3 7).
; ? En el paso de A, con x en b, lo que queda de (subconjunto? (cons x r) b)
;   después de aplicar la hipótesis inductiva, escrito con null? y
;   diferencia.
(null? (diferencia r b))
; La diferencia de (5 1) y (1 3 7) es (5): no es vacía, #f, la misma respuesta que (subconjunto? r b), porque 5 no está en b.
; ? El cardinal de la unión de a y b, escrito con los cardinales de a, de
;   b y de su intersección, sin union.
(- (+ (cardinal a) (cardinal b)) (cardinal (interseccion a b)))
; 3 + 3 − 2 = 4: la unión es (5 1 3 7). Sin restar la intersección, 6: los elementos comunes se contarían dos veces.
; ? En la tabla D, con x en b, el largo de (interseccion (cons x r) b),
;   escrito con el largo de la intersección del resto.
(+ 1 (length (interseccion r b)))
; x pasa a la intersección: 1 + 1 = 2, porque la intersección de (5 1) y (1 3 7) es (1). Sin el 1 da 1, como si x no estuviera en b.
;;; predecir
; Las propiedades en 100 pares de conjuntos al azar con elementos de 0 a
; 5; además, con (union s t), que siempre incluye a s, para tener muchos
; casos en que la inclusión vale.
(define (conjunto-de l)
  (if (null? l)
      '()
      (let ((resto (conjunto-de (cdr l))))
        (if (pertenece? (car l) resto)
            resto
            (cons (car l) resto)))))
(define (chicos listas)
  (map (lambda (l) (conjunto-de (map (lambda (k) (remainder k 6)) l))) listas))
(define ss (chicos (listas-al-azar 100 381)))
(define ts (chicos (listas-al-azar 100 382)))
(define (cumple? s t)
  (and (eq? (subconjunto? s t) (null? (diferencia s t)))
       (= (+ (cardinal (union s t)) (cardinal (interseccion s t)))
          (+ (cardinal s) (cardinal t)))
       (eq? (subconjunto? s t) (subconjunto-por-interseccion? s t))
       (eq? (subconjunto? s t) (subconjunto-por-union? s t))))
(equal? (map cumple? ss ts) (map (lambda (s) #t) ss))                      ; ⇒ #t
; Las propiedades A, C y D en 100 pares; la mayoría no está incluido en el otro.
(equal? (map (lambda (s t) (cumple? s (union s t))) ss ts)
        (map (lambda (s) #t) ss))                                          ; ⇒ #t
; Los mismos 100 pares con la inclusión verdadera. Las tablas demuestran las propiedades para todos los pares.
