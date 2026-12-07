; fuentes: CHI-EJ-1.11, CHI-EJ-1.12, CHI-EJ-1.13, L6-ej8, CA-5.6, UCO13-P3-E6, UCO-P3-E10, UA06-C5-E1
;;; propuesto
; sumatoria y suma-de-valores, del ejemplo 5-2-sumatoria, y factorial,
; del ejemplo 1-8-factorial, ya escritas. Salvo en E y F, ninguna
; función nueva se llama a sí misma: la recursión la pone sumatoria.
; A. Tres sumas del ejercicio 1-8-10, con sumatoria o suma-de-valores:
;    suma-de-potencias (1^p + 2^p + ... + k^p), suma-telescopica
;    (la suma de 1/(i(i + 1)) para i de 1 a k) y armonica-alternada
;    (1 - 1/2 + 1/3 - ... ± 1/k). Con k = 0, las tres valen 0.
; B. suma-de-pares: la suma de los enteros pares entre a y b, ambos
;    incluidos; vale 0 si no hay ninguno.
; C. Dos valores con suma-de-valores: la suma de los cuadrados de 5 a
;    10 y la de las raíces cuadradas de 10 a 100.
; D. e-por-la-serie: 1/0! + 1/1! + 1/2! + ... + 1/n!, que se acerca
;    al número e a medida que n crece.
; E. sumatoria-iterativa: la misma suma que sumatoria, con un proceso
;    iterativo (un acumulador).
; F. elementos-combinados: (op x1 (op x2 ... (op xn inicial))), los
;    elementos de l combinados con op de derecha a izquierda, empezando
;    por inicial. suma (la suma de una lista de números) y pegadas (la
;    concatenación de una lista de cadenas), de la sección 3.4, como
;    dos casos particulares, en una línea cada una.
; (suma-de-pares 1 10) ; ⇒ 30
; (e-por-la-serie 4) ; ⇒ 65/24
; (elementos-combinados - 0 '(10 3 1)) ; ⇒ 8

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; firma: (entero -> numero) entero entero -> numero
(define (suma-de-valores f a b)
  (sumatoria f a (lambda (i) (+ i 1)) b))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> natural
(define (suma-de-potencias p k)
  ...)

; firma: natural -> racional
(define (suma-telescopica k)
  ...)

; firma: natural -> racional
(define (armonica-alternada k)
  ...)

; firma: entero entero -> entero
(define (suma-de-pares a b)
  ...)

(define suma-de-cuadrados-de-5-a-10 ...)

(define suma-de-raices-de-10-a-100 ...)

; firma: natural -> racional
(define (e-por-la-serie n)
  ...)

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria-iterativa termino a siguiente b)
  ...)

; firma: (a b -> b) b (lista-de a) -> b
(define (elementos-combinados op inicial l)
  ...)

; firma: (lista-de numero) -> numero
(define (suma l)
  ...)

; firma: (lista-de cadena) -> cadena
(define (pegadas l)
  ...)
;;; solucion
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; firma: (entero -> numero) entero entero -> numero
(define (suma-de-valores f a b)
  (sumatoria f a (lambda (i) (+ i 1)) b))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; A. El término de cada suma, como una lambda; el paso es siempre 1.
; La lambda de suma-de-potencias usa la p del parámetro.
; firma: natural natural -> natural
(define (suma-de-potencias p k)
  (suma-de-valores (lambda (i) (expt i p)) 1 k))

; firma: natural -> racional
(define (suma-telescopica k)
  (suma-de-valores (lambda (i) (/ 1 (* i (+ i 1)))) 1 k))

; El signo va en el término: positivo en los impares, negativo en los
; pares.
; firma: natural -> racional
(define (armonica-alternada k)
  (suma-de-valores (lambda (i) (if (odd? i) (/ 1 i) (- (/ 1 i)))) 1 k))

; B. Se empieza en el primer par que no es menor que a, y se avanza de
; 2 en 2.
; firma: entero entero -> entero
(define (suma-de-pares a b)
  (sumatoria (lambda (i) i)
             (if (even? a) a (+ a 1))
             (lambda (i) (+ i 2))
             b))

