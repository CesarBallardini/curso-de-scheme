; fuentes: CA-4.11, CA-4.14, 61A-MT1-1.P2, 61A-MT1-2.P2
;;; propuesto
; factorial es el de la sección 1.8. factoriales, del ejercicio 3-6-09,
; arma la lista de los factoriales de 0, 1, ..., n llamando a factorial
; para cada uno; factoriales-con-el-anterior (la otra solución de
; 3-6-09) lleva el factorial de k y lo multiplica por k + 1 para pasar
; al siguiente. Ya están escritas.
; multiplicaciones-de-factorial: cuántas multiplicaciones hace
; (factorial n).
; multiplicaciones-de-factoriales: cuántas hace (factoriales n).
; multiplicaciones-de-factoriales-con-el-anterior: cuántas hace
; (factoriales-con-el-anterior n).
; (multiplicaciones-de-factorial 4) ; ⇒ 4
; (multiplicaciones-de-factoriales 4) ; ⇒ 10

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> (lista-de natural)
(define (factoriales-desde k n)
  (if (> k n)
      '()
      (cons (factorial k) (factoriales-desde (+ k 1) n))))

; firma: natural -> (lista-de natural)
(define (factoriales n)
  (factoriales-desde 0 n))

; f es el factorial de k.
; firma: natural natural natural -> (lista-de natural)
(define (factoriales-con-el-anterior-desde k f n)
  (if (> k n)
      '()
      (cons f (factoriales-con-el-anterior-desde (+ k 1) (* f (+ k 1)) n))))

; firma: natural -> (lista-de natural)
(define (factoriales-con-el-anterior n)
  (factoriales-con-el-anterior-desde 0 1 n))

; firma: natural -> natural
(define (multiplicaciones-de-factorial n)
  ...)

; firma: natural -> natural
(define (multiplicaciones-de-factoriales n)
  ...)

; firma: natural -> natural
(define (multiplicaciones-de-factoriales-con-el-anterior n)
  ...)
;;; solucion
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> (lista-de natural)
(define (factoriales-desde k n)
  (if (> k n)
      '()
      (cons (factorial k) (factoriales-desde (+ k 1) n))))

; firma: natural -> (lista-de natural)
(define (factoriales n)
  (factoriales-desde 0 n))

; firma: natural natural natural -> (lista-de natural)
(define (factoriales-con-el-anterior-desde k f n)
  (if (> k n)
      '()
      (cons f (factoriales-con-el-anterior-desde (+ k 1) (* f (+ k 1)) n))))

; firma: natural -> (lista-de natural)
(define (factoriales-con-el-anterior n)
  (factoriales-con-el-anterior-desde 0 1 n))

; Una multiplicación por cada llamada que no es el caso base.
; firma: natural -> natural
(define (multiplicaciones-de-factorial n)
  (if (= n 0)
      0
      (+ 1 (multiplicaciones-de-factorial (- n 1)))))

; Los casos de factoriales-desde: cada k de la lista cuesta lo que
; cuesta (factorial k).
; firma: natural natural -> natural
(define (multiplicaciones-de-factoriales-desde k n)
  (if (> k n)
      0
      (+ (multiplicaciones-de-factorial k)
         (multiplicaciones-de-factoriales-desde (+ k 1) n))))

; firma: natural -> natural
(define (multiplicaciones-de-factoriales n)
  (multiplicaciones-de-factoriales-desde 0 n))

; Los casos de factoriales-con-el-anterior-desde: cada llamada que no es
; el caso base multiplica una vez, también la última, que calcula el
; factorial de n + 1. La cuenta no depende de f, y no lo recibe.
; firma: natural natural -> natural
(define (multiplicaciones-de-factoriales-con-el-anterior-desde k n)
  (if (> k n)
      0
      (+ 1 (multiplicaciones-de-factoriales-con-el-anterior-desde (+ k 1) n))))

; firma: natural -> natural
(define (multiplicaciones-de-factoriales-con-el-anterior n)
  (multiplicaciones-de-factoriales-con-el-anterior-desde 0 n))
;;; alternativa por-la-recurrencia
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> (lista-de natural)
(define (factoriales-desde k n)
  (if (> k n)
      '()
      (cons (factorial k) (factoriales-desde (+ k 1) n))))

; firma: natural -> (lista-de natural)
(define (factoriales n)
  (factoriales-desde 0 n))

; firma: natural natural natural -> (lista-de natural)
(define (factoriales-con-el-anterior-desde k f n)
  (if (> k n)
      '()
      (cons f (factoriales-con-el-anterior-desde (+ k 1) (* f (+ k 1)) n))))

; firma: natural -> (lista-de natural)
(define (factoriales-con-el-anterior n)
  (factoriales-con-el-anterior-desde 0 1 n))

