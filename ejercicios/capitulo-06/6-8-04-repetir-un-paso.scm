; fuentes: CA-2.18, CA-2.19
; Demostrar, por inducción sobre n, que para todo natural n
; A. (doble-por-sumas n) = (* 2 n);
; B. (cuadrado-iterado-de-2 n) = (expt 2 (expt 2 n)), es decir, 2 elevado
;    a 2ⁿ;
; C. y por inducción sobre b, que para todos los naturales a y b
;    (suma-por-sucesor a b) = (+ a b) y
;    (producto-por-sumas a b) = (* a b).
;;; contexto
; doble-por-sumas: el doble de n, sumando 2 en cada paso.
; firma: natural -> natural
(define (doble-por-sumas n)
  (if (= n 0)
      0
      (+ 2 (doble-por-sumas (- n 1)))))

; cuadrado-iterado-de-2: 2 elevado al cuadrado n veces seguidas.
; firma: natural -> natural
(define (cuadrado-iterado-de-2 n)
  (if (= n 0)
      2
      (expt (cuadrado-iterado-de-2 (- n 1)) 2)))

; sucesor, predecesor, suma-por-sucesor y producto-por-sumas, del ejemplo
; 2-6-producto-por-sumas.
; firma: natural -> natural
(define (sucesor n) (+ n 1))
; firma: natural -> natural
(define (predecesor n) (- n 1))
; firma: natural natural -> natural
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
; firma: natural natural -> natural
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; Los testigos de las filas «escribir»: n = 3 en A y B, a = 5 y b = 3 en C.
(define n 3)
(define a 5)
(define b 3)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; A. El caso base, n = 0, y el paso, n mayor que 0, con la hipótesis
; inductiva (doble-por-sumas (- n 1)) = (* 2 (- n 1)). Elegir lo que
; justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de doble-por-sumas, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(doble-por-sumas 0) = 0"                                 ; ⇒ definición de doble-por-sumas
; La primera rama del if.
"0 = (* 2 0)"                                             ; ⇒ aritmética
; Con esto termina el caso base.
"(doble-por-sumas n) = (+ 2 (doble-por-sumas (- n 1)))"   ; ⇒ definición de doble-por-sumas
; El paso: la segunda rama del if, porque n no es 0.
"(+ 2 (doble-por-sumas (- n 1))) = (+ 2 (* 2 (- n 1)))"   ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por lo que la hipótesis dice que vale.
"(+ 2 (* 2 (- n 1))) = (+ 2 (* 2 n))"                     ; ⇒ no vale
; Cambia n − 1 por n: con n = 3, 2 + 4 = 6 de un lado y 2 + 6 = 8 del otro.
"(+ 2 (* 2 (- n 1))) = (* 2 n)"                           ; ⇒ aritmética
; 2 + 2n − 2 es 2n.
;;; clasificar
; B. El caso base, n = 0, y el paso, n mayor que 0, con la hipótesis
; inductiva (cuadrado-iterado-de-2 (- n 1)) = (expt 2 (expt 2 (- n 1))).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cuadrado-iterado-de-2, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cuadrado-iterado-de-2 0) = 2"                           ; ⇒ definición de cuadrado-iterado-de-2
; La primera rama del if.
"2 = (expt 2 (expt 2 0))"                                 ; ⇒ aritmética
; 2⁰ es 1, y 2¹ es 2. Con esto termina el caso base.
"(cuadrado-iterado-de-2 n) = (expt (cuadrado-iterado-de-2 (- n 1)) 2)" ; ⇒ definición de cuadrado-iterado-de-2
; El paso: la segunda rama del if, porque n no es 0.
"(expt (cuadrado-iterado-de-2 (- n 1)) 2) = (expt (expt 2 (expt 2 (- n 1))) 2)" ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por lo que la hipótesis dice que vale.
"(expt (expt 2 (expt 2 (- n 1))) 2) = (expt 2 (+ (expt 2 (- n 1)) 2))" ; ⇒ no vale
; Una potencia de una potencia multiplica los exponentes, no los suma: con n = 3, 16² es 256, y 2⁶ es 64.
"(expt (expt 2 (expt 2 (- n 1))) 2) = (expt 2 (* (expt 2 (- n 1)) 2))" ; ⇒ aritmética
; La ley de los exponentes (2ᵖ)² = 2²ᵖ, con p = 2ⁿ⁻¹.
"(expt 2 (* (expt 2 (- n 1)) 2)) = (expt 2 (expt 2 n))"   ; ⇒ aritmética
; 2ⁿ⁻¹ · 2 es 2ⁿ: la otra ley de los exponentes, 2ᵖ · 2 = 2ᵖ⁺¹.
;;; clasificar
; C. La suma, por inducción sobre b: el caso base, b = 0, y el paso, b
; mayor que 0, con la hipótesis inductiva
;   (suma-por-sucesor a (- b 1)) = (+ a (- b 1)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-por-sucesor, definición de sucesor, definición de predecesor, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-por-sucesor a 0) = a"                              ; ⇒ definición de suma-por-sucesor
; La primera rama del if.
"a = (+ a 0)"                                             ; ⇒ aritmética
; Con esto termina el caso base.
"(suma-por-sucesor a b) = (sucesor (suma-por-sucesor a (predecesor b)))" ; ⇒ definición de suma-por-sucesor
; El paso: la segunda rama del if, porque b no es 0.
"(sucesor (suma-por-sucesor a (predecesor b))) = (sucesor (suma-por-sucesor a (- b 1)))" ; ⇒ definición de predecesor
; El predecesor de b es b − 1.
"(sucesor (suma-por-sucesor a (- b 1))) = (sucesor (+ a (- b 1)))" ; ⇒ hipótesis inductiva
; La llamada sobre b − 1, reemplazada por lo que la hipótesis dice que vale.
"(sucesor (+ a (- b 1))) = (+ a (- b 1))"                 ; ⇒ no vale
; Se perdió el sucesor: con a = 5 y b = 3, 8 de un lado y 7 del otro.
"(sucesor (+ a (- b 1))) = (+ (+ a (- b 1)) 1)"           ; ⇒ definición de sucesor
; El sucesor de un número es ese número más 1.
"(+ (+ a (- b 1)) 1) = (+ a b)"                           ; ⇒ aritmética
; a + (b − 1) + 1 es a + b.
;;; clasificar
; C. El producto, por inducción sobre b: el caso base, b = 0, y el paso, b
; mayor que 0, con la hipótesis inductiva
;   (producto-por-sumas a (- b 1)) = (* a (- b 1)).
; La propiedad ya probada es la de la tabla anterior: para todos los
; naturales a y c, (suma-por-sucesor a c) = (+ a c).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de producto-por-sumas, definición de suma-por-sucesor, definición de predecesor, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-por-sumas a 0) = 0"                            ; ⇒ definición de producto-por-sumas
; La primera rama del if.
"0 = (* a 0)"                                             ; ⇒ aritmética
; Con esto termina el caso base.
"(producto-por-sumas a b) = (suma-por-sucesor a (producto-por-sumas a (predecesor b)))" ; ⇒ definición de producto-por-sumas
; El paso: la segunda rama del if, porque b no es 0.
"(suma-por-sucesor a (producto-por-sumas a (predecesor b))) = (suma-por-sucesor a (producto-por-sumas a (- b 1)))" ; ⇒ definición de predecesor
; El predecesor de b es b − 1.
"(suma-por-sucesor a (producto-por-sumas a (- b 1))) = (suma-por-sucesor a (* a (- b 1)))" ; ⇒ hipótesis inductiva
; La llamada sobre b − 1, reemplazada por lo que la hipótesis dice que vale.
"(suma-por-sucesor a (* a (- b 1))) = (+ a (* a (- b 1)))" ; ⇒ propiedad ya probada
; La suma de la tabla anterior, con c = a · (b − 1). No es la definición de suma-por-sucesor: esa solo baja un paso.
"(+ a (* a (- b 1))) = (* (+ a a) (- b 1))"               ; ⇒ no vale
; El primer a no multiplica a b − 1: con a = 5 y b = 3, 5 + 10 = 15 de un lado y 10 · 2 = 20 del otro.
"(+ a (* a (- b 1))) = (* a b)"                           ; ⇒ aritmética
; a + a(b − 1) es a · b, sacando a de factor común.
;;; escribir
; Con los testigos del contexto: n = 3, a = 5 y b = 3.
; ? Lo que queda de (doble-por-sumas n) después de aplicar la definición y
;   la hipótesis inductiva.
(+ 2 (* 2 (- n 1)))
; 2 + 4 = 6. Una respuesta con (* 2 n) dentro de la suma usa la propiedad de n, no la de n − 1, y da 8.
; ? Lo que la hipótesis inductiva de B dice que vale
;   (cuadrado-iterado-de-2 (- n 1)), escrito con expt.
(expt 2 (expt 2 (- n 1)))
; 2 elevado a 2² = 4, que es 16. Una respuesta con (expt 2 (- n 1)) da 4: olvida la segunda potencia.
; ? Lo que la hipótesis inductiva del producto dice que vale
;   (producto-por-sumas a (- b 1)).
(* a (- b 1))
; 5 · 2 = 10. Una respuesta con (* a b) da 15: es lo que se quiere demostrar, no la hipótesis.
;;; predecir
; Las propiedades, comprobadas en muchos naturales.
(vale-hasta? (lambda (k) (= (doble-por-sumas k) (* 2 k))) 100) ; ⇒ #t
; A, de 0 a 100.
(vale-hasta? (lambda (k) (= (cuadrado-iterado-de-2 k) (expt 2 (expt 2 k)))) 10) ; ⇒ #t
; B, de 0 a 10: con k = 10 el número tiene 309 cifras, y Scheme lo calcula exacto. Pocos casos, porque el número crece muy rápido; la demostración vale para todos.
(vale-hasta? (lambda (i) (vale-hasta? (lambda (j) (= (suma-por-sucesor i j) (+ i j))) 30)) 30) ; ⇒ #t
; La suma, en todos los pares de naturales de 0 a 30.
(vale-hasta? (lambda (i) (vale-hasta? (lambda (j) (= (producto-por-sumas i j) (* i j))) 12)) 12) ; ⇒ #t
; El producto, en todos los pares de 0 a 12. Cada fila mira una cantidad finita de casos; las tablas, todos.
