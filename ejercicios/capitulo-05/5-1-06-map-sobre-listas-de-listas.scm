; fuentes: ML-6.1, ML-6.2, ML-6.3, ML-6.4, ML-6.5, ML-6.6, ML-6.7, ML-6.8, ML-6.9, ML-6.10, ML-6.11, ML-6.18
; Escribir cada pedido como una sola expresión con map, anidado cuando
; hace falta, y con lambda donde la función que se aplica no tiene nombre.
; Las funciones con nombre y los datos están en el contexto.
;;; contexto
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; sin-todos y sin-repetidos, del ejercicio 3-8-01.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; cardinal, del ejemplo 3-8-conjuntos.
; firma: (conjunto-de a) -> natural
(define (cardinal s)
  (length s))

; Las expresiones aritméticas de la sección 4.6, con su barrera y valor.
; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))))

; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      (valor-de-operacion (operador e)
                          (valor (primer-operando e))
                          (valor (segundo-operando e)))))

; El empleado de la sección 4.1: (empleado nombre apellido tarifa horas).
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: empleado -> numero
(define (sueldo e)
  (* (empleado-tarifa e) (empleado-horas e)))

; Una matriz es una lista de filas; un arreglo de tres dimensiones, una
; lista de matrices.
(define angulos '((0.5 1.0) (1.5 2.0)))
(define bloque '(((1 2) (3 4)) ((5 6) (7 8))))
(define tablero '((#t #f #f) (#f #t #f)))
(define comidas '((pan queso) (sopa) (flan con dulce)))
(define bolsas '((a b a) (c c c) () (d e d f)))
(define chicos '(0 3 5 1))
(define conjuntos '((rojo verde) () (x y z w)))
(define expresiones '(7 (+ 1 2) (* (- 5 3) 4) (/ 9 6)))
(define plantel
  (list (crea-empleado "Lucía" "Sosa" 2000 100)
        (crea-empleado "Pedro" "Luna" 3000 80)
        (crea-empleado "Inés" "Vera" 2500 120)))
;;; escribir
; ? El seno de cada número de la matriz angulos (sin es una primitiva de
;   Scheme).
(map (lambda (fila) (map sin fila)) angulos)
; Una matriz es una lista de filas: el map de afuera recorre las filas, y el de adentro, los números de cada fila. La función del map de afuera no tiene nombre: es la lambda que recibe una fila y devuelve la fila de senos.
; ? El cuadrado de cada número del arreglo de tres dimensiones bloque.
(map (lambda (m) (map (lambda (fila) (map cuadrado fila)) m)) bloque)
; Tres dimensiones, tres map: uno recorre las matrices, otro las filas de cada matriz y el último los números de cada fila. Es la expresión de la fila anterior, con cuadrado en lugar de sin, envuelta en un map más.
; ? El primer elemento de cada lista de comidas.
(map car comidas)
; car ya es la función que se aplica a cada lista: no hace falta una lambda. Es primeros-de-cada-una del ejemplo 3-5-primeros, sin recursión.
; ? Cada lista de bolsas convertida en conjunto, con sin-repetidos.
(map sin-repetidos bolsas)
; Cada elemento de bolsas es una lista, y sin-repetidos la convierte en conjunto. La lista vacía ya es un conjunto.
; ? La matriz tablero con cada booleano negado.
(map (lambda (fila) (map not fila)) tablero)
; Otra vez dos niveles, como el seno: not es la función de adentro.
; ? Cada lista de comidas al revés.
(map reverse comidas)
; reverse da vuelta una lista; map la aplica a cada una. El orden de las listas no cambia, solo el de sus elementos.
; ? El factorial de cada número de chicos.
(map factorial chicos)
; Un solo nivel: chicos es una lista de números.
; ? El cardinal de cada conjunto de conjuntos.
(map cardinal conjuntos)
; Con conjuntos sin repetidos el cardinal es el largo, así que (map length conjuntos) da lo mismo; cardinal dice qué se cuenta.
; ? El largo de cada lista de comidas.
(map length comidas)
; length es una primitiva: se pasa como cualquier otra función.
; ? Para cada expresión de expresiones, si es una constante.
(map constante? expresiones)
; Solo la primera, el 7, es una constante: las demás son operaciones.
; ? El valor de cada expresión de expresiones.
(map valor expresiones)
; valor ya sabe calcular una expresión entera; map la aplica a cada una. (/ 9 6) vale 3/2, exacto.
; ? El apellido de cada empleado de plantel.
(map empleado-apellido plantel)
; Un selector es una función de un argumento, como cualquier otra: map lo aplica a cada registro.
; ? El sueldo de cada empleado de plantel.
(map sueldo plantel)
; sueldo usa los selectores de la tarifa y las horas; map no necesita saber cómo está hecho un empleado.
