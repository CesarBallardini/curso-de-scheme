; fuentes: CA-ej-choose-recursivo, CA-4.17, CA-12.5, L4-ej14, L4-ej15
;;; propuesto
; cantidad-de-combinaciones: cuántas maneras hay de elegir k elementos de
; la lista l, sin importar el orden: o el primero está entre los
; elegidos, o no está.
; multiplicaciones-de-factorial: cuántas multiplicaciones hace factorial.
; multiplicaciones-de-binomial: cuántas hace binomial (las de sus tres
; factoriales y la de multiplicarlos).
; producto-por-intervalo: a · m · (m + 1) ⋯ n, iterativa (1 si m > n).
; producto-de-intervalo: m · (m + 1) ⋯ n.
; binomial-por-productos: C(n, k) como (n - k + 1) ⋯ n dividido por 1 ⋯ k.
; multiplicaciones-de-producto-por-intervalo y
; multiplicaciones-de-binomial-por-productos: sus multiplicaciones.
; (cantidad-de-combinaciones 2 '(a b c d)) ; ⇒ 6
; (multiplicaciones-de-binomial 10 4)       ; ⇒ 21
; (binomial-por-productos 10 4)             ; ⇒ 210

; Ya están escritas, del ejemplo 3-10-pascal.
; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> natural
(define (binomial n k)
  (/ (factorial n) (* (factorial k) (factorial (- n k)))))

; firma: natural (lista-de a) -> natural
(define (cantidad-de-combinaciones k l)
  ...)

; firma: natural -> natural
(define (multiplicaciones-de-factorial n)
  ...)

; firma: natural natural -> natural
(define (multiplicaciones-de-binomial n k)
  ...)

; firma: natural natural natural -> natural
(define (producto-por-intervalo a m n)
  ...)

; firma: natural natural -> natural
(define (producto-de-intervalo m n)
  ...)

; firma: natural natural -> natural
(define (binomial-por-productos n k)
  ...)

; firma: natural natural -> natural
(define (multiplicaciones-de-producto-por-intervalo m n)
  ...)

; firma: natural natural -> natural
(define (multiplicaciones-de-binomial-por-productos n k)
  ...)
;;; solucion
; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> natural
(define (binomial n k)
  (/ (factorial n) (* (factorial k) (factorial (- n k)))))

; Elegir ninguno se puede de una sola manera; de la vacía no se puede
; elegir ninguno más. Si no, con el primero (faltan k - 1 del resto) o
; sin él (faltan k del resto).
; firma: natural (lista-de a) -> natural
(define (cantidad-de-combinaciones k l)
  (cond ((= k 0) 1)
        ((null? l) 0)
        (else (+ (cantidad-de-combinaciones (- k 1) (cdr l))
                 (cantidad-de-combinaciones k (cdr l))))))

; La gemela de factorial: 0 en el caso base, 1 más en los demás.
; firma: natural -> natural
(define (multiplicaciones-de-factorial n)
  (if (= n 0)
      0
      (+ 1 (multiplicaciones-de-factorial (- n 1)))))

; Las de los tres factoriales, y una más para multiplicar dos de ellos.
; firma: natural natural -> natural
(define (multiplicaciones-de-binomial n k)
  (+ (multiplicaciones-de-factorial n)
     (multiplicaciones-de-factorial k)
     (multiplicaciones-de-factorial (- n k))
     1))

; Invariante: (producto-por-intervalo a m n) = a · m · (m + 1) ⋯ n.
; firma: natural natural natural -> natural
(define (producto-por-intervalo a m n)
  (if (> m n)
      a
      (producto-por-intervalo (* a m) (+ m 1) n)))

; firma: natural natural -> natural
(define (producto-de-intervalo m n)
  (producto-por-intervalo 1 m n))

; firma: natural natural -> natural
(define (binomial-por-productos n k)
  (/ (producto-de-intervalo (+ (- n k) 1) n)
     (producto-de-intervalo 1 k)))

; Una multiplicación por cada número del intervalo.
; firma: natural natural -> natural
(define (multiplicaciones-de-producto-por-intervalo m n)
  (if (> m n)
      0
      (+ 1 (multiplicaciones-de-producto-por-intervalo (+ m 1) n))))

; firma: natural natural -> natural
(define (multiplicaciones-de-binomial-por-productos n k)
  (+ (multiplicaciones-de-producto-por-intervalo (+ (- n k) 1) n)
     (multiplicaciones-de-producto-por-intervalo 1 k)))
;;; alternativa por-la-simetria
; C(n, k) = C(n, n - k): se elige el menor de k y n - k, y el producto de
; arriba es más corto. Las multiplicaciones son 2 · min(k, n - k).
; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> natural
(define (binomial n k)
  (/ (factorial n) (* (factorial k) (factorial (- n k)))))

; firma: natural (lista-de a) -> natural
(define (cantidad-de-combinaciones k l)
  (cond ((= k 0) 1)
        ((null? l) 0)
        (else (+ (cantidad-de-combinaciones (- k 1) (cdr l))
                 (cantidad-de-combinaciones k (cdr l))))))

; firma: natural -> natural
(define (multiplicaciones-de-factorial n)
  (if (= n 0)
      0
      (+ 1 (multiplicaciones-de-factorial (- n 1)))))

; firma: natural natural -> natural
(define (multiplicaciones-de-binomial n k)
  (+ (multiplicaciones-de-factorial n)
     (multiplicaciones-de-factorial k)
     (multiplicaciones-de-factorial (- n k))
     1))

; firma: natural natural natural -> natural
(define (producto-por-intervalo a m n)
  (if (> m n)
      a
      (producto-por-intervalo (* a m) (+ m 1) n)))

; firma: natural natural -> natural
(define (producto-de-intervalo m n)
  (producto-por-intervalo 1 m n))

; firma: natural natural -> natural
(define (binomial-por-productos n k)
  (let ((j (min k (- n k))))
    (/ (producto-de-intervalo (+ (- n j) 1) n)
       (producto-de-intervalo 1 j))))

; firma: natural natural -> natural
(define (multiplicaciones-de-producto-por-intervalo m n)
  (if (> m n)
      0
      (+ 1 (multiplicaciones-de-producto-por-intervalo (+ m 1) n))))

; La cuenta sigue a la función: los mismos intervalos.
; firma: natural natural -> natural
(define (multiplicaciones-de-binomial-por-productos n k)
  (let ((j (min k (- n k))))
    (+ (multiplicaciones-de-producto-por-intervalo (+ (- n j) 1) n)
       (multiplicaciones-de-producto-por-intervalo 1 j))))
;;; pruebas
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))
(probar "combinaciones: 2 de 4" (cantidad-de-combinaciones 2 '(a b c d)) 6)
(probar "combinaciones: ninguno" (cantidad-de-combinaciones 0 '(a b c)) 1)
(probar "combinaciones: todos" (cantidad-de-combinaciones 3 '(a b c)) 1)
(probar "combinaciones: más de los que hay" (cantidad-de-combinaciones 4 '(a b c)) 0)
(probar "combinaciones: de la vacía" (cantidad-de-combinaciones 0 '()) 1)
(probar "combinaciones: como el binomial"
        (cantidad-de-combinaciones 5 (intervalo 1 12))
        (binomial 12 5))
(probar "combinaciones: como el triángulo"
        (cantidad-de-combinaciones 7 (intervalo 1 14))
        (elemento-de-pascal 14 7))
(probar "multiplicaciones del factorial" (multiplicaciones-de-factorial 6) 6)
(probar "multiplicaciones del factorial de 0" (multiplicaciones-de-factorial 0) 0)
(probar "multiplicaciones del binomial (10 4)" (multiplicaciones-de-binomial 10 4) 21)
(probar "multiplicaciones del binomial: 2n + 1"
        (multiplicaciones-de-binomial 30 7)
        61)
(probar "producto-por-intervalo: el invariante"
        (producto-por-intervalo 5 3 6)
        (* 5 3 4 5 6))
(probar "producto-de-intervalo" (producto-de-intervalo 3 6) 360)
(probar "producto-de-intervalo vacío" (producto-de-intervalo 5 4) 1)
(probar "producto-de-intervalo: el factorial" (producto-de-intervalo 1 10) (factorial 10))
(probar "binomial-por-productos (10 4)" (binomial-por-productos 10 4) 210)
(probar "binomial-por-productos: ninguno" (binomial-por-productos 9 0) 1)
(probar "binomial-por-productos: todos" (binomial-por-productos 9 9) 1)
(probar "binomial-por-productos: manos de póquer" (binomial-por-productos 52 5) 2598960)
(probar "binomial-por-productos: como binomial"
        (binomial-por-productos 40 20)
        (binomial 40 20))
(probar "multiplicaciones de producto-por-intervalo"
        (multiplicaciones-de-producto-por-intervalo 3 6)
        4)
(probar "multiplicaciones de producto-por-intervalo vacío"
        (multiplicaciones-de-producto-por-intervalo 7 6)
        0)
(probar "multiplicaciones de binomial-por-productos (10 4)"
        (multiplicaciones-de-binomial-por-productos 10 4)
        8)
(probar "binomial-por-productos multiplica menos que binomial"
        (< (multiplicaciones-de-binomial-por-productos 100 3)
           (multiplicaciones-de-binomial 100 3))
        #t)
;;; contexto
; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

; firma: natural natural -> natural
(define (sumas-de-elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      0
      (+ 1
         (sumas-de-elemento-de-pascal (- n 1) (- k 1))
         (sumas-de-elemento-de-pascal (- n 1) k))))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> natural
(define (binomial n k)
  (/ (factorial n) (* (factorial k) (factorial (- n k)))))
;;; predecir
(binomial 6 3)                                 ; ⇒ 20
; Una heladería con 6 gustos: hay 20 potes distintos de 3 gustos, sin importar el orden.
(elemento-de-pascal 6 3)                       ; ⇒ 20
; El mismo número, en el centro de la fila 6 del triángulo.
(sumas-de-elemento-de-pascal 6 3)              ; ⇒ 19
; El árbol tiene 20 hojas que valen 1, y juntarlas hace 19 sumas.
(factorial 5)                                  ; ⇒ 120
; Las permutaciones de una lista de 5 elementos: 5 maneras de elegir el primero, 4 el segundo, y así.
(binomial 40 20)                               ; ⇒ 137846528820
; binomial lo calcula al instante. elemento-de-pascal sumaría 137 846 528 820 unos, uno por hoja.
;;; clasificar
; ¿Cómo crece cada cantidad?
; opciones: constante, lineal, cuadrático, exponencial, más que exponencial
"Las multiplicaciones de (binomial n k), según n." ; ⇒ lineal
; Son 2n + 1, sea cual sea k.
"Las multiplicaciones de (binomial-por-productos n k), con n fijo, según k." ; ⇒ lineal
; Son 2k: no dependen de n.
"Las sumas de (elemento-de-pascal (* 2 k) k), según k." ; ⇒ exponencial
; C(2k, k) - 1: de k a k + 1, el número se multiplica casi por 4.
"Las combinaciones de 2 elementos de una lista de n." ; ⇒ cuadrático
; C(n, 2) = n(n - 1)/2.
"Las permutaciones de una lista de n elementos." ; ⇒ más que exponencial
; n! crece más rápido que c^n para cualquier constante c: de n a n + 1 se multiplica por n + 1, cada vez más.
;;; clasificar
; ¿Cuántos pares (fila, columna) distintos recibe elemento-de-pascal mientras calcula (elemento-de-pascal 40 20)?
; opciones: 41, 440, 861, 137846528820
"Pares distintos en el árbol de (elemento-de-pascal 40 20)" ; ⇒ 440
; Un subproblema es cuántos de los primeros objetos se eligieron (de 0 a 20) y cuántos se descartaron (de 0 a 20): 21 · 21 = 441 combinaciones, menos la de 20 y 20, a la que no se llega porque las dos de antes ya son bordes.
