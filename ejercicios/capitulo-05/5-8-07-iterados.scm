; fuentes: ML-6.146
;;; propuesto
; A. iterados: recibe una función f, un valor x y un natural n, y
;    devuelve la lista de largo n que empieza en x y sigue con (f x),
;    (f (f x)), …: cada elemento es f aplicada al anterior.
;    (iterados (lambda (k) (* 3 k)) 1 5)       ; ⇒ (1 3 9 27 81)
;    (iterados cdr '(a b c) 3)                 ; ⇒ ((a b c) (b c) (c))
; B. potencias-de-dos: las n primeras potencias de 2, desde 2⁰ = 1.
;    (potencias-de-dos 4)                      ; ⇒ (1 2 4 8)
; C. sucesion-de-collatz: los primeros largo términos de la sucesión de
;    Collatz que empieza en n (sección 2.6), con paso-de-collatz.
;    (sucesion-de-collatz 6 9)                 ; ⇒ (6 3 10 5 16 8 4 2 1)
; D. intervalo, el de la sección 3.6, con iterados: la lista de los
;    enteros de m a n, vacía si m > n.
;    (intervalo 3 7)                           ; ⇒ (3 4 5 6 7)
; B, C y D no se llaman a sí mismas: cada una es una llamada a iterados.

; De los ejemplos 5-7-construccion-condicional y 5-8-map-como-ecuacion.
; firma: natural -> natural
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

(define (iterados f x n)
  ...)

; firma: natural -> (lista-de natural)
(define (potencias-de-dos n)
  ...)

; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (sucesion-de-collatz n largo)
  ...)

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  ...)
;;; solucion
; firma: natural -> natural
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; A. La lista empieza en x, y el resto es la de largo n - 1 que empieza
; en (f x).
; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (if (= n 0)
      '()
      (cons x (iterados f (f x) (- n 1)))))

; B. Duplicar, desde 1.
; firma: natural -> (lista-de natural)
(define (potencias-de-dos n)
  (iterados (lambda (k) (* 2 k)) 1 n))

; C. El paso de Collatz, desde n.
; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (sucesion-de-collatz n largo)
  (iterados paso-de-collatz n largo))

; D. De m a n hay n - m + 1 enteros; si m > n, ninguno.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (iterados sucesor m (max 0 (+ (- n m) 1))))
;;; alternativa mapeando-el-resto
; La ecuación de MacLennan: los iterados de x son x seguido de f
; aplicada a cada uno de los n - 1 primeros iterados de x.
; firma: natural -> natural
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (if (= n 0)
      '()
      (cons x (map f (iterados f x (- n 1))))))

; firma: natural -> (lista-de natural)
(define (potencias-de-dos n)
  (iterados (lambda (k) (* 2 k)) 1 n))

; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (sucesion-de-collatz n largo)
  (iterados paso-de-collatz n largo))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (iterados sucesor m (max 0 (+ (- n m) 1))))
;;; alternativa de-cola
; Un proceso iterativo: la lista se junta al revés, con el valor actual
; y los que faltan, y se da vuelta al final.
; firma: natural -> natural
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (let juntar ((actual x) (faltan n) (hechos '()))
    (if (= faltan 0)
        (reverse hechos)
        (juntar (f actual) (- faltan 1) (cons actual hechos)))))

; firma: natural -> (lista-de natural)
(define (potencias-de-dos n)
  (iterados (lambda (k) (* 2 k)) 1 n))

; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (sucesion-de-collatz n largo)
  (iterados paso-de-collatz n largo))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (iterados sucesor m (max 0 (+ (- n m) 1))))
;;; alternativa con-repetida
; El elemento k es f aplicada k veces a x: la lista de los
; ((repetida f k) x) para k de 0 a n - 1. Repite trabajo: cada elemento
; vuelve a empezar desde x.
; firma: natural -> natural
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; De la sección 3.6, con su propia recursión.
; firma: entero entero -> (lista-de entero)
(define (enteros-entre m n)
  (if (> m n)
      '()
      (cons m (enteros-entre (+ m 1) n))))

; Del ejemplo 5-8-version-repetida.
; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x)
    (if (= n 0)
        x
        ((repetida f (- n 1)) (f x)))))

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (map (lambda (k) ((repetida f k) x))
       (enteros-entre 0 (- n 1))))

; firma: natural -> (lista-de natural)
(define (potencias-de-dos n)
  (iterados (lambda (k) (* 2 k)) 1 n))

; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (sucesion-de-collatz n largo)
  (iterados paso-de-collatz n largo))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (iterados sucesor m (max 0 (+ (- n m) 1))))
;;; pruebas
(probar "A: el triple, cinco veces" (iterados (lambda (k) (* 3 k)) 1 5) '(1 3 9 27 81))
(probar "A: largo cero" (iterados (lambda (k) (* 3 k)) 1 0) '())
(probar "A: largo uno, solo x" (iterados - 5 1) '(5))
(probar "A: colas de una lista" (iterados cdr '(a b c) 3) '((a b c) (b c) (c)))
(probar "A: restar 4" (iterados (lambda (k) (- k 4)) 10 4) '(10 6 2 -2))
(probar "A: cadenas" (iterados (lambda (s) (string-append s "a")) "" 3) '("" "a" "aa"))
(probar "A: el largo es n" (length (iterados (lambda (k) (+ k 1)) 0 200)) 200)
(probar "A: el elemento k es f aplicada k veces a x"
        (let ((f (lambda (n) (+ (* 2 n) 1))))
          (let ((l (iterados f 0 6)))
            (map (lambda (k)
                   (= (list-ref l k)
                      (let aplicada ((y 0) (j k))
                        (if (= j 0) y (aplicada (f y) (- j 1))))))
                 '(0 1 2 3 4 5))))
        '(#t #t #t #t #t #t))
(probar "B: cuatro potencias" (potencias-de-dos 4) '(1 2 4 8))
(probar "B: ninguna" (potencias-de-dos 0) '())
(probar "B: la décima es 512" (list-ref (potencias-de-dos 10) 9) 512)
(probar "C: desde 6" (sucesion-de-collatz 6 9) '(6 3 10 5 16 8 4 2 1))
(probar "C: desde 7, ocho términos" (sucesion-de-collatz 7 8) '(7 22 11 34 17 52 26 13))
(probar "C: después de 1 vuelve a empezar" (sucesion-de-collatz 1 5) '(1 4 2 1 4))
(probar "C: desde 27 se llega a 1 en el término 112"
        (list-ref (sucesion-de-collatz 27 112) 111)
        1)
(probar "D: de 3 a 7" (intervalo 3 7) '(3 4 5 6 7))
(probar "D: un solo entero" (intervalo -2 -2) '(-2))
(probar "D: vacío si m > n" (intervalo 5 2) '())
(probar "D: con negativos" (intervalo -1 2) '(-1 0 1 2))
(probar-error "A: f no sirve para el segundo" (iterados car '(a) 3))
;;; escribir
; La firma, como una lista citada, con la notación de las firmas del
; curso: variables de tipo a, b…, (t -> u) para una función de un
; argumento, (lista-de t) para una lista.
; ? La firma de iterados.
'((a -> a) a natural -> (lista-de a))
; f se aplica a x, y después a lo que devuelve: su resultado tiene que poder ser su argumento, así que f es (a -> a), y x es de tipo a. n es el largo: un natural. Todos los elementos de la lista son del tipo de x.
