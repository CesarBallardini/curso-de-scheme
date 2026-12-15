; fuentes: CA-4.2
; potencia-modular-en-arbol, del ejercicio 3-10-22, calcula dos veces la
; mitad, y multiplicaciones-de-potencia-modular-en-arbol cuenta sus
; multiplicaciones. Demostrar, por inducción completa sobre e, que
;   (multiplicaciones-de-potencia-modular-en-arbol e) ≥ e   para todo natural e,
;   (multiplicaciones-de-potencia-modular-en-arbol e) ≤ 2e − 1   para todo e ≥ 1,
; y ver por qué la cota 2e, más débil, no se puede demostrar igual.
;;; contexto
; potencia-modular-en-arbol y multiplicaciones-de-potencia-modular-en-arbol,
; del ejercicio 3-10-22.
; firma: natural natural natural -> natural
(define (potencia-modular-en-arbol b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (* (potencia-modular-en-arbol b (quotient n 2) m)
                                 (potencia-modular-en-arbol b (quotient n 2) m))
                              m))
        (else (remainder (* b (potencia-modular-en-arbol b (- n 1) m)) m))))

; La gemela de potencia-modular-en-arbol: con n par, una multiplicación y
; las de las dos mitades, que son iguales.
; firma: natural -> natural
(define (multiplicaciones-de-potencia-modular-en-arbol n)
  (cond ((= n 0) 0)
        ((even? n) (+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient n 2)))))
        (else (+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- n 1))))))

