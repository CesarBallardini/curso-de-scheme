; fuentes: CA-3.4, CA-3.5, CA-3.19
; Demostrar por inducción el invariante de tres procesos iterativos, para
; todo valor del acumulador:
;   A. (producto-por-potencia a b e) = (* a (expt b e)), sobre e;
;   B. (exponente-de-dos-desde n c) = (+ c (exponente-de-2 n)), para todo
;      entero positivo n, por inducción completa sobre n;
;   C. (duplicado-n-veces a k) = (* (expt 2 k) a), sobre k.
;;; contexto
; producto-por-potencia, del ejemplo 3-7-invariante.
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; exponente-de-2, del ejercicio 1-8-47: cuántas veces se puede dividir por
; 2, sin resto, un entero positivo. Es la especificación de B.
; firma: natural-positivo -> natural
(define (exponente-de-2 m)
  (if (odd? m)
      0
      (+ 1 (exponente-de-2 (quotient m 2)))))

; exponente-de-dos-desde, del ejercicio 3-7-08: la versión iterativa, con
; el contador como acumulador.
; firma: natural natural -> natural
(define (exponente-de-dos-desde n e)
  (if (odd? n)
      e
      (exponente-de-dos-desde (quotient n 2) (+ e 1))))

; duplicado-n-veces: a, duplicado k veces con un acumulador.
; firma: numero natural -> numero
(define (duplicado-n-veces a k)
  (if (= k 0)
      a
      (duplicado-n-veces (+ a a) (- k 1))))