; C.
(define suma-de-cuadrados-de-5-a-10
  (suma-de-valores (lambda (i) (* i i)) 5 10))

(define suma-de-raices-de-10-a-100
  (suma-de-valores sqrt 10 100))

; D. El término k es 1/k!, y la suma empieza en k = 0.
; firma: natural -> racional
(define (e-por-la-serie n)
  (suma-de-valores (lambda (k) (/ 1 (factorial k))) 0 n))

; E. Invariante: hecho es la suma de los términos ya recorridos, los
; anteriores a i; la suma pedida es hecho más los términos de i a b.
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria-iterativa termino a siguiente b)
  (define (sumada i hecho)
    (if (> i b)
        hecho
        (sumada (siguiente i) (+ hecho (termino i)))))
  (sumada a 0))

; F. La misma forma que suma y pegadas, con lo que cambia, el valor de
; la lista vacía y la operación, como parámetros.
; firma: (a b -> b) b (lista-de a) -> b
(define (elementos-combinados op inicial l)
  (if (null? l)
      inicial
      (op (car l)
          (elementos-combinados op inicial (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma l)
  (elementos-combinados + 0 l))

; firma: (lista-de cadena) -> cadena
(define (pegadas l)
  (elementos-combinados string-append "" l))
;;; alternativa solo-sumatoria
; Sin suma-de-valores: cada suma da su paso, siempre 1, con una lambda.
; La iterativa, con un let con nombre.
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; firma: (entero -> numero) entero entero -> numero
(define (suma-de-valores f a b)
  (sumatoria f a (lambda (i) (+ i 1)) b))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: entero -> entero
(define (sucesor i)
  (+ i 1))

; firma: natural natural -> natural
(define (suma-de-potencias p k)
  (sumatoria (lambda (i) (expt i p)) 1 sucesor k))

; firma: natural -> racional
(define (suma-telescopica k)
  (sumatoria (lambda (i) (/ 1 (* i (+ i 1)))) 1 sucesor k))

; El signo, como (-1)^(i + 1).
; firma: natural -> racional
(define (armonica-alternada k)
  (sumatoria (lambda (i) (/ (expt -1 (+ i 1)) i)) 1 sucesor k))

; firma: entero entero -> entero
(define (suma-de-pares a b)
  (let ((primero (if (even? a) a (+ a 1))))
    (sumatoria (lambda (i) i) primero (lambda (i) (+ i 2)) b)))

(define suma-de-cuadrados-de-5-a-10
  (sumatoria (lambda (i) (* i i)) 5 sucesor 10))

(define suma-de-raices-de-10-a-100
  (sumatoria (lambda (i) (sqrt i)) 10 sucesor 100))

; firma: natural -> racional
(define (e-por-la-serie n)
  (sumatoria (lambda (k) (/ 1 (factorial k))) 0 sucesor n))

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria-iterativa termino a siguiente b)
  (let sumada ((i a) (hecho 0))
    (if (> i b)
        hecho
        (sumada (siguiente i) (+ hecho (termino i))))))

; firma: (a b -> b) b (lista-de a) -> b
(define (elementos-combinados op inicial l)
  (if (null? l)
      inicial
      (op (car l)
          (elementos-combinados op inicial (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma l)
  (elementos-combinados + 0 l))

; firma: (lista-de cadena) -> cadena
(define (pegadas l)
  (elementos-combinados string-append "" l))
;;; pruebas
(probar "A: (suma-de-potencias 2 3)" (suma-de-potencias 2 3) 14)
(probar "A: (suma-de-potencias 3 3)" (suma-de-potencias 3 3) 36)
(probar "A: (suma-de-potencias 1 100)" (suma-de-potencias 1 100) 5050)
(probar "A: (suma-de-potencias 5 0)" (suma-de-potencias 5 0) 0)
(probar "A: (suma-telescopica 3)" (suma-telescopica 3) 3/4)
(probar "A: (suma-telescopica 99)" (suma-telescopica 99) 99/100)
(probar "A: (suma-telescopica 0)" (suma-telescopica 0) 0)
(probar "A: (armonica-alternada 4)" (armonica-alternada 4) 7/12)
(probar "A: (armonica-alternada 3)" (armonica-alternada 3) 5/6)
(probar "A: (armonica-alternada 1)" (armonica-alternada 1) 1)
(probar "A: (armonica-alternada 0)" (armonica-alternada 0) 0)
(probar "B: (suma-de-pares 1 10)" (suma-de-pares 1 10) 30)
(probar "B: (suma-de-pares 2 10)" (suma-de-pares 2 10) 30)
(probar "B: (suma-de-pares 5 9)" (suma-de-pares 5 9) 14)
(probar "B: (suma-de-pares 4 4)" (suma-de-pares 4 4) 4)
(probar "B: (suma-de-pares 3 3), ninguno" (suma-de-pares 3 3) 0)
(probar "B: (suma-de-pares -3 5)" (suma-de-pares -3 5) 4)
(probar "B: (suma-de-pares 10 1), intervalo vacío" (suma-de-pares 10 1) 0)
(probar "C: los cuadrados de 5 a 10" suma-de-cuadrados-de-5-a-10 355)
(probar-aprox "C: las raíces de 10 a 100" suma-de-raices-de-10-a-100 652.156946577112 1e-9)
(probar "D: (e-por-la-serie 0)" (e-por-la-serie 0) 1)
(probar "D: (e-por-la-serie 2)" (e-por-la-serie 2) 5/2)
(probar "D: (e-por-la-serie 4)" (e-por-la-serie 4) 65/24)
(probar "D: (e-por-la-serie 10)" (e-por-la-serie 10) 9864101/3628800)
(probar-aprox "D: (e-por-la-serie 15), cerca de e" (e-por-la-serie 15) 2.718281828459045 1e-12)
(probar "E: los enteros de 1 a 10"
        (sumatoria-iterativa (lambda (i) i) 1 (lambda (i) (+ i 1)) 10) 55)
(probar "E: los cubos de 1 a 3"
        (sumatoria-iterativa (lambda (i) (* i i i)) 1 (lambda (i) (+ i 1)) 3) 36)
(probar "E: la serie de 4 en 4"
        (sumatoria-iterativa (lambda (i) (/ 1 (* i (+ i 2)))) 1 (lambda (i) (+ i 4)) 9)
        1289/3465)
(probar "E: un intervalo vacío"
        (sumatoria-iterativa abs 5 (lambda (i) (+ i 1)) 4) 0)
(probar "E: duplicando el paso: 1 + 2 + 4 + ... + 512"
        (sumatoria-iterativa (lambda (i) i) 1 (lambda (i) (* 2 i)) 1000) 1023)
(probar "E: lo mismo que sumatoria, con 1/k! de 0 a 12"
        (sumatoria-iterativa (lambda (k) (/ 1 (factorial k))) 0 (lambda (k) (+ k 1)) 12)
        (sumatoria (lambda (k) (/ 1 (factorial k))) 0 (lambda (k) (+ k 1)) 12))
(probar "F: (elementos-combinados + 0 '(1 2 3))" (elementos-combinados + 0 '(1 2 3)) 6)
(probar "F: (elementos-combinados * 1 '(2 3 7))" (elementos-combinados * 1 '(2 3 7)) 42)
(probar "F: de derecha a izquierda, con -" (elementos-combinados - 0 '(10 3 1)) 8)
(probar "F: con cons, la misma lista" (elementos-combinados cons '() '(a b c)) '(a b c))
(probar "F: con list, el anidamiento" (elementos-combinados list 'fin '(a b)) '(a (b fin)))
(probar "F: la lista vacía da inicial" (elementos-combinados + 17 '()) 17)
(probar "F: (suma '(3 4 5))" (suma '(3 4 5)) 12)
(probar "F: (suma '())" (suma '()) 0)
(probar "F: (suma '(1/2 1/3 -1))" (suma '(1/2 1/3 -1)) -1/6)
(probar "F: (pegadas '(\"pre\" \"fi\" \"jo\"))" (pegadas '("pre" "fi" "jo")) "prefijo")
(probar "F: (pegadas '())" (pegadas '()) "")
(probar "F: (pegadas '(\"sol\"))" (pegadas '("sol")) "sol")
