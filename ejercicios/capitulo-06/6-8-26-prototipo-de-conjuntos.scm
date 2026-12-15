; fuentes: ML-4-ej5, ML-4.33, ML-4.34, ML-4.35, ML-4.36
; Demostrar que el prototipo de los conjuntos de la sección 3.8 cumple su
; contrato, las ecuaciones que dicen qué hace cada operación sin mirar las
; listas: el cardinal, la pertenencia a una intersección y a una
; diferencia, y el subconjunto. El enunciado muestra el modelo, la
; pertenencia a una unión.
;;; contexto
; El prototipo de los conjuntos como listas sin repetidos, de la sección
; 3.8 (ejercicio 3-8-16).
(define conjunto-vacio '())

; firma: a (conjunto-de a) -> booleano
(define (pertenece? x s)
  (cond ((null? s) #f)
        ((equal? (car s) x) #t)
        (else (pertenece? x (cdr s)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; Sin repetidos, el cardinal es el largo.
; firma: (conjunto-de a) -> natural
(define (cardinal s)
  (length s))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (if (null? a)
      b
      (agregado (car a) (union (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (or (null? a)
      (and (pertenece? (car a) b)
           (subconjunto? (cdr a) b))))

; Los testigos de las filas «escribir»: en los pasos, a es (cons z r).
(define z 3)
(define r '(6 1))
(define a (cons z r))
(define b '(6 2 3))
(define y 6)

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
; El cardinal (ML-4.33). El contrato:
;   (cardinal '()) = 0
;   (cardinal (agregado x s)) = (cardinal s), si x pertenece a s
;   (cardinal (agregado x s)) = (+ 1 (cardinal s)), si x no pertenece a s.
; Sin inducción: un caso por ecuación.
; opciones: definición de pertenece?, definición de agregado, definición de cardinal, definición de length, definición de interseccion, definición de diferencia, definición de subconjunto?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cardinal '()) = (length '())"                                            ; ⇒ definición de cardinal
; El cuerpo de cardinal.
"(length '()) = 0"                                                          ; ⇒ definición de length
; La lista vacía tiene largo 0 (R5RS 6.3.2; es la primera ecuación de largo, de la sección 3.1).
"Si x pertenece a s: (cardinal (agregado x s)) = (cardinal s)"             ; ⇒ definición de agregado
; La primera rama del if: el conjunto queda igual.
"Si x pertenece a s: (cardinal (agregado x s)) = (+ 1 (cardinal s))"       ; ⇒ no vale
; Agregar un elemento que ya está no cambia el conjunto: es lo que la representación sin repetidos cuida. Con la de agregado-con-repetidos de la sección 3.8 sí sumaría 1, y por eso allí el cardinal no es el largo.
"Si x no pertenece a s: (cardinal (agregado x s)) = (cardinal (cons x s))" ; ⇒ definición de agregado
; La segunda rama del if.
"(cardinal (cons x s)) = (length (cons x s))"                               ; ⇒ definición de cardinal
; El cuerpo de cardinal.
"(length (cons x s)) = (+ 1 (length s))"                                    ; ⇒ definición de length
; La segunda ecuación del largo.
"(+ 1 (length s)) = (+ 1 (cardinal s))"                                     ; ⇒ definición de cardinal
; El cuerpo de cardinal, leído de derecha a izquierda.
;;; clasificar
; La intersección (ML-4.34). El contrato, para todo y:
;   (pertenece? y (interseccion a b)) = (and (pertenece? y a) (pertenece? y b)).
; Por inducción sobre a, como la recursión de interseccion. MacLennan hace
; el caso base y el paso cuando el primero de a no pertenece a b (la
; solución lo muestra); aquí, el caso base y el paso que falta: a es
; (cons z r), z pertenece a b, y la hipótesis inductiva es
;   (pertenece? y (interseccion r b)) = (and (pertenece? y r) (pertenece? y b)).
; «Aritmética» incluye las leyes de los booleanos.
; opciones: definición de pertenece?, definición de agregado, definición de cardinal, definición de length, definición de interseccion, definición de diferencia, definición de subconjunto?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (interseccion '() b)) = (pertenece? y '())"                 ; ⇒ definición de interseccion
; La primera cláusula del cond.
"(pertenece? y '()) = (and (pertenece? y '()) (pertenece? y b))"            ; ⇒ aritmética
; Las dos son #f: (and #f c) es #f, cualquiera sea c.
"(pertenece? y (interseccion (cons z r) b)) = (pertenece? y (cons z (interseccion r b)))" ; ⇒ definición de interseccion
; La segunda cláusula del cond, porque z pertenece a b.
"(pertenece? y (interseccion (cons z r) b)) = (pertenece? y (interseccion r b))" ; ⇒ no vale
; Es la tercera cláusula, la del caso que hizo MacLennan: aquí z pertenece a b y se queda en la intersección.
"(pertenece? y (cons z (interseccion r b))) = (or (equal? z y) (pertenece? y (interseccion r b)))" ; ⇒ definición de pertenece?
; Las dos últimas cláusulas del cond de pertenece?, escritas con or.
"(or (equal? z y) (pertenece? y (interseccion r b))) = (or (equal? z y) (and (pertenece? y r) (pertenece? y b)))" ; ⇒ hipótesis inductiva
; La pertenencia a la intersección del resto.
"(and (pertenece? y (cons z r)) (pertenece? y b)) = (and (or (equal? z y) (pertenece? y r)) (pertenece? y b))" ; ⇒ definición de pertenece?
; Ahora desde el lado derecho del contrato.
"(and (or (equal? z y) (pertenece? y r)) (pertenece? y b)) = (or (and (equal? z y) (pertenece? y b)) (and (pertenece? y r) (pertenece? y b)))" ; ⇒ aritmética
; La distributiva del and sobre el or.
"(or (and (equal? z y) (pertenece? y b)) (and (pertenece? y r) (pertenece? y b))) = (or (equal? z y) (and (pertenece? y r) (pertenece? y b)))" ; ⇒ aritmética
; Como z pertenece a b, si y es z también pertenece: (and (equal? z y) (pertenece? y b)) es (equal? z y). Los dos lados llegaron a lo mismo.
;;; clasificar
; La diferencia (ML-4.35). El contrato, para todo y:
;   (pertenece? y (diferencia a b)) = (and (pertenece? y a) (not (pertenece? y b))).
; Por inducción sobre a. En el paso, a es (cons z r), con la hipótesis
;   (pertenece? y (diferencia r b)) = (and (pertenece? y r) (not (pertenece? y b))),
; y dos casos, según z pertenezca a b. El lado derecho del contrato, en
; los dos casos, es
;   (or (and (equal? z y) (not (pertenece? y b))) (and (pertenece? y r) (not (pertenece? y b)))).
; opciones: definición de pertenece?, definición de agregado, definición de cardinal, definición de length, definición de interseccion, definición de diferencia, definición de subconjunto?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (diferencia '() b)) = (pertenece? y '())"                   ; ⇒ definición de diferencia
; La primera cláusula del cond; como en la intersección, los dos lados son #f.
"Si z pertenece a b: (pertenece? y (diferencia (cons z r) b)) = (pertenece? y (diferencia r b))" ; ⇒ definición de diferencia
; La segunda cláusula: z se descarta.
"Si z pertenece a b: (pertenece? y (diferencia r b)) = (and (pertenece? y r) (not (pertenece? y b)))" ; ⇒ hipótesis inductiva
; La pertenencia a la diferencia del resto.
"Si z pertenece a b: (and (equal? z y) (not (pertenece? y b))) = #f"       ; ⇒ aritmética
; Si y es z, pertenece a b y el not da #f; si no, la primera condición es #f. El lado derecho se reduce a su segundo and.
"Si z no pertenece a b: (pertenece? y (diferencia (cons z r) b)) = (pertenece? y (cons z (diferencia r b)))" ; ⇒ definición de diferencia
; La tercera cláusula: z se queda.
"Si z no pertenece a b: (pertenece? y (cons z (diferencia r b))) = (or (equal? z y) (pertenece? y (diferencia r b)))" ; ⇒ definición de pertenece?
; pertenece? sobre un cons, con or.
"Si z no pertenece a b: (or (equal? z y) (pertenece? y (diferencia r b))) = (or (equal? z y) (pertenece? y r))" ; ⇒ no vale
; La hipótesis da (and (pertenece? y r) (not (pertenece? y b))), no (pertenece? y r): se perdió la condición de no estar en b. Con y = 6, r = (6 1) y b = (6 2 3), el lado izquierdo es #f y el derecho #t.
"Si z no pertenece a b: (or (equal? z y) (pertenece? y (diferencia r b))) = (or (equal? z y) (and (pertenece? y r) (not (pertenece? y b))))" ; ⇒ hipótesis inductiva
; La pertenencia a la diferencia del resto.
"Si z no pertenece a b: (and (equal? z y) (not (pertenece? y b))) = (equal? z y)" ; ⇒ aritmética
; Si y es z, no pertenece a b, y el not da #t. Los dos lados llegaron a lo mismo.
;;; clasificar
; El subconjunto (ML-4.36). El contrato:
;   (subconjunto? '() t) = #t
;   (subconjunto? (agregado x s) t) = (and (pertenece? x t) (subconjunto? s t)).
; Un caso por rama del if de agregado. «Propiedad ya probada» es un lema
; que la solución demuestra por inducción sobre s: si x pertenece a s y s
; es subconjunto de t, x pertenece a t.
; opciones: definición de pertenece?, definición de agregado, definición de cardinal, definición de length, definición de interseccion, definición de diferencia, definición de subconjunto?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subconjunto? '() t) = #t"                                                 ; ⇒ definición de subconjunto?
; El or: (null? '()) es #t.
"Si x no pertenece a s: (subconjunto? (agregado x s) t) = (subconjunto? (cons x s) t)" ; ⇒ definición de agregado
; La segunda rama del if.
"(subconjunto? (cons x s) t) = (and (pertenece? x t) (subconjunto? s t))"   ; ⇒ definición de subconjunto?
; (null? (cons x s)) es #f, y queda el and.
"Si x pertenece a s: (subconjunto? (agregado x s) t) = (subconjunto? s t)" ; ⇒ definición de agregado
; La primera rama del if.
"Si x pertenece a s: (subconjunto? s t) = (and (pertenece? x t) (subconjunto? s t))" ; ⇒ propiedad ya probada
; El lema: si s está incluido en t, también x, que está en s. Si (subconjunto? s t) es #f, los dos lados son #f.
"Si x pertenece a s: (subconjunto? s t) = (pertenece? x t)"                 ; ⇒ no vale
; Que x esté en t no alcanza: con x = 6, s = (6 1) y t = (6 2 3), el lado izquierdo es #f y el derecho #t.
;;; escribir
; Con los testigos del contexto: z es 3, r es (6 1), a es (cons z r),
; b es (6 2 3) e y es 6.
; ? Como 3 pertenece a b, la lista que da (interseccion a b) después de un
;   paso de la definición de interseccion, con z, r y b.
(cons z (interseccion r b))
; (3 6). Una respuesta con la tercera cláusula, (interseccion r b), da (6): pierde el 3.
; ? Como 7 no pertenece a a, el cardinal de (agregado 7 a), con cardinal y
;   sin agregado.
(+ 1 (cardinal a))
; 4. Si 7 ya estuviera, sería (cardinal a), 3.
; ? Lo que la hipótesis inductiva dice que vale (pertenece? y (diferencia r b)),
;   con pertenece?, and y not.
(and (pertenece? y r) (not (pertenece? y b)))
; #f: 6 está en r, pero también en b.
;;; predecir
; Los contratos en 100 pares de conjuntos al azar, con elementos de 0 a 9,
; y para cada y de 0 a 9. conjunto-chico usa union con '() para quitar los
; repetidos.
(define (conjunto-chico l) (union (map (lambda (k) (remainder k 10)) l) '()))
(define as (map conjunto-chico (listas-al-azar 100 261)))
(define bs (map conjunto-chico (listas-al-azar 100 262)))
(define digitos '(0 1 2 3 4 5 6 7 8 9))
(define (cumple? a b)
  (equal? (map (lambda (y)
                 (and (eq? (pertenece? y (union a b)) (or (pertenece? y a) (pertenece? y b)))
                      (eq? (pertenece? y (interseccion a b)) (and (pertenece? y a) (pertenece? y b)))
                      (eq? (pertenece? y (diferencia a b)) (and (pertenece? y a) (not (pertenece? y b))))
                      (eq? (subconjunto? (agregado y a) b) (and (pertenece? y b) (subconjunto? a b)))
                      (= (cardinal (agregado y a)) (if (pertenece? y a) (cardinal a) (+ 1 (cardinal a))))))
               digitos)
          (map (lambda (y) #t) digitos)))
(equal? (map cumple? as bs) (map (lambda (a) #t) as)) ; ⇒ #t
; Los cinco contratos valen en 1000 combinaciones; las demostraciones de las tablas, para todas.
