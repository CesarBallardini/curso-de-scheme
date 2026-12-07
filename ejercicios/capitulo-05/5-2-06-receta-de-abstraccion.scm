; fuentes: HtDP2e-ej-236, HtDP2e-ej-235, 61A-H2.2, CS2500-S23-Lab9-5
;;; propuesto
; La receta de abstracción, tres veces. Las funciones dadas están
; escritas con recursión, como en el capítulo 3.
; A. sucesores y aumentados-en-cinco difieren en un número. Escribir
;    aumentados-en, que recibe ese número como parámetro; redefinir las
;    dos con ella, en una línea cada una, y escribir también en una línea
;    disminuidos-en-dos: cada número, menos 2.
; B. cuadrados y palabras-invertidas difieren en lo que se le hace a
;    cada elemento. Escribir mapeo, que recibe esa función como
;    parámetro, y redefinir las dos con ella.
; C. Con contiene?, de la sección 3.1, escribir contiene-perro? y
;    contiene-gato? en una línea cada una.
; (aumentados-en 10 '(1 2 3)) ; ⇒ (11 12 13)

; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  (if (null? l)
      '()
      (cons (+ (car l) 1)
            (sucesores (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (aumentados-en-cinco l)
  (if (null? l)
      '()
      (cons (+ (car l) 5)
            (aumentados-en-cinco (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l))
            (cuadrados (cdr l)))))

; invertida: la cadena con sus caracteres en el orden inverso.
; firma: cadena -> cadena
(define (invertida palabra)
  (list->string (reverse (string->list palabra))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (palabras-invertidas l)
  (if (null? l)
      '()
      (cons (invertida (car l))
            (palabras-invertidas (cdr l)))))

; contiene?, de la sección 3.1: si x es uno de los elementos de l.
; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (cond ((null? l) #f)
        (else (or (equal? x (car l))
                  (contiene? x (cdr l))))))

; A.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (aumentados-en n l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (aumentados-en-cinco l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (disminuidos-en-dos l)
  ...)

; B.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (palabras-invertidas l)
  ...)

; C.
; firma: (lista-de cadena) -> booleano
(define (contiene-perro? l)
  ...)

; firma: (lista-de cadena) -> booleano
(define (contiene-gato? l)
  ...)
;;; solucion
; firma: cadena -> cadena
(define (invertida palabra)
  (list->string (reverse (string->list palabra))))

; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (cond ((null? l) #f)
        (else (or (equal? x (car l))
                  (contiene? x (cdr l))))))

; A. Lo que cambiaba, 1 o 5, es el parámetro n. La llamada recursiva
; pasa el mismo n.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (aumentados-en n l)
  (if (null? l)
      '()
      (cons (+ (car l) n)
            (aumentados-en n (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  (aumentados-en 1 l))

; firma: (lista-de numero) -> (lista-de numero)
(define (aumentados-en-cinco l)
  (aumentados-en 5 l))

; Restar 2 es sumar -2: no hace falta otra abstracción.
; firma: (lista-de numero) -> (lista-de numero)
(define (disminuidos-en-dos l)
  (aumentados-en -2 l))

; B. Lo que cambiaba es una función, el cuadrado o invertida: el
; parámetro f es un procedimiento.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; El cuadrado no tiene nombre: va una lambda.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (mapeo (lambda (x) (* x x)) l))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (palabras-invertidas l)
  (mapeo invertida l))

; C. Cada búsqueda particular fija el valor buscado.
; firma: (lista-de cadena) -> booleano
(define (contiene-perro? l)
  (contiene? "perro" l))

; firma: (lista-de cadena) -> booleano
(define (contiene-gato? l)
  (contiene? "gato" l))
;;; alternativa con-map
; firma: cadena -> cadena
(define (invertida palabra)
  (list->string (reverse (string->list palabra))))

; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (cond ((null? l) #f)
        (else (or (equal? x (car l))
                  (contiene? x (cdr l))))))

; La abstracción de A ya existe: es map, con una lambda que ve a n.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (aumentados-en n l)
  (map (lambda (x) (+ x n)) l))

; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  (aumentados-en 1 l))

; firma: (lista-de numero) -> (lista-de numero)
(define (aumentados-en-cinco l)
  (aumentados-en 5 l))

; firma: (lista-de numero) -> (lista-de numero)
(define (disminuidos-en-dos l)
  (aumentados-en -2 l))

; Y la de B es map misma: mapeo es otro nombre del mismo procedimiento.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define mapeo map)

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (map (lambda (x) (* x x)) l))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (palabras-invertidas l)
  (map invertida l))

; firma: (lista-de cadena) -> booleano
(define (contiene-perro? l)
  (contiene? "perro" l))

; firma: (lista-de cadena) -> booleano
(define (contiene-gato? l)
  (contiene? "gato" l))
;;; pruebas
(probar "A: aumentados-en 10" (aumentados-en 10 '(1 2 3)) '(11 12 13))
(probar "A: aumentados-en, la lista vacía" (aumentados-en 7 '()) '())
(probar "A: aumentados-en un racional" (aumentados-en 1/2 '(0 1/2)) '(1/2 1))
(probar "A: aumentados-en un negativo" (aumentados-en -10 '(10 3)) '(0 -7))
(probar "A: sucesores" (sucesores '(0 -1 41)) '(1 0 42))
(probar "A: aumentados-en-cinco" (aumentados-en-cinco '(1 2 -5)) '(6 7 0))
(probar "A: disminuidos-en-dos" (disminuidos-en-dos '(2 10 0)) '(0 8 -2))
(probar "A: disminuidos-en-dos, la lista vacía" (disminuidos-en-dos '()) '())
(probar "B: mapeo con abs" (mapeo abs '(-3 0 4)) '(3 0 4))
(probar "B: mapeo con una lambda" (mapeo (lambda (x) (list x x)) '(a b)) '((a a) (b b)))
(probar "B: mapeo con un predicado" (mapeo even? '(1 2 3)) '(#f #t #f))
(probar "B: mapeo de la lista vacía" (mapeo - '()) '())
(probar "B: cuadrados" (cuadrados '(1 -2 3/2)) '(1 4 9/4))
(probar "B: palabras-invertidas" (palabras-invertidas '("sol" "luna" "a" "")) '("los" "anul" "a" ""))
(probar "B: una palabra capicúa" (palabras-invertidas '("neuquen")) '("neuquen"))
(probar "C: contiene-perro?, sí" (contiene-perro? '("gato" "perro" "loro")) #t)
(probar "C: contiene-perro?, no" (contiene-perro? '("perros" "gato")) #f)
(probar "C: contiene-gato?, sí" (contiene-gato? '("pez" "gato")) #t)
(probar "C: contiene-gato?, no" (contiene-gato? '("perro")) #f)
(probar "C: la lista vacía" (contiene-gato? '()) #f)
(probar-error "B: mapeo con algo que no es una función" (mapeo 3 '(1 2)))
;;; clasificar
; Para cada par de funciones, decidir si conviene escribir una abstracción
; nueva con la receta (abstraer) o si el patrón que comparten ya es el de
; map, y alcanza con usarlo con una lambda (usar map).
; opciones: abstraer, usar map
"dobles (cada número por 2) y opuestos (cada número cambiado de signo)" ; ⇒ usar map
; Las dos devuelven una lista del mismo largo, y cada elemento sale solo del elemento de la misma posición: es el patrón de map. (map (lambda (x) (* 2 x)) l) y (map - l).
"suma y producto de los números de una lista" ; ⇒ abstraer
; Las dos devuelven un número, no una lista: map no sirve. Difieren en la operación y en el valor de la lista vacía (0 y 1); esa abstracción es plegar-derecha, de la sección 5.6.
"longitudes (el largo de cada cadena) e iniciales (el primer carácter de cada cadena)" ; ⇒ usar map
; (map string-length l) y (map (lambda (s) (string-ref s 0)) l).
"contiene-perro? y contiene-gato?" ; ⇒ abstraer
; Devuelven un booleano y difieren en un valor, la cadena buscada: la abstracción es contiene?, con el valor como parámetro.
"minimo y maximo de una lista no vacía de números" ; ⇒ abstraer
; Devuelven un número. Difieren en la comparación, < o >: el ejercicio 5-2-12 las abstrae.
"pares (los números pares de una lista) e impares (los impares)" ; ⇒ abstraer
; El resultado puede ser más corto que la lista: map siempre da uno por cada elemento. La abstracción, con el predicado como parámetro, es filtrar, de la sección 5.4.
"sucesores y aumentados-en-cinco" ; ⇒ usar map
; La parte A las abstrae en aumentados-en, pero aumentados-en es map con una lambda que suma n: (map (lambda (x) (+ x n)) l).
"los nombres y los legajos de una lista de alumnos, registros de la sección 4.1" ; ⇒ usar map
; (map alumno-nombre l) y (map alumno-legajo l): cada selector es la función que se aplica a cada elemento.
