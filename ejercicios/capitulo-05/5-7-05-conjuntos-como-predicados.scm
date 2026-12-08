; fuentes: ML-7.1, ML-7.2, ML-7.3, CA-9.21, HtDP2e-ej-299
;;; propuesto
; Un conjunto de valores de tipo a se representa por su pregunta de
; pertenencia: un predicado (a -> booleano), que da #t para sus
; elementos y #f para lo demás. Escribir, sin mirar el ejemplo de la
; sección:
; - vacio y universal: el conjunto sin ningún elemento y el que los
;   tiene a todos;
; - (pertenece? x c): si x pertenece al conjunto c;
; - (agregado x c): el conjunto c con x agregado;
; - (union a b) e (interseccion a b);
; - (complemento c): los valores que no están en c;
; - (diferencia a b): los de a que no están en b.
; (pertenece? 6 (agregado 7 even?))                    ; ⇒ #t
; (pertenece? 7 (agregado 7 even?))                    ; ⇒ #t
; (pertenece? 9 (agregado 7 even?))                    ; ⇒ #f
; (pertenece? 'b (diferencia universal (conjunto-de-lista '(a b))))
;                                                      ; ⇒ #f

; Las piezas de la sección 5.7, por si sirven.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; De la sección 5.3.
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; Dada: el conjunto finito de los elementos de una lista.
; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; firma: (a -> booleano)
(define vacio
  ...)

; firma: (a -> booleano)
(define universal
  ...)

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  ...)