; El testigo de las filas «escribir»: un exponente par.
(define e 12)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; La cota inferior: (multiplicaciones-de-potencia-modular-en-arbol e) ≥ e,
; por inducción completa sobre e: la hipótesis inductiva es la cota para
; todo natural menor que e. Las dos primeras filas son el caso base,
; e = 0; después, el paso con e par (e ≥ 2), y al final, con e impar.
; Cada fila es una igualdad o una desigualdad. Elegir lo que la
; justifica, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de multiplicaciones-de-potencia-modular-en-arbol, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(multiplicaciones-de-potencia-modular-en-arbol 0) = 0"                    ; ⇒ definición de multiplicaciones-de-potencia-modular-en-arbol
; La primera cláusula: con exponente 0, no se multiplica.
"0 ≥ 0"                                                                    ; ⇒ aritmética
; Vale con igualdad.
"(multiplicaciones-de-potencia-modular-en-arbol e) = (+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient e 2))))" ; ⇒ definición de multiplicaciones-de-potencia-modular-en-arbol
; La segunda cláusula, porque e es par.
"(multiplicaciones-de-potencia-modular-en-arbol e) = (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient e 2)))" ; ⇒ no vale
; Falta la multiplicación que junta las dos mitades: es el 1 de la definición.
"(+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient e 2)))) ≥ (+ 1 (* 2 (quotient e 2)))" ; ⇒ hipótesis inductiva
; La cota para e/2, que es menor que e: por eso la inducción es completa.
"(+ 1 (* 2 (quotient e 2))) = (+ 1 e)"                                     ; ⇒ aritmética
; e es par: dos veces su mitad es e.
"(+ 1 e) ≥ e"                                                              ; ⇒ aritmética
; Sobra uno.
"(multiplicaciones-de-potencia-modular-en-arbol e) = (+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- e 1)))" ; ⇒ definición de multiplicaciones-de-potencia-modular-en-arbol
; La tercera cláusula, porque e es impar.
"(+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- e 1))) ≥ (+ 1 (- e 1))" ; ⇒ hipótesis inductiva
; La cota para e − 1.
"(+ 1 (- e 1)) = e"                                                        ; ⇒ aritmética
; Con e impar, la cota se alcanza justo.
;;; clasificar
; La cota superior: (multiplicaciones-de-potencia-modular-en-arbol e) ≤ 2e − 1
; para todo e ≥ 1, por inducción completa desde 1. Las dos primeras filas
; son el caso base, e = 1; después, el paso con e par (e ≥ 2, y la mitad
; es al menos 1), y al final, con e impar (e ≥ 3). Elegir lo que
; justifica cada fila, o «no vale».
; opciones: definición de multiplicaciones-de-potencia-modular-en-arbol, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(multiplicaciones-de-potencia-modular-en-arbol 1) = 1"                    ; ⇒ definición de multiplicaciones-de-potencia-modular-en-arbol
; Dos veces: 1 es impar, y da (+ 1 (multiplicaciones-de-potencia-modular-en-arbol 0)), que es 1 + 0.
"1 ≤ (- (* 2 1) 1)"                                                        ; ⇒ aritmética
; 2 · 1 − 1 es 1: la cota se alcanza.
"(+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient e 2)))) ≤ (+ 1 (* 2 (- (* 2 (quotient e 2)) 1)))" ; ⇒ hipótesis inductiva
; La cota para la mitad, que está entre 1 y e − 1.
"(+ 1 (* 2 (- (* 2 (quotient e 2)) 1))) = (- (* 2 e) 1)"                   ; ⇒ aritmética
; Con e par, 1 + 2(e − 1) es 2e − 1: el −1 de la hipótesis, multiplicado por 2, compensa el 1 de la multiplicación que junta.
"(+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- e 1))) ≤ (+ 1 (- (* 2 e) 1))" ; ⇒ no vale
; Usa la cota de e, que es lo que se quiere demostrar, para e − 1: es circular. La hipótesis da la cota de e − 1, que es 2(e − 1) − 1.
"(+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- e 1))) ≤ (+ 1 (- (* 2 (- e 1)) 1))" ; ⇒ hipótesis inductiva
; La cota para e − 1, que es al menos 2 porque e es impar y mayor que 1.
"(+ 1 (- (* 2 (- e 1)) 1)) ≤ (- (* 2 e) 1)"                                ; ⇒ aritmética
; El lado izquierdo es 2e − 2: sobra uno.
;;; clasificar
; El intento con la cota débil: (multiplicaciones-de-potencia-modular-en-arbol e) ≤ 2e,
; por inducción completa, con la hipótesis débil: la cota 2i para todo
; natural i menor que e. El paso con e par. Elegir lo que justifica cada
; fila, o «no vale».
; opciones: definición de multiplicaciones-de-potencia-modular-en-arbol, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(multiplicaciones-de-potencia-modular-en-arbol e) = (+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient e 2))))" ; ⇒ definición de multiplicaciones-de-potencia-modular-en-arbol
; La segunda cláusula, como antes.
"(+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient e 2)))) ≤ (+ 1 (* 2 (* 2 (quotient e 2))))" ; ⇒ hipótesis inductiva
; La cota débil para la mitad.
"(+ 1 (* 2 (* 2 (quotient e 2)))) = (+ (* 2 e) 1)"                         ; ⇒ aritmética
; Dos veces 2 · (e/2) es 2e, más 1.
"(+ (* 2 e) 1) ≤ (* 2 e)"                                                  ; ⇒ no vale
; Aquí se traba la demostración: la hipótesis débil deja 2e + 1, uno más que la cota. La cota 2e es verdadera, porque 2e − 1 lo es, pero con esta hipótesis el paso no sale: la hipótesis más fuerte da más para usar.
;;; escribir
; Con el testigo del contexto: e es 12.
; ? La cota que la hipótesis débil da para el lado derecho de la
;   definición, con e par: (+ 1 (* 2 …)), con la cota 2i para la mitad.
(+ 1 (* 2 (* 2 (quotient e 2))))
; 1 + 2 · 12 = 25, que pasa la cota 2e = 24: por eso el paso no sale.
; ? La misma cota, con la hipótesis fuerte, 2i − 1 para la mitad.
(+ 1 (* 2 (- (* 2 (quotient e 2)) 1)))
; 1 + 2 · 11 = 23, que es 2e − 1: el paso sale justo.
; ? La cantidad de multiplicaciones con exponente 16, calculada con la
;   cota superior, sin llamar a la función: 16 es una potencia de 2.
(- (* 2 16) 1)
; 31. Con una potencia de 2 el exponente es par hasta llegar a 1, y cada paso de la demostración vale con igualdad: la cota superior se alcanza. Es el árbol de multiplicaciones de Concrete Abstractions, con 16 hojas y 15 nodos de adentro.
;;; predecir
; Las dos cotas, comprobadas en los exponentes de 0 a 200; después, la
; cota débil.
(vale-hasta? (lambda (k)
               (and (>= (multiplicaciones-de-potencia-modular-en-arbol k) k)
                    (or (= k 0)
                        (<= (multiplicaciones-de-potencia-modular-en-arbol k) (- (* 2 k) 1)))))
             200) ; ⇒ #t
; Doscientos un exponentes, y ninguno falla; la demostración vale para todos.
(vale-hasta? (lambda (k) (<= (multiplicaciones-de-potencia-modular-en-arbol k) (* 2 k))) 200) ; ⇒ #t
; La cota débil también es verdadera: se deduce de la fuerte. Lo que falla es su demostración directa por inducción, no la cota. Probar en muchos casos no distingue un enunciado que se puede demostrar así de uno que no.
