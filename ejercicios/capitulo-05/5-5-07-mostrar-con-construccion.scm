; fuentes: ML-6.58, ML-6.60, ML-6.61, ML-6.66, ML-6.67
;;; contexto
; componer, construccion, seccion-izquierda, seccion-derecha y suma, de
; la sección 5.5; igual-a, de la 5.3; alguno? y todos?, de la 5.4;
; sin-el-ultimo, del ejercicio 5-2-12.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-el-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-el-ultimo (cdr l)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (cubo x)
  (* x x x))

(define cortos '(1 2 3))
(define notas '(7 4 9 10 5))
(define numeros '(1 4 9 16 25))
(define muestras '(1 2 3 57 99 100 250))
(define dias '(27 28 30 31 32))
;;; predecir
; Predecir el valor de cada expresión. Si da un error, la respuesta es
; error.
(map (construccion (lambda (x) x) cuadrado cubo) cortos)
                                               ; ⇒ ((1 1 1) (2 4 8) (3 9 27))
; Una fila por número: el número, su cuadrado y su cubo, como en el ejemplo 5-5-construccion.
((seccion-izquierda map cuadrado) cortos)      ; ⇒ (1 4 9)
; La sección fija la función de map y espera la lista.
((construccion (seccion-izquierda map (lambda (x) x))
               (seccion-izquierda map cuadrado)
               (seccion-izquierda map cubo))
 cortos)                                       ; ⇒ ((1 2 3) (1 4 9) (1 8 27))
; Ahora cada función recibe la lista entera: una fila por función. Es la tabla de la primera fila, traspuesta.
((construccion suma length) '(2 4 9))          ; ⇒ (15 3)
; La suma y el largo de la misma lista, en una lista de dos.
((componer (seccion-izquierda apply /) (construccion suma length)) '(2 4 9))
                                               ; ⇒ 5
; apply / divide el primero de (15 3) por el segundo: el promedio.
((componer / (construccion suma length)) '(2 4 9))
                                               ; ⇒ error
; / recibe un solo argumento, la lista (15 3), y no un número: la construcción da una lista, y hace falta apply para repartirla en dos argumentos.
((componer (seccion-izquierda apply /) (construccion suma length)) '())
                                               ; ⇒ error
; La suma de la vacía es 0 y su largo también: (/ 0 0) divide por cero.
((construccion cdr sin-el-ultimo) '(1 4 9 16)) ; ⇒ ((4 9 16) (1 4 9))
; La lista sin el primero y la lista sin el último: cada elemento queda alineado con el anterior.
(map - '(4 9 16) '(1 4 9))                     ; ⇒ (3 5 7)
; map de dos listas resta posición a posición: cada uno menos el anterior.
((componer (seccion-izquierda apply (lambda (a b) (map - a b)))
           (construccion sin-el-ultimo cdr))
 '(1 4 9 16))                                  ; ⇒ (-3 -5 -7)
; Las dos funciones de la construcción, al revés: cada uno menos el siguiente.
((seccion-izquierda apply (seccion-izquierda map -)) '((4 9) (1 4)))
                                               ; ⇒ error
; apply le pasa dos listas a la sección, que recibe un solo argumento.
((construccion cdr sin-el-ultimo) '(7))        ; ⇒ (() ())
; Con un solo número no hay ninguna diferencia: las dos listas quedan vacías.
((construccion (seccion-derecha > 2) (seccion-derecha < 100)) 150)
                                               ; ⇒ (#t #f)
; 150 es mayor que 2, pero no es menor que 100.
((construccion (seccion-izquierda > 2) (seccion-izquierda < 100)) 50)
                                               ; ⇒ (#f #f)
; Con la sección del otro lado, las preguntas son (> 2 50) y (< 100 50): las dos al revés.
(todos? (lambda (x) x) '(#t #f))               ; ⇒ #f
; La pregunta es el elemento mismo: todos? responde si todos son verdaderos.
(apply and '(#t #f))                           ; ⇒ error
; and es una forma especial, no un procedimiento: no se puede pasar como argumento. Por eso se pregunta con todos?.
((construccion (igual-a 28) (igual-a 29) (igual-a 30) (igual-a 31)) 30)
                                               ; ⇒ (#f #f #t #f)
; Cuatro preguntas, una por número; solo la tercera dice que sí.
(alguno? (lambda (x) x) '(#f #f #t #f))        ; ⇒ #t
; alguno? se detiene en el primer verdadero y lo devuelve.
(memv 30 '(28 29 30 31))                       ; ⇒ (30 31)
; La misma pregunta sin construcción: memv devuelve la cola desde el 30, que cuenta como verdadero.
;;; escribir
; Escribir cada expresión con componer, construccion, las secciones y
; map, sin definir funciones nuevas con nombre.
; ? La tabla traspuesta de cortos con los números, sus dobles y sus
;   opuestos: ((1 2 3) (2 4 6) (-1 -2 -3)).
((construccion (seccion-izquierda map (lambda (x) x))
               (seccion-izquierda map (seccion-izquierda * 2))
               (seccion-izquierda map -))
 cortos)
; Una sección de map por columna: cada una recibe la lista entera.
; ? La diferencia entre la nota más alta y la más baja de notas, como
;   una composición aplicada a notas: apply - después de una construcción
;   del máximo y el mínimo.
((componer (seccion-izquierda apply -)
           (construccion (seccion-izquierda apply max) (seccion-izquierda apply min)))
 notas)
; La construcción da (10 4), y apply - resta el segundo del primero: 6.
; ? Las primeras diferencias de numeros, (3 5 7 9): una composición
;   aplicada a numeros, con una construcción de cdr y sin-el-ultimo y
;   map de dos listas.
((componer (seccion-izquierda apply (lambda (a b) (map - a b)))
           (construccion cdr sin-el-ultimo))
 numeros)
; Las diferencias de los cuadrados son los impares, desde el 3.
; ? Para cada número de muestras, si es mayor que 2 y menor que 100: con
;   map, todos?, una construcción de dos secciones y componer.
(map (componer (seccion-izquierda todos? (lambda (x) x))
               (construccion (seccion-derecha > 2) (seccion-derecha < 100)))
     muestras)
; Da (#f #f #t #t #t #f #f): 2 y 100 quedan afuera, porque las comparaciones son estrictas.
; ? Para cada número de dias, si es 28, 29, 30 o 31: con map, alguno?,
;   una construcción de cuatro igual-a y componer.
(map (componer (seccion-izquierda alguno? (lambda (x) x))
               (construccion (igual-a 28) (igual-a 29) (igual-a 30) (igual-a 31)))
     dias)
; Da (#f #t #t #t #f): la construcción pregunta las cuatro cosas, y alguno? junta las respuestas.
