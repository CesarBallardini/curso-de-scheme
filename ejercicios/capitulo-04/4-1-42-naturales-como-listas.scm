; fuentes: ML-5.21, TLS-sero?, TLS-6.92-6.96, DP-ej-cifras-de-peano
;;; propuesto
; Un natural es cero, o el sucesor de otro natural. Aquí se representa
; como una lista de listas vacías, una por unidad: el cero es (), el uno
; es (()), el tres es (() () ()).
; Escribir la interfaz de esa representación:
; - cero: el natural cero (una constante, no una función);
; - cero?: si un natural es el cero;
; - sucesor: el natural siguiente;
; - predecesor: el natural anterior (de un natural que no es el cero).
; Escribir suma usando solo la interfaz: nada de car, cdr, cons ni null?
; sobre un natural. natural-de-entero y entero-de-natural, ya escritas
; con la interfaz, pasan de los números de Scheme a esta representación y
; de vuelta. Verificar prueba suma con esta representación y con los
; números de Scheme.
; (sucesor '(() ())) ; ⇒ (() () ())
; (suma (natural-de-entero 2) (natural-de-entero 1)) ; ⇒ (() () ())

; firma: natural
(define cero
  ...)

; firma: natural -> booleano
(define (cero? n)
  ...)

; firma: natural -> natural
(define (sucesor n)
  ...)

; firma: natural -> natural
(define (predecesor n)
  ...)

; firma: natural natural -> natural
(define (suma n m)
  ...)

; natural-de-entero: el natural k, sumando uno k veces desde el cero.
; firma: numero -> natural
(define (natural-de-entero k)
  (if (= k 0)
      cero
      (sucesor (natural-de-entero (- k 1)))))

; entero-de-natural: el número de Scheme que representa n.
; firma: natural -> numero
(define (entero-de-natural n)
  (if (cero? n)
      0
      (+ 1 (entero-de-natural (predecesor n)))))
;;; solucion
; La interfaz: lo único que sabe que un natural es una lista.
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
;;; alternativa pasando-unidades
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

; suma: se pasa una unidad de m a n por vez, hasta que m es cero. La
; llamada recursiva está en posición de cola.
; firma: natural natural -> natural
(define (suma n m)
  (if (cero? m)
      n
      (suma (sucesor n) (predecesor m))))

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
;;; pruebas
(probar "el cero" cero '())
(probar "el sucesor" (sucesor '(() ())) '(() () ()))
(probar "el predecesor" (predecesor '(() () ())) '(() ()))
(probar "cero? del cero" (cero? '()) #t)
(probar "cero? del uno" (cero? '(())) #f)
(probar "el tres" (natural-de-entero 3) '(() () ()))
(probar "dos más uno" (suma '(() ()) '(())) '(() () ()))

; La batería que se repite con la otra representación.
(probar "tres más cuatro"
        (entero-de-natural (suma (natural-de-entero 3) (natural-de-entero 4)))
        7)
(probar "cero más cinco"
        (entero-de-natural (suma cero (natural-de-entero 5)))
        5)
(probar "cinco más cero"
        (entero-de-natural (suma (natural-de-entero 5) cero))
        5)
(probar "cero más cero es cero" (cero? (suma cero cero)) #t)
(probar "el sucesor de una suma"
        (entero-de-natural (sucesor (suma (natural-de-entero 2) (natural-de-entero 2))))
        5)
(probar "el predecesor de una suma"
        (entero-de-natural (predecesor (suma (natural-de-entero 1) (natural-de-entero 6))))
        6)

; La otra representación: los números de Scheme. suma, escrita con la
; interfaz, tiene que seguir andando sin cambiar una letra.
(define cero 0)
(define (cero? n) (= n 0))
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

(probar "con números: la representación cambió" (natural-de-entero 3) 3)
(probar "con números: tres más cuatro"
        (entero-de-natural (suma (natural-de-entero 3) (natural-de-entero 4)))
        7)
(probar "con números: cero más cinco"
        (entero-de-natural (suma cero (natural-de-entero 5)))
        5)
(probar "con números: cinco más cero"
        (entero-de-natural (suma (natural-de-entero 5) cero))
        5)
(probar "con números: cero más cero es cero" (cero? (suma cero cero)) #t)
(probar "con números: el sucesor de una suma"
        (entero-de-natural (sucesor (suma (natural-de-entero 2) (natural-de-entero 2))))
        5)
(probar "con números: el predecesor de una suma"
        (entero-de-natural (predecesor (suma (natural-de-entero 1) (natural-de-entero 6))))
        6)
;;; contexto
; atomo?: si x no es un par ni la lista vacía, como en The Little Schemer.
; firma: a -> booleano
(define (atomo? x)
  (and (not (pair? x)) (not (null? x))))

; lista-de-atomos?: si todos los elementos de l son átomos.
; firma: (lista-de a) -> booleano
(define (lista-de-atomos? l)
  (cond ((null? l) #t)
        ((atomo? (car l)) (lista-de-atomos? (cdr l)))
        (else #f)))

; El uno, el dos y el tres, escritos con listas.
(define uno-dos-tres '((()) (() ()) (() () ())))
;;; predecir
(lista-de-atomos? '(1 2 3))                    ; ⇒ #t
; Con los números de Scheme, una lista de números es una lista de átomos.
(lista-de-atomos? uno-dos-tres)                ; ⇒ #f
; Los mismos números, con la otra representación: cada uno es una lista, no un átomo.
(lista-de-atomos? (list '()))                  ; ⇒ #f
; Una lista que tiene solo el cero: el cero es (), y () no es un átomo.
(length (car (cdr uno-dos-tres)))              ; ⇒ 2
; length mira adentro de la representación y, por casualidad, da el número.
(+ 1 (car uno-dos-tres))                       ; ⇒ error
; + espera un número de Scheme: no sabe nada de la otra representación.