; firma: a (a -> booleano) -> (a -> booleano)
(define (agregado x c)
  ...)

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  ...)

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  ...)

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  ...)

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  ...)
;;; solucion
; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; Cada conjunto es una lambda que recibe el valor por el que se
; pregunta y responde con un if o con and, or y not.
; firma: (a -> booleano)
(define vacio
  (lambda (x) #f))

; firma: (a -> booleano)
(define universal
  (lambda (x) #t))

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: a (a -> booleano) -> (a -> booleano)
(define (agregado x c)
  (lambda (y)
    (if (equal? y x)
        #t
        (c y))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  (lambda (x) (or (a x) (b x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  (lambda (x) (not (c x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  (lambda (x) (and (a x) (not (b x)))))
;;; alternativa con-piezas
; Los conjuntos constantes son funciones constantes, agregar es una
; construcción condicional, y la diferencia se arma con dos operaciones
; ya escritas.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; firma: (a -> booleano)
(define vacio (constante #f))

; firma: (a -> booleano)
(define universal (constante #t))

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: a (a -> booleano) -> (a -> booleano)
(define (agregado x c)
  (condicional (igual-a x) (constante #t) c))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  (lambda (x) (or (a x) (b x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  (lambda (x) (not (c x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  (interseccion a (complemento b)))
;;; alternativa de-morgan
; Como en el prototipo de MacLennan: solo la intersección y el
; complemento miran el valor; la unión, la diferencia, el vacío y el
; universal salen de ellas. Una ley de De Morgan da la unión: estar en
; a o en b es no estar en ninguno de los dos complementos a la vez.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  (lambda (x) (not (c x))))

; firma: (a -> booleano)
(define vacio (constante #f))

; firma: (a -> booleano)
(define universal (complemento vacio))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  (complemento (interseccion (complemento a) (complemento b))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  (interseccion a (complemento b)))

; Agregar x es unir el conjunto de un solo elemento.
; firma: a (a -> booleano) -> (a -> booleano)
(define (agregado x c)
  (union (conjunto-de-lista (list x)) c))
;;; pruebas
(define (pertenencias c valores)
  (map (lambda (x) (pertenece? x c)) valores))
(probar "pertenece? con un conjunto infinito" (pertenencias even? '(4 7 0)) '(#t #f #t))
(probar "pertenece? con un conjunto finito"
        (pertenencias (conjunto-de-lista '(sol luna)) '(luna mar sol))
        '(#t #f #t))
(probar "pertenece? con una lambda"
        (pertenencias (lambda (s) (> (string-length s) 3)) '("pan" "queso"))
        '(#f #t))
(probar "nada pertenece al vacío" (pertenencias vacio '(0 sol "pan" ())) '(#f #f #f #f))
(probar "todo pertenece al universal" (pertenencias universal '(0 sol "pan" ())) '(#t #t #t #t))
(probar "agregado a un conjunto infinito" (pertenencias (agregado 7 even?) '(6 7 9)) '(#t #t #f))
(probar "agregado al vacío" (pertenencias (agregado 'mar vacio) '(mar sol)) '(#t #f))
(probar "agregado dos veces"
        (pertenencias (agregado 3 (agregado 5 (conjunto-de-lista '(1)))) '(1 2 3 4 5))
        '(#t #f #t #f #t))
(probar "agregado de una lista"
        (pertenencias (agregado '(1 2) vacio) '((1 2) (2 1)))
        '(#t #f))
(probar "dos agregados a la vez, cada uno con su elemento"
        (let ((a (agregado 1 vacio))
              (b (agregado 2 vacio)))
          (list (pertenece? 1 a) (pertenece? 1 b) (pertenece? 2 b)))
        '(#t #f #t))
(probar "union de un infinito y un finito"
        (pertenencias (union odd? (conjunto-de-lista '(2 4))) '(3 4 6))
        '(#t #t #f))
(probar "union con el vacío" (pertenencias (union vacio positive?) '(5 -5)) '(#t #f))
(probar "interseccion de dos infinitos"
        (pertenencias (interseccion positive? even?) '(4 -4 3))
        '(#t #f #f))
(probar "interseccion de un finito y un infinito"
        (pertenencias (interseccion (conjunto-de-lista '(1 2 3 4)) odd?) '(1 2 3 5))
        '(#t #f #t #f))
(probar "complemento de un infinito" (pertenencias (complemento even?) '(3 4)) '(#t #f))
(probar "complemento de un finito"
        (pertenencias (complemento (conjunto-de-lista '(a b))) '(a c))
        '(#f #t))
(probar "el complemento del vacío es el universal"
        (pertenencias (complemento vacio) '(0 sol))
        '(#t #t))
(probar "diferencia de un infinito y un finito"
        (pertenencias (diferencia positive? (conjunto-de-lista '(1 2 3))) '(2 5 -1))
        '(#f #t #f))
(probar "diferencia con el universal" (pertenencias (diferencia even? universal) '(2 4)) '(#f #f))
(probar "conjuntos armados unos con otros"
        (pertenencias (diferencia (union even? (conjunto-de-lista '(7)))
                                (interseccion positive? (complemento (agregado 6 vacio))))
                    '(-2 4 6 7))
        '(#t #f #t #f))
(probar-error "even? no acepta un símbolo" (pertenece? 'sol even?))
(probar-error "la intersección también le pregunta a even?"
              (pertenece? 'sol (interseccion universal even?)))
;;; clasificar
; Con esta representación, un programa solo puede aplicar el predicado
; a valores que elige. Para un conjunto cualquiera, dado solo por su
; predicado, ¿qué se puede calcular?
; opciones: se puede, no se puede
"Saber si un valor dado pertenece al conjunto."   ; ⇒ se puede
; Es aplicar el predicado al valor: pertenece? hace eso.
"Obtener el conjunto con un elemento agregado."   ; ⇒ se puede
; agregado arma otro predicado, sin preguntarle nada al de antes hasta que alguien pregunte.
"Obtener la unión de dos conjuntos."              ; ⇒ se puede
; union devuelve un predicado nuevo, que les pasa la pregunta a los dos.
"Obtener el complemento de un conjunto."          ; ⇒ se puede
; Basta con negar la respuesta. Con listas, en cambio, el complemento de un conjunto finito es infinito y no se puede guardar.
"Saber cuáles de una lista de candidatos pertenecen al conjunto." ; ⇒ se puede
; Se pregunta por cada candidato, con map o con filtrar: la lista es finita.
"Listar todos los elementos del conjunto."        ; ⇒ no se puede
; Habría que preguntar por todos los valores posibles, que son infinitos. El predicado no dice cuáles dan #t sin que se le pregunte por cada uno.
"Contar cuántos elementos tiene el conjunto."     ; ⇒ no se puede
; Contar pide recorrerlos, y por eso choca con lo mismo que listar. Además, el conjunto puede ser infinito, como even?.
"Saber si el conjunto es vacío."                  ; ⇒ no se puede
; Que ningún valor dé #t solo se sabe preguntando por todos. Un predicado puede dar #f en todos los valores probados y #t en uno que no se probó.
"Saber si dos conjuntos tienen los mismos elementos." ; ⇒ no se puede
; Habría que comparar las respuestas de los dos predicados en todos los valores. Dos predicados escritos distinto pueden responder siempre igual, y no hay programa que lo decida en general.
"Saber si un conjunto está incluido en otro."     ; ⇒ no se puede
; Es igual de difícil: la inclusión de a en b es que la diferencia de a y b sea vacía.