; Los testigos de las filas «escribir».
(define a 3)
(define b 5)
(define e 4)
(define n 40)
(define c 2)
(define k 4)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; A, caso base: e = 0, con a cualquiera. Elegir lo que justifica cada
; igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de producto-por-potencia, definición de exponente-de-2, definición de exponente-de-dos-desde, definición de duplicado-n-veces, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-por-potencia a b 0) = a"                                       ; ⇒ definición de producto-por-potencia
; La primera rama del if: con el exponente en 0, el resultado es el acumulador.
"(producto-por-potencia a b 0) = 1"                                       ; ⇒ no vale
; b⁰ es 1, pero el resultado es el acumulador, no la potencia sola: a · b⁰ es a.
"a = (* a (expt b 0))"                                                    ; ⇒ aritmética
; b⁰ es 1.
;;; clasificar
; A, paso: e mayor que 0, y la hipótesis inductiva para e − 1, que vale
; para TODO acumulador: para todo número x,
;   (producto-por-potencia x b (- e 1)) = (* x (expt b (- e 1))).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de producto-por-potencia, definición de exponente-de-2, definición de exponente-de-dos-desde, definición de duplicado-n-veces, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(producto-por-potencia a b e) = (producto-por-potencia (* a b) b (- e 1))" ; ⇒ definición de producto-por-potencia
; La segunda rama del if, porque e no es 0.
"(producto-por-potencia (* a b) b (- e 1)) = (* a (expt b (- e 1)))"      ; ⇒ no vale
; La llamada tiene acumulador a · b, no a: la hipótesis se usa con x = a · b, y aquí se usó con x = a. Se pierde un factor b: con los testigos, 375 en lugar de 1875.
"(producto-por-potencia (* a b) b (- e 1)) = (* (* a b) (expt b (- e 1)))" ; ⇒ hipótesis inductiva
; La hipótesis con x = a · b: vale porque se supuso para todo acumulador.
"(* (* a b) (expt b (- e 1))) = (* a (expt b e))"                          ; ⇒ aritmética
; b · bᵉ⁻¹ es bᵉ.
;;; clasificar
; B, paso con n par: la hipótesis inductiva (completa) supone el
; invariante para todo entero positivo menor que n y todo contador; en
; particular, para (quotient n 2), que es positivo y menor que n:
;   (exponente-de-dos-desde (quotient n 2) x) = (+ x (exponente-de-2 (quotient n 2))).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de producto-por-potencia, definición de exponente-de-2, definición de exponente-de-dos-desde, definición de duplicado-n-veces, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(exponente-de-dos-desde n c) = (exponente-de-dos-desde (quotient n 2) (+ c 1))" ; ⇒ definición de exponente-de-dos-desde
; La segunda rama del if, porque n es par.
"(exponente-de-dos-desde (quotient n 2) (+ c 1)) = (+ (+ c 1) (exponente-de-2 (quotient n 2)))" ; ⇒ hipótesis inductiva
; La hipótesis con la mitad de n y el contador c + 1.
"(exponente-de-dos-desde (quotient n 2) (+ c 1)) = (+ c (exponente-de-2 (quotient n 2)))" ; ⇒ no vale
; Se perdió el 1 que la llamada sumó al contador. Con n = 40 y c = 2, 4 en lugar de 5.
"(+ (+ c 1) (exponente-de-2 (quotient n 2))) = (+ c (+ 1 (exponente-de-2 (quotient n 2))))" ; ⇒ aritmética
; La asociatividad de la suma.
"(+ c (+ 1 (exponente-de-2 (quotient n 2)))) = (+ c (exponente-de-2 n))"  ; ⇒ definición de exponente-de-2
; La segunda rama del if de exponente-de-2, leída de derecha a izquierda, porque n es par.
;;; clasificar
; C, paso: k mayor que 0, y la hipótesis inductiva para k − 1 y todo
; acumulador: para todo número x,
;   (duplicado-n-veces x (- k 1)) = (* (expt 2 (- k 1)) x).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de producto-por-potencia, definición de exponente-de-2, definición de exponente-de-dos-desde, definición de duplicado-n-veces, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(duplicado-n-veces a k) = (duplicado-n-veces (+ a a) (- k 1))"          ; ⇒ definición de duplicado-n-veces
; La segunda rama del if.
"(duplicado-n-veces (+ a a) (- k 1)) = (* (expt 2 (- k 1)) (+ a a))"      ; ⇒ hipótesis inductiva
; La hipótesis con x = a + a.
"(* (expt 2 (- k 1)) (+ a a)) = (* (expt 2 k) (+ a a))"                   ; ⇒ no vale
; El doble ya está en a + a: multiplicar también por 2ᵏ lo cuenta dos veces. Con a = 3 y k = 4, 96 en lugar de 48.
"(* (expt 2 (- k 1)) (+ a a)) = (* (expt 2 k) a)"                         ; ⇒ aritmética
; a + a es 2a, y 2ᵏ⁻¹ · 2 es 2ᵏ.
;;; escribir
; Con los testigos del contexto: a = 3, b = 5, e = 4; n = 40, c = 2; k = 4.
; ? Lo que queda de (producto-por-potencia (* a b) b (- e 1)) después de
;   aplicar la hipótesis inductiva de A.
(* (* a b) (expt b (- e 1)))
; 15 · 125 = 1875, que es 3 · 5⁴. Con a en lugar de a · b, 375.
; ? El valor que el invariante de B da a (exponente-de-dos-desde n c),
;   escrito con exponente-de-2.
(+ c (exponente-de-2 n))
; 40 = 2³ · 5: el contador 2 más 3 divisiones, 5.
; ? Lo que queda de (exponente-de-dos-desde (quotient n 2) (+ c 1))
;   después de aplicar la hipótesis inductiva de B.
(+ (+ c 1) (exponente-de-2 (quotient n 2)))
; La mitad de 40 es 20 = 2² · 5: 3 + 2 = 5, lo mismo que antes, como promete el invariante.
; ? Lo que queda de (duplicado-n-veces (+ a a) (- k 1)) después de aplicar
;   la hipótesis inductiva de C.
(* (expt 2 (- k 1)) (+ a a))
; 8 · 6 = 48, que es 2⁴ · 3.
;;; predecir
; Los tres invariantes, en muchos casos.
(vale-hasta? (lambda (j) (= (producto-por-potencia 3 5 j) (* 3 (expt 5 j)))) 100) ; ⇒ #t
; A con a = 3 y b = 5, para los exponentes de 0 a 100.
(vale-hasta? (lambda (j) (= (exponente-de-dos-desde (+ j 1) 2) (+ 2 (exponente-de-2 (+ j 1))))) 200) ; ⇒ #t
; B con el contador en 2, para los enteros positivos de 1 a 201.
(vale-hasta? (lambda (j) (= (duplicado-n-veces 3 j) (* (expt 2 j) 3))) 100) ; ⇒ #t
; C con a = 3, para k de 0 a 100. Ninguna de las tres comprueba todos los acumuladores; las demostraciones, sí.
