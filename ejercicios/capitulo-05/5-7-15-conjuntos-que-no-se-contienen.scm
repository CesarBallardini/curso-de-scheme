; fuentes: ML-7-ej2, ML-7.8, ML-7.9
;;; contexto
; Los conjuntos son predicados, como en la sección 5.7.
(define (constante k)
  (lambda (x) k))
(define (pertenece? x c)
  (c x))
(define vacio (constante #f))
(define universal (constante #t))
; Los conjuntos que no se contienen a sí mismos, y los que sí.
(define no-se-contienen
  (lambda (c) (not (pertenece? c c))))
(define se-contienen
  (lambda (c) (pertenece? c c)))
;;; predecir
; Un conjunto es un procedimiento, y por eso puede ser elemento de otro
; conjunto, y hasta de sí mismo.
(pertenece? vacio no-se-contienen)                ; ⇒ #t
; Se pregunta (vacio vacio), que da #f, como todo lo que se le pregunta a vacio: vacio no se contiene, y not lo vuelve #t.
(pertenece? universal no-se-contienen)            ; ⇒ #f
; (universal universal) da #t: universal tiene todo, también a sí mismo. Por eso no está entre los que no se contienen.
(pertenece? universal se-contienen)               ; ⇒ #t
; La misma pregunta, (universal universal), sin el not.
(pertenece? vacio se-contienen)                   ; ⇒ #f
; (vacio vacio) da #f.
(pertenece? symbol? no-se-contienen)              ; ⇒ #t
; symbol? es un procedimiento, no un símbolo: (symbol? symbol?) da #f, y symbol? no se contiene.
(pertenece? procedure? no-se-contienen)           ; ⇒ #f
; procedure? es el conjunto de los procedimientos, y es uno de ellos: se contiene.
(pertenece? even? no-se-contienen)                ; ⇒ error
; Hay que preguntar (even? even?), y even? solo acepta enteros: el conjunto de los pares es de números, y un conjunto no es un número.
(pertenece? 'a no-se-contienen)                   ; ⇒ error
; Se pregunta (pertenece? 'a 'a), que aplica el símbolo a como si fuera un procedimiento. no-se-contienen es un conjunto de conjuntos.
(pertenece? no-se-contienen universal)            ; ⇒ #t
; universal no mira lo que recibe: responde #t sin aplicar no-se-contienen a nada.
(pertenece? no-se-contienen vacio)                ; ⇒ #f
; Lo mismo con vacio, que responde #f.
(define contienen-al-dos
  (lambda (c) (pertenece? 2 c)))
(pertenece? even? contienen-al-dos)               ; ⇒ #t
; Los conjuntos que contienen al 2: even? es uno de ellos.
(pertenece? odd? contienen-al-dos)                ; ⇒ #f
; 2 no es impar.
(pertenece? contienen-al-dos contienen-al-dos)    ; ⇒ error
; (contienen-al-dos contienen-al-dos) pregunta (contienen-al-dos 2), que pregunta (pertenece? 2 2): aplica el número 2.
(pertenece? contienen-al-dos no-se-contienen)     ; ⇒ error
; Para saber si contienen-al-dos no se contiene, primero hay que saber si se contiene, y esa pregunta es la de la fila anterior.
no-se-contienen                                   ; ⇒ procedimiento
; Es una lambda: un conjunto en esta representación.
(pertenece? no-se-contienen no-se-contienen)      ; ⇒ no-termina
; La paradoja de Russell. La pregunta se reescribe como (not (pertenece? no-se-contienen no-se-contienen)): la misma pregunta, con un not que espera su respuesta. Cada vuelta deja otro not pendiente, y la cuenta crece hasta que el navegador la corta.
(pertenece? se-contienen se-contienen)            ; ⇒ no-termina
; (se-contienen se-contienen) se reescribe como (pertenece? se-contienen se-contienen), exactamente la misma pregunta, sin nada pendiente: una llamada de cola que vuelve al principio para siempre, sin crecer.
(pertenece? se-contienen no-se-contienen)         ; ⇒ no-termina
; Queda un not pendiente, y debajo la pregunta de la fila anterior, que no termina.
;;; clasificar
; Cada fila describe dos conjuntos de enteros con dos predicados
; distintos: dos intensiones. ¿Tienen los mismos elementos, la misma
; extensión?
; opciones: misma extensión, distinta extensión
"Los n tales que n + n es par, y universal."                  ; ⇒ misma extensión
; n + n = 2n es par para todo entero n.
"Los n tales que n · n es impar, y odd?."                     ; ⇒ misma extensión
; Un producto es impar solo si los dos factores lo son: n · n es impar justo cuando n lo es.
"Los n tales que n · n = n, y el conjunto de la lista (0 1)." ; ⇒ misma extensión
; n · n = n es n · (n - 1) = 0: n = 0 o n = 1.
"Los n tales que n · n es menor que 0, y vacio."              ; ⇒ misma extensión
; Ningún cuadrado es negativo.
"Los n tales que n · (n + 1) es par, y universal."            ; ⇒ misma extensión
; De dos enteros seguidos, uno es par, y el producto también.
"Los n tales que n · n es mayor que n, y los n mayores que 1." ; ⇒ distinta extensión
; Los negativos: -1 · -1 = 1, que es mayor que -1, pero -1 no es mayor que 1.
"Los pares, y los n tales que n + 1 es par."                  ; ⇒ distinta extensión
; El segundo es el de los impares: no comparten ningún elemento.
;;; clasificar
; Para las preguntas que no terminan: ¿la cuenta crece, con algo
; pendiente en cada vuelta, o vuelve a la misma pregunta sin crecer?
; opciones: termina, no termina y crece, no termina sin crecer
(pertenece? no-se-contienen no-se-contienen)  ; ⇒ no termina y crece
; Cada vuelta deja un not esperando: not (not (not ...)).
(pertenece? se-contienen se-contienen)        ; ⇒ no termina sin crecer
; La pregunta se reescribe como sí misma, sin nada pendiente.
(pertenece? no-se-contienen se-contienen)     ; ⇒ no termina y crece
; se-contienen hace una llamada de cola, a (pertenece? no-se-contienen no-se-contienen), que crece.
(pertenece? se-contienen no-se-contienen)     ; ⇒ no termina sin crecer
; Un solo not pendiente, al principio; después, la pregunta de se-contienen, que no crece.
(pertenece? no-se-contienen universal)        ; ⇒ termina
; universal responde sin preguntar nada.
(pertenece? universal no-se-contienen)        ; ⇒ termina
; (universal universal) responde #t enseguida, y not da #f.
