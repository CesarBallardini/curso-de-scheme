; fuentes: 61A-H2.X, 61A-L6.1b, ROJ-P5, BB-ej-3.1ii
;;; propuesto
; A. Escribir una sola expresión, sin define, letrec ni let con nombre,
;    cuyo valor sea el factorial de 10. El define del bloque solo le pone
;    nombre al resultado, para las pruebas: la expresión no puede usarlo.
; B. Escribir mapeo-anonimo, que recibe una función y una lista y
;    devuelve la lista de los resultados, como map. Su cuerpo es una sola
;    expresión: un procedimiento de tres argumentos que se recibe a sí
;    mismo, además de la función y la lista, sin llamar a mapeo-anonimo
;    ni a map.
;    (mapeo-anonimo (lambda (x) (* x x)) '(1 2 3))   ; ⇒ (1 4 9)

; firma: natural
(define factorial-de-10
  ...)

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-anonimo f l)
  ...)
;;; solucion
; El número 10 entra como argumento de una lambda de n, y adentro, el
; procedimiento que se recibe a sí mismo calcula el factorial de n.
; firma: natural
(define factorial-de-10
  ((lambda (n)
     ((lambda (fact) (fact fact n))
      (lambda (propio k)
        (if (= k 0)
            1
            (* k (propio propio (- k 1)))))))
   10))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-anonimo f l)
  ((lambda (recorrido) (recorrido recorrido f l))
   (lambda (propio f l)
     (if (null? l)
         '()
         (cons (f (car l)) (propio propio f (cdr l)))))))
;;; alternativa con-z
; Con el combinador z escrito adentro de la expresión, cada fábrica tiene
; la forma de una definición recursiva común. z da funciones de un
; argumento: la del mapeo recibe la lista, y la función queda libre,
; ligada por el parámetro f de mapeo-anonimo.
; firma: natural
(define factorial-de-10
  (((lambda (f)
      ((lambda (g) (g g))
       (lambda (g) (f (lambda (x) ((g g) x))))))
    (lambda (fact)
      (lambda (n)
        (if (= n 0)
            1
            (* n (fact (- n 1)))))))
   10))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-anonimo f l)
  (((lambda (fabrica)
      ((lambda (g) (g g))
       (lambda (g) (fabrica (lambda (x) ((g g) x))))))
    (lambda (mapeo)
      (lambda (l)
        (if (null? l)
            '()
            (cons (f (car l)) (mapeo (cdr l)))))))
   l))
;;; alternativa de-sicp
; La forma de Structure and Interpretation of Computer Programs
; (ejercicio 4.21): el factorial que se recibe a sí mismo, sin la lambda
; de n afuera, y el mapeo currificado, que se aplica a sí mismo y después
; a la lista.
; firma: natural
(define factorial-de-10
  ((lambda (fact) (fact fact 10))
   (lambda (ft k)
     (if (= k 1)
         1
         (* k (ft ft (- k 1)))))))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-anonimo f l)
  (((lambda (m) (m m))
    (lambda (propio)
      (lambda (l)
        (if (null? l)
            '()
            (cons (f (car l)) ((propio propio) (cdr l)))))))
   l))
;;; pruebas
(probar "el factorial de 10"
        factorial-de-10
        3628800)
(probar "mapeo-anonimo con el cuadrado"
        (mapeo-anonimo (lambda (x) (* x x)) '(1 2 3))
        '(1 4 9))
(probar "mapeo-anonimo de la lista vacía"
        (mapeo-anonimo car '())
        '())
(probar "mapeo-anonimo con car, sobre una lista de listas"
        (mapeo-anonimo car '((a b) (c) (d e f)))
        '(a c d))
(probar "mapeo-anonimo da lo mismo que map"
        (mapeo-anonimo (lambda (s) (string-append s "!")) '("hola" "chau"))
        (map (lambda (s) (string-append s "!")) '("hola" "chau")))
