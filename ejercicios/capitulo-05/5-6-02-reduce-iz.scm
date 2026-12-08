; fuentes: FRSF-parcial-2C2022-ej3, HtDP2e-ej-507, CS3-sp05-mt2-P1, UA-P06-E3a
;;; propuesto
; reduccion-izquierda recibe una función f de dos argumentos y devuelve
; una función de un argumento, una lista no vacía. Esa función aplica f
; a los dos primeros elementos; después, al resultado y al tercero; y
; así hasta el último. Con un solo elemento, lo devuelve. Con recursión
; de cola: ninguna cuenta queda pendiente.
; ((reduccion-izquierda +) '(1 2 3 4 10))      ; ⇒ 20
; ((reduccion-izquierda max) '(3 5 1 8 6 7))   ; ⇒ 8
; ((reduccion-izquierda -) '(10 4 3))          ; ⇒ 3

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  ...)
;;; solucion
; Como sugiere la cátedra: los dos primeros se reemplazan por f de ellos,
; y la lista, un elemento más corta, se reduce otra vez con la misma
; función. La llamada a la función reductora es lo último que se hace.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        ((reduccion-izquierda f) (cons (f (car l) (cadr l)) (cddr l))))))
;;; alternativa con-acumulador
; El resultado parcial en un parámetro propio, como en la sección 3.7:
; empieza en el primer elemento y recorre el resto.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l)
    (let reducida ((acumulado (car l)) (resto (cdr l)))
      (if (null? resto)
          acumulado
          (reducida (f acumulado (car resto)) (cdr resto))))))
;;; alternativa con-plegar-izquierda
; Es plegar-izquierda con el primer elemento como valor de partida.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))
;;; pruebas
(probar "devuelve un procedimiento" (procedure? (reduccion-izquierda +)) #t)
(probar "la suma de la cátedra" ((reduccion-izquierda +) '(1 2 3 4 10)) 20)
(probar "el máximo de la cátedra" ((reduccion-izquierda max) '(3 5 1 8 6 7)) 8)
(probar "listas unidas con append"
        ((reduccion-izquierda append) '((3 5) (1 8 6) (7 15 10)))
        '(3 5 1 8 6 7 15 10))
(probar "un solo elemento" ((reduccion-izquierda +) '(42)) 42)
(probar "un solo elemento, sin aplicar f" ((reduccion-izquierda car) '(sol)) 'sol)
(probar "la resta va de izquierda a derecha" ((reduccion-izquierda -) '(10 4 3)) 3)
(probar "la división también" ((reduccion-izquierda /) '(120 2 3 4)) 5)
(probar "list muestra el anidamiento" ((reduccion-izquierda list) '(1 2 3 4)) '(((1 2) 3) 4))
(probar "una lambda que se queda con el segundo" ((reduccion-izquierda (lambda (a b) b)) '(x y z)) 'z)
(probar "una lambda que se queda con el primero" ((reduccion-izquierda (lambda (a b) a)) '(x y z)) 'x)
(probar "cadenas" ((reduccion-izquierda string-append) '("re" "du" "cir")) "reducir")
(probar "dos funciones a la vez, cada una con su f"
        (let ((sumadora (reduccion-izquierda +))
              (restadora (reduccion-izquierda -)))
          (list (sumadora '(9 3 1)) (restadora '(9 3 1))))
        '(13 5))
