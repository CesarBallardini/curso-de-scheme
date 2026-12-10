; fuentes: ML-7.72
;;; propuesto
; acumulados-por-la-derecha: la lista de los plegados por la derecha de
; cada cola de l, de la lista entera a la vacía. El primero es el
; plegado de toda la lista, y el último, inicial.
;    (acumulados-por-la-derecha + 0 '(4 7 2))     ; ⇒ (13 9 2 0)
;    (acumulados-por-la-derecha cons '() '(a b))  ; ⇒ ((a b) (b) ())
; Del ejemplo 5-6-plegar-derecha.
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-por-la-derecha f inicial l)
  ...)
;;; solucion
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; La lista vacía tiene un solo acumulado, inicial. Si no, los acumulados
; del resto ya traen, en su primer lugar, el plegado del resto: se le
; combina el primero, y se lo pone adelante.
; firma: (a b -> b) b (lista-de a) -> (lista-no-vacia-de b)
(define (acumulados-por-la-derecha f inicial l)
  (if (null? l)
      (list inicial)
      (let ((del-resto (acumulados-por-la-derecha f inicial (cdr l))))
        (cons (f (car l) (car del-resto)) del-resto))))
;;; alternativa con-plegar-derecha
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; Un plegado por la derecha cuyo acumulado es la lista de acumulados:
; empieza con (inicial), y cada elemento agrega uno adelante.
(define (acumulados-por-la-derecha f inicial l)
  (plegar-derecha (lambda (x acumulados)
                    (cons (f x (car acumulados)) acumulados))
                  (list inicial)
                  l))
;;; alternativa plegando-cada-cola
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; La definición al pie de la letra: el plegado de cada cola, desde la
; lista entera hasta la vacía. Repite el trabajo: cada cola se pliega
; de nuevo.
(define (acumulados-por-la-derecha f inicial l)
  (if (null? l)
      (list inicial)
      (cons (plegar-derecha f inicial l)
            (acumulados-por-la-derecha f inicial (cdr l)))))
;;; pruebas
(probar "las sumas desde cada posición hasta el final"
        (acumulados-por-la-derecha + 0 '(4 7 2))
        '(13 9 2 0))
(probar "con cons, las colas de la lista"
        (acumulados-por-la-derecha cons '() '(a b c))
        '((a b c) (b c) (c) ()))
(probar "la lista vacía tiene un acumulado: inicial"
        (acumulados-por-la-derecha + 0 '())
        '(0))
(probar "el primero es el plegado por la derecha"
        (car (acumulados-por-la-derecha - 0 '(10 4 3)))
        (- 10 (- 4 (- 3 0))))
(probar "con la resta, el orden importa"
        (acumulados-por-la-derecha - 0 '(10 4 3))
        '(9 1 3 0))
(probar "frases que crecen desde el final"
        (acumulados-por-la-derecha (lambda (palabra frase) (cons palabra frase))
                                   '(fin)
                                   '(y el cuento termina))
        '((y el cuento termina fin) (el cuento termina fin) (cuento termina fin) (termina fin) (fin)))
(probar "el más largo desde cada posición"
        (acumulados-por-la-derecha (lambda (l mejor) (if (> (length l) (length mejor)) l mejor))
                                   '()
                                   '((a) (b c d) (e f) (g)))
        '((b c d) (b c d) (e f) (g) ()))
(probar "el largo del resultado es uno más que el de la lista"
        (length (acumulados-por-la-derecha max 0 '(3 1 4 1 5 9 2 6)))
        9)
;;; clasificar
; Sobre un flujo infinito, los acumulados por la izquierda del ejercicio
; 6-3-13 (inicial, f(inicial, s0), ...) se calculan de a uno. ¿Y los de
; la derecha? Para cada cálculo, elegir si termina o no termina.
; opciones: termina, no-termina
"El primero de los acumulados por la izquierda de un flujo infinito."                      ; ⇒ termina
; Es inicial: no hace falta mirar el flujo.
"El décimo de los acumulados por la izquierda de un flujo infinito."                       ; ⇒ termina
; Usa los primeros nueve elementos del flujo: una cantidad finita.
"El primero de los acumulados por la derecha de un flujo infinito, con +."                ; ⇒ no-termina
; Es el plegado por la derecha del flujo entero: s0 + (s1 + (s2 + ...)), que necesita el final para empezar a sumar, y no hay final.
"El primero de los acumulados por la derecha de un flujo infinito, con una f que devuelve su primer argumento sin mirar el segundo." ; ⇒ no-termina
; Scheme calcula los dos argumentos antes de llamar a f, aunque f no use el segundo: el segundo es el plegado del resto, que tampoco termina. En un lenguaje perezoso, como Haskell, sí terminaría.
"Los acumulados por la derecha de los primeros 10 elementos de un flujo infinito."         ; ⇒ termina
; primeros da una lista de 10, y sobre una lista finita los acumulados terminan. Pero son los de esa lista, no los del flujo: el primero es el plegado de 10 elementos, no de todos.
"El último de los acumulados por la derecha de un flujo infinito."                         ; ⇒ no-termina
; El último sería inicial, el plegado de la cola vacía, pero un flujo infinito no tiene cola vacía: no hay último.
"El primero de los acumulados por la derecha de un flujo que termina en '()."             ; ⇒ termina
; El flujo tiene final, y el plegado se puede calcular desde él, como con una lista.
