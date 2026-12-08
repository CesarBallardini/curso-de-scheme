; fuentes: ML-6-ej12, PLLC-ej-tipos-de-funcion, PLLC-ej-inferencia, MIC-ej-ml-polimorfismo
; condicional recibe un predicado p y dos funciones f y g, y devuelve la
; función que, para cada x, da (f x) si x cumple p, y (g x) si no. Es el
; if llevado al nivel de las funciones.

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; El valor absoluto: los negativos cambian de signo, los demás quedan.
; firma: numero -> numero
(define absoluto (condicional negative? - identidad))

(absoluto -5)                                  ; ⇒ 5
(absoluto 7)                                   ; ⇒ 7
(map absoluto '(-2 0 3 -1))                    ; ⇒ (2 0 3 1)

; Un paso de la sucesión de Collatz: la mitad de un par, y el triple más
; uno de un impar.
; firma: natural -> natural
(define paso-de-collatz
  (condicional even?
               (lambda (n) (quotient n 2))
               (lambda (n) (+ (* 3 n) 1))))

(map paso-de-collatz '(6 7 1 16))              ; ⇒ (3 22 4 8)

; Reemplazar en una lista: los que son iguales a gato pasan a perro, y
; los demás quedan como estaban. igual-a es la fábrica de la sección
; 5.3.
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

(map (condicional (igual-a 'gato) (constante 'perro) identidad)
     '(el gato mira al otro gato))             ; ⇒ (el perro mira al otro perro)

; Con un nombre para cada pieza, el reemplazo se lee como se dice.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado nuevo viejo l)
  (map (condicional (igual-a viejo) (constante nuevo) identidad) l))

(reemplazado 0 -1 '(3 -1 4 -1 5))              ; ⇒ (3 0 4 0 5)

; La tabla de frecuencias de MacLennan. Se quiere saber cuántas veces
; aparece cada palabra de una lista en un texto. La tabla es una lista
; de pares (palabra . cantidad), y empieza con todas en 0.
; firma: (lista-de simbolo) -> (lista-de (simbolo . natural))
(define (tabla-en-cero palabras)
  (map (lambda (w) (cons w 0)) palabras))

(tabla-en-cero '(sol mar))                     ; ⇒ ((sol . 0) (mar . 0))

; Leer una palabra w del texto cambia un solo par de la tabla: el de w,
; que cuenta uno más. Los demás quedan como están. Es un map con una
; construcción condicional: la pregunta es si el par es el de w; si lo
; es, se suma uno a su cantidad; si no, la identidad.
; firma: simbolo (lista-de (simbolo . natural)) -> (lista-de (simbolo . natural))
(define (tabla-anotada w tabla)
  (map (condicional (lambda (par) (eq? (car par) w))
                    (lambda (par) (cons (car par) (+ (cdr par) 1)))
                    identidad)
       tabla))

(tabla-anotada 'mar '((sol . 2) (mar . 1)))    ; ⇒ ((sol . 2) (mar . 2))
(tabla-anotada 'luna '((sol . 2) (mar . 1)))   ; ⇒ ((sol . 2) (mar . 1))

; El texto entero se lee de izquierda a derecha, con la tabla en cero
; como valor de partida: un plegado por la izquierda de la sección 5.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (simbolo . natural))
(define (frecuencias palabras texto)
  (plegar-izquierda (lambda (tabla w) (tabla-anotada w tabla))
                    (tabla-en-cero palabras)
                    texto))

(frecuencias '(sol mar luna) '(el sol y el mar y el sol del sur))
                                    ; ⇒ ((sol . 2) (mar . 1) (luna . 0))
(frecuencias '(el y) '(el sol y el mar y el sol del sur))
                                    ; ⇒ ((el . 3) (y . 2))
(frecuencias '(sol) '())                       ; ⇒ ((sol . 0))