; firma: natural -> natural
(define (multiplicaciones-de-factorial n)
  (if (= n 0)
      0
      (+ 1 (multiplicaciones-de-factorial (- n 1)))))

; La lista de 0 a n es la de 0 a n - 1 con el factorial de n al final:
; M(0) = 0 y M(n) = M(n - 1) + n.
; firma: natural -> natural
(define (multiplicaciones-de-factoriales n)
  (if (= n 0)
      0
      (+ (multiplicaciones-de-factoriales (- n 1))
         (multiplicaciones-de-factorial n))))

; Con 0, una multiplicación (la del factorial de 1); cada n más, una más.
; firma: natural -> natural
(define (multiplicaciones-de-factoriales-con-el-anterior n)
  (if (= n 0)
      1
      (+ 1 (multiplicaciones-de-factoriales-con-el-anterior (- n 1)))))
;;; pruebas
; triangular: la forma cerrada n(n + 1)/2 de 3-10-contar-pasos.
(define (triangular n)
  (/ (* n (+ n 1)) 2))
(probar "factorial de 0" (multiplicaciones-de-factorial 0) 0)
(probar "factorial de 1 a 6"
        (map multiplicaciones-de-factorial '(1 2 3 4 5 6))
        '(1 2 3 4 5 6))
(probar "factoriales de 0 a 0" (multiplicaciones-de-factoriales 0) 0)
(probar "factoriales de 0 a 4" (multiplicaciones-de-factoriales 4) 10)
(probar "factoriales: n(n + 1)/2"
        (map multiplicaciones-de-factoriales '(1 2 3 5 10 20 50))
        (map triangular '(1 2 3 5 10 20 50)))
(probar "con el anterior, de 0 a 0" (multiplicaciones-de-factoriales-con-el-anterior 0) 1)
(probar "con el anterior: n + 1"
        (map multiplicaciones-de-factoriales-con-el-anterior '(1 2 3 5 10 20 50))
        '(2 3 4 6 11 21 51))
(probar "las dos listas son iguales" (factoriales 10) (factoriales-con-el-anterior 10))
;;; clasificar
; Del orden de qué crece la cantidad de multiplicaciones, en función de n.
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"(factorial n)"                                ; ⇒ lineal
; Una multiplicación por cada número de n a 1: n.
"(factoriales n), que llama a factorial para cada k" ; ⇒ cuadrático
; 0 + 1 + ... + n = n(n + 1)/2: entre n²/2 y n².
"(factoriales-con-el-anterior n)"              ; ⇒ lineal
; Una por elemento, n + 1.
"la suma 1! + 2! + ... + n!, llamando a factorial para cada término" ; ⇒ cuadrático
; La misma cuenta que factoriales: la suma no cambia cuántas veces se multiplica.
"la misma suma, llevando el factorial anterior en un acumulador" ; ⇒ lineal
; Cada término sale del anterior con una multiplicación.
"(* (factorial 10) n)"                         ; ⇒ constante
; Diez multiplicaciones para el factorial y una más, sea cual sea n.
"n! + (n!)^n, que multiplica n veces por el factorial de n, calculado de nuevo cada vez" ; ⇒ cuadrático
; Cada uno de los n factores cuesta n multiplicaciones, y una más para multiplicarlo: n(n + 1), más las n del primer sumando.
;;; clasificar
; (suma-de-valores n) suma (f n), (f (- n 1)), ..., (f 1), con una
; llamada a f para cada k. ¿Es cierto lo que dice cada fila sobre la
; cantidad de pasos de (suma-de-valores n)?
; opciones: verdadero, falso
"Si f hace siempre la misma cantidad de pasos, suma-de-valores es lineal." ; ⇒ verdadero
; n llamadas, cada una con una cantidad fija de pasos más los de f, que tampoco depende de n.
"Si (f k) es lineal en k, suma-de-valores es lineal." ; ⇒ falso
; Los pasos de f suman 1 + 2 + ... + n, del orden de n²: cuadrática.
"Si (f k) es lineal en k, suma-de-valores es cuadrática." ; ⇒ verdadero
; Es la cuenta de factoriales: f es factorial.
"Sea como sea f, suma-de-valores es por lo menos lineal." ; ⇒ verdadero
; Hace n llamadas a sí misma, cada una con una suma, aunque f no haga nada.
"Si (f k) es logarítmica en k, suma-de-valores es logarítmica." ; ⇒ falso
; Ya las n llamadas a suma-de-valores son lineales, y los pasos de f suman log 1 + log 2 + ... + log n, del orden de n log n.
"Si (f k) es exponencial en k, suma-de-valores es exponencial." ; ⇒ verdadero
; 2¹ + 2² + ... + 2ⁿ = 2ⁿ⁺¹ − 2: el último término pesa más que todos los demás juntos.
