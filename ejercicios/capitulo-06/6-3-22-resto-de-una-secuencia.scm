; fuentes: ML-7.22, ML-7.23
;;; propuesto
; Una secuencia infinita es la función que da el elemento de cada
; posición, desde 0, como en el ejemplo 6-3-secuencias. El resto del
; ejemplo corre las posiciones: aplicado a -1, da el elemento 0 de s,
; que no es parte del resto.
; resto-protegido: el mismo resto, pero aplicado a una posición
; negativa da error, con (error mensaje posicion).
;    ((resto-protegido cuadrados) 2)    ; ⇒ 9
;    ((resto-protegido cuadrados) -1)   ; ⇒ error

; resto-de-secuencia y cuadrados, del ejemplo 6-3-secuencias.
; firma: (natural -> a) -> (natural -> a)
(define (resto-de-secuencia s)
  (lambda (i) (s (+ i 1))))

(define (cuadrados i)
  (* i i))

; firma: (natural -> a) -> (natural -> a)
(define (resto-protegido s)
  ...)
;;; solucion
(define (resto-de-secuencia s)
  (lambda (i) (s (+ i 1))))

(define (cuadrados i)
  (* i i))

; La función del resto mira la posición antes de correrla: una negativa
; no pertenece al resto.
(define (resto-protegido s)
  (lambda (i)
    (if (< i 0)
        (error "resto-protegido: posición negativa" i)
        (s (+ i 1)))))
;;; alternativa con-protegida
(define (resto-de-secuencia s)
  (lambda (i) (s (+ i 1))))

(define (cuadrados i)
  (* i i))

; protegida: la misma secuencia, que rechaza las posiciones negativas.
; firma: (natural -> a) -> (natural -> a)
(define (protegida s)
  (lambda (i)
    (if (< i 0)
        (error "posición negativa" i)
        (s i))))

; El resto del ejemplo, protegido: la composición de dos arreglos.
(define (resto-protegido s)
  (protegida (resto-de-secuencia s)))
;;; pruebas
(probar "el resto de los cuadrados, en la posición 0"
        ((resto-protegido (lambda (i) (* i i))) 0)
        1)
(probar "el resto de los cuadrados, en la posición 9"
        ((resto-protegido (lambda (i) (* i i))) 9)
        100)
(probar-error "la posición -1 ya no da el elemento 0"
              ((resto-protegido (lambda (i) (* i i))) -1))
(probar-error "una posición negativa cualquiera"
              ((resto-protegido (lambda (i) 'algo)) -5))
(probar "el resto del resto"
        ((resto-protegido (resto-protegido (lambda (i) (- 10 i)))) 0)
        8)
(probar-error "el resto del resto, en -1"
              ((resto-protegido (resto-protegido (lambda (i) (- 10 i)))) -1))
(probar "no aplica la secuencia hasta que se pide un elemento"
        (procedure? (resto-protegido (lambda (i) (/ 1 0))))
        #t)
;;; contexto
(define (resto-de-secuencia s)
  (lambda (i) (s (+ i 1))))
(define (antepuesta x s)
  (lambda (i)
    (if (= i 0)
        x
        (s (- i 1)))))
(define (cuadrados i)
  (* i i))
;;; predecir
((resto-de-secuencia cuadrados) 0)      ; ⇒ 1
; El elemento 0 del resto es el 1 de los cuadrados: 1 · 1.
((resto-de-secuencia cuadrados) -1)     ; ⇒ 0
; El resto suma 1 a la posición sin mirarla: -1 + 1 = 0, y el elemento 0 de los cuadrados es 0. El resto deja ver un elemento que no es suyo.
((resto-de-secuencia (antepuesta 'cero cuadrados)) -1) ; ⇒ cero
; Lo mismo con un primer elemento puesto a mano: el resto de la secuencia, en -1, devuelve el elemento que el resto tendría que haber sacado.
(cuadrados -3)                          ; ⇒ 9
; La función de los cuadrados acepta cualquier número: nada en la representación dice dónde empieza la secuencia.
((antepuesta 'cero cuadrados) -1)       ; ⇒ 4
; antepuesta solo pregunta si la posición es 0: con -1 aplica los cuadrados a -2.
;;; clasificar
; ¿De cuáles vale cada frase: de las listas finitas, de las secuencias infinitas (flujos o funciones de la posición), o de las dos?
; opciones: solo listas finitas, solo secuencias infinitas, las dos
"Se puede calcular cuántos elementos tiene."                         ; ⇒ solo listas finitas
; El largo de una lista se calcula con una recursión que llega al final. Una secuencia infinita no tiene final: length no está entre sus operaciones.
"Puede no tener ningún elemento."                                    ; ⇒ solo listas finitas
; La lista vacía es una lista finita. Una secuencia infinita tiene siempre un primero, y por eso ninguna operación pregunta si está vacía.
"Toda la que hay es su primero antepuesto a su resto."               ; ⇒ solo secuencias infinitas
; Para una lista vale solo si no está vacía: la lista vacía no tiene primero ni resto. Toda secuencia infinita los tiene.
"El primero de la que resulta de anteponer x es x."                  ; ⇒ las dos
; Es la ley de car y cons, y la de cabeza y el cons de un flujo.
"El resto de la que resulta de anteponer x es la de antes."          ; ⇒ las dos
; Es la ley de cdr y cons. Con funciones de la posición, vale para las posiciones naturales, que son las que cuentan.
"Tiene un último elemento."                                          ; ⇒ solo listas finitas
; Una lista no vacía termina en un par cuyo cdr es la lista vacía. En una secuencia infinita, después de cada elemento viene otro.
"En cada posición natural hay un elemento."                          ; ⇒ solo secuencias infinitas
; Una lista finita de largo n no tiene elemento en la posición n.
"El mapa de f tiene en cada posición la f del elemento de esa posición." ; ⇒ las dos
; map, mapa-flujo y mapa-de-secuencia cumplen la misma ley.
"Existe la que repite un valor k, sin decir cuántas veces."          ; ⇒ solo secuencias infinitas
; Es la secuencia de todos k, como unos. Una lista de valores repetidos tiene que decir su largo.
"Se puede decidir si dos son iguales con un recorrido que siempre termina." ; ⇒ solo listas finitas
; equal? compara dos listas en un recorrido finito. Dos secuencias infinitas iguales no terminan nunca de compararse: solo se puede encontrar una diferencia, si la hay.
"Se puede invertir, de modo que el último pase a ser el primero."    ; ⇒ solo listas finitas
; Para invertir hay que llegar al último, y una secuencia infinita no lo tiene.
