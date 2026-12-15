; fuentes: CS017-F17-HW1-4, CS017-F07-Lab10
; Los naturales del ejercicio 4-1-42: el cero es (), y el sucesor de n
; agrega una lista vacía adelante. Decir por qué esa construcción
; justifica la inducción, y demostrar, por inducción sobre el natural m,
; que la suma es correcta:
;   (entero-de-natural (suma n m))
;     = (+ (entero-de-natural n) (entero-de-natural m)).
;;; contexto
; La interfaz de los naturales, suma, natural-de-entero y
; entero-de-natural, del ejercicio 4-1-42.
; firma: natural
(define cero '())

; firma: natural -> booleano
(define (cero? n)
  (null? n))

; firma: natural -> natural
(define (sucesor n)
  (cons '() n))

; firma: natural -> natural
(define (predecesor n)
  (cdr n))

; suma: n + 0 es n; n + m es uno más que n + (m - 1).
; firma: natural natural -> natural
(define (suma n m)
  (if (cero? m)
      n
      (sucesor (suma n (predecesor m)))))

; firma: numero -> natural
(define (natural-de-entero k)
  (if (= k 0)
      cero
      (sucesor (natural-de-entero (- k 1)))))

; firma: natural -> numero
(define (entero-de-natural n)
  (if (cero? n)
      0
      (+ 1 (entero-de-natural (predecesor n)))))

; Los testigos de las filas «escribir»: el tres y el cuatro. En el paso,
; m es (sucesor p).
(define n '(() () ()))
(define p '(() () () ()))

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; Por qué la construcción es inductiva. Un natural de esta representación
; es cero, o el sucesor de un natural, y solo eso. Decir si cada
; afirmación es verdadera o falsa.
; opciones: verdadera, falsa
"Todo natural de esta representación se arma desde cero aplicando sucesor una cantidad finita de veces." ; ⇒ verdadera
; Es lo que dice «y solo eso»: no hay otra manera de obtener un natural que esas dos reglas, usadas una cantidad finita de veces.
"Si una propiedad vale para cero, y siempre que vale para n vale para (sucesor n), entonces vale para todo natural." ; ⇒ verdadera
; Es el principio de inducción: para llegar a un natural cualquiera, se parte de cero y se aplica el paso tantas veces como sucesores tiene.
"Para demostrar una propiedad de todos los naturales, alcanza con comprobarla en cero, en (sucesor cero) y en (sucesor (sucesor cero))." ; ⇒ falsa
; Tres casos son una cantidad finita: la propiedad podría fallar en el cuarto, como la de Euler de la sección falla en 40. Lo que cubre todos es el paso, que vale para un n cualquiera.
"La lista (a) es un natural de esta representación." ; ⇒ falsa
; No se arma desde () con sucesor, que solo agrega listas vacías. Una propiedad demostrada por inducción no dice nada de ella, como la del factorial no dice nada de −1.
"Un flujo de la sección 6.3, que tiene una lista vacía en cada posición, sin fin, es un natural de esta representación." ; ⇒ falsa
; No se arma con una cantidad finita de sucesores: no tiene un último cdr que sea (). Sería un «infinito», y la inducción no llega a él.
"Si n no es cero, (sucesor (predecesor n)) es n." ; ⇒ verdadera
; El cdr de n, con una lista vacía adelante: como n es un sucesor, su car es (). Por eso suponer la propiedad para (predecesor n) y demostrarla para n es lo mismo que suponerla para p y demostrarla para (sucesor p).
"Si la regla «y solo eso» faltara, podría haber naturales que no se alcanzan desde cero, y la inducción no diría nada de ellos." ; ⇒ verdadera
; El caso base y el paso solo llegan a lo que se arma desde cero; «y solo eso» dice que no hay nada más.
"La inducción sobre estos naturales y la inducción sobre los números de Scheme son el mismo razonamiento: natural-de-entero y entero-de-natural llevan cero a 0 y sucesor a sumar 1." ; ⇒ verdadera
; Las dos gramáticas tienen la misma forma, y las dos funciones traducen una regla en la otra; es la misma observación que hace la sección con largo y las listas.
;;; clasificar
; La suma es correcta: caso base, m es cero. Elegir lo que justifica cada
; igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma, definición de entero-de-natural, definición de predecesor, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma n cero) = n"                                                        ; ⇒ definición de suma
; La primera rama: (cero? cero) es verdadero.
"(suma n cero) = cero"                                                     ; ⇒ no vale
; Sumar cero deja n, no da cero: eso sería el producto.
"(entero-de-natural n) = (+ (entero-de-natural n) 0)"                      ; ⇒ aritmética
; Sumar 0 no cambia un número.
"(+ (entero-de-natural n) 0) = (+ (entero-de-natural n) (entero-de-natural cero))" ; ⇒ definición de entero-de-natural
; La primera rama, de derecha a izquierda.
;;; clasificar
; La suma es correcta: paso, m es (sucesor p), y la hipótesis inductiva es
;   (entero-de-natural (suma n p))
;     = (+ (entero-de-natural n) (entero-de-natural p)).
; Un renglón que abre predecesor de un sucesor se justifica con la
; definición de predecesor: el cdr de (cons '() p) es p. Elegir lo que
; justifica cada igualdad, o «no vale».
; opciones: definición de suma, definición de entero-de-natural, definición de predecesor, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma n (sucesor p)) = (sucesor (suma n (predecesor (sucesor p))))"       ; ⇒ definición de suma
; La segunda rama: (sucesor p) no es cero, porque es un cons.
"(predecesor (sucesor p)) = p"                                             ; ⇒ definición de predecesor
; El cdr de (cons '() p).
"(entero-de-natural (sucesor (suma n p))) = (+ 1 (entero-de-natural (suma n p)))" ; ⇒ definición de entero-de-natural
; La segunda rama, con el predecesor del sucesor, que es (suma n p).
"(+ 1 (entero-de-natural (suma n p))) = (+ 1 (entero-de-natural n))"      ; ⇒ no vale
; Se perdió p: la suma de n y p tiene las unidades de los dos.
"(+ 1 (entero-de-natural (suma n p))) = (+ 1 (+ (entero-de-natural n) (entero-de-natural p)))" ; ⇒ hipótesis inductiva
; La suma con p, reemplazada por lo que la hipótesis dice que vale.
"(entero-de-natural (suma n (sucesor p))) = (+ (entero-de-natural n) (entero-de-natural (sucesor p)))" ; ⇒ no vale
; Como paso, es circular: es lo que se quiere demostrar para (sucesor p), y la hipótesis solo lo da para p.
"(+ 1 (+ (entero-de-natural n) (entero-de-natural p))) = (+ (entero-de-natural n) (+ 1 (entero-de-natural p)))" ; ⇒ aritmética
; La asociatividad y la conmutatividad de la suma de números.
"(+ 1 (entero-de-natural p)) = (entero-de-natural (sucesor p))"            ; ⇒ definición de entero-de-natural
; La segunda rama, de derecha a izquierda.
;;; escribir
; Con los testigos del contexto: n es (() () ()) y p es (() () () ()).
; ? El natural (sucesor p), escrito como lista.
'(() () () () ())
; Cinco listas vacías: sucesor agrega una adelante. Una respuesta con cuatro es p.
; ? Lo que queda de (+ 1 (entero-de-natural (suma n p))) después de aplicar
;   la hipótesis inductiva.
(+ 1 (+ (entero-de-natural n) (entero-de-natural p)))
; 1 + 3 + 4 = 8, que es el largo de (suma n (sucesor p)). Una respuesta que olvida p da 4.
; ? El natural dos, escrito solo con cero y sucesor.
(sucesor (sucesor cero))
; (() ()): dos sucesores aplicados a cero. Es lo que da (natural-de-entero 2), y la manera en que la gramática arma cada natural.
;;; predecir
; La suma, comprobada con los dos sumandos de 0 a 30.
(vale-hasta? (lambda (a)
               (vale-hasta? (lambda (b)
                              (= (entero-de-natural (suma (natural-de-entero a) (natural-de-entero b)))
                                 (+ a b)))
                            30))
             30) ; ⇒ #t
; 961 pares, y ninguno falla; la demostración vale para todos los naturales, que se arman desde cero con una cantidad finita de sucesores.
