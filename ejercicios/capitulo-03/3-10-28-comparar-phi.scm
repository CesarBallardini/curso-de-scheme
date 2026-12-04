; fuentes: L99-P38
;;; propuesto
; Cada cuenta dice cuántas divisiones hace su función: cada remainder y
; cada quotient es una división.
; divisiones-de-mcd: las de (mcd a b).
; divisiones-de-phi: las de (phi m), sumando las de cada mcd que pide.
; divisiones-de-phi-mejorada: las de (phi-mejorada m), del ejercicio
; 3-10-27, que factoriza con factores-primos y después agrupa los
; factores y multiplica, sin dividir.
; divisiones-de-mcd-por-divisores: las de (mcd-por-divisores a b).
; (divisiones-de-mcd 12 18) ; ⇒ 3
; (divisiones-de-phi 10) ; ⇒ 27
; (divisiones-de-phi-mejorada 360) ; ⇒ 15

; Ya están escritas: phi, del ejercicio 2-7-14, con mcd (2-6-18);
; factores-primos, del ★ 3-7-02, que usa phi-mejorada (ejercicio
; 3-10-27); y mcd-por-divisores, del ejercicio 3-8-19.
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero numero -> numero
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((coprimos? r m) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))

; firma: numero -> numero
(define (phi m)
  (coprimos-hasta m m))

; factores-primos: los factores primos de n, repetidos, en orden.
; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (cond ((= n 1) '())
        ((= (remainder n d) 0)
         (cons d (factores-desde (quotient n d) d)))
        (else (factores-desde n (+ d 1)))))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))

; mcd-por-divisores: el mayor de los divisores comunes.
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; La intersección nunca es vacía: 1 divide a los dos.
; firma: natural natural -> natural
(define (mcd-por-divisores a b)
  (maximo (interseccion (divisores a) (divisores b))))

; firma: natural natural -> natural
(define (divisiones-de-mcd a b)
  ...)

; firma: natural -> natural
(define (divisiones-de-phi m)
  ...)

; firma: natural -> natural
(define (divisiones-de-phi-mejorada m)
  ...)

; firma: natural natural -> natural
(define (divisiones-de-mcd-por-divisores a b)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero numero -> numero
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((coprimos? r m) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))

; firma: numero -> numero
(define (phi m)
  (coprimos-hasta m m))

; factores-primos: los factores primos de n, repetidos, en orden.
; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (cond ((= n 1) '())
        ((= (remainder n d) 0)
         (cons d (factores-desde (quotient n d) d)))
        (else (factores-desde n (+ d 1)))))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))

; mcd-por-divisores: el mayor de los divisores comunes.
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; La intersección nunca es vacía: 1 divide a los dos.
; firma: natural natural -> natural
(define (mcd-por-divisores a b)
  (maximo (interseccion (divisores a) (divisores b))))

; Una división por paso: el remainder de cada llamada con b distinto de 0.
; firma: natural natural -> natural
(define (divisiones-de-mcd a b)
  (if (= b 0)
      0
      (+ 1 (divisiones-de-mcd b (remainder a b)))))

; Las de cada mcd que pide coprimos?, de r hasta 1.
; firma: natural natural -> natural
(define (divisiones-de-coprimos-hasta r m)
  (if (zero? r)
      0
      (+ (divisiones-de-mcd r m)
         (divisiones-de-coprimos-hasta (- r 1) m))))

; firma: natural -> natural
(define (divisiones-de-phi m)
  (divisiones-de-coprimos-hasta m m))

; Cada candidato que no divide cuesta un remainder; uno que divide, un
; remainder y un quotient.
; firma: natural natural -> natural
(define (divisiones-de-factores-desde n d)
  (cond ((= n 1) 0)
        ((= (remainder n d) 0)
         (+ 2 (divisiones-de-factores-desde (quotient n d) d)))
        (else (+ 1 (divisiones-de-factores-desde n (+ d 1))))))

; Agrupar los factores y aplicar la fórmula no divide: todas las
; divisiones son las de factorizar.
; firma: natural -> natural
(define (divisiones-de-phi-mejorada m)
  (divisiones-de-factores-desde m 2))

; Un remainder por candidato, de d a k.
; firma: natural natural natural -> natural
(define (divisiones-de-divisores-entre n d k)
  (if (> d k)
      0
      (+ 1 (divisiones-de-divisores-entre n (+ d 1) k))))

; Los divisores de a y los de b; intersecar y buscar el máximo comparan,
; pero no dividen.
; firma: natural natural -> natural
(define (divisiones-de-mcd-por-divisores a b)
  (+ (divisiones-de-divisores-entre a 1 a)
     (divisiones-de-divisores-entre b 1 b)))
;;; alternativa de-cola-y-con-formula
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero numero -> numero
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((coprimos? r m) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))

; firma: numero -> numero
(define (phi m)
  (coprimos-hasta m m))

; factores-primos: los factores primos de n, repetidos, en orden.
; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (cond ((= n 1) '())
        ((= (remainder n d) 0)
         (cons d (factores-desde (quotient n d) d)))
        (else (factores-desde n (+ d 1)))))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))

; mcd-por-divisores: el mayor de los divisores comunes.
; firma: natural natural natural -> (lista-de natural)
(define (divisores-entre n d k)
  (cond ((> d k) '())
        ((= (remainder n d) 0) (cons d (divisores-entre n (+ d 1) k)))
        (else (divisores-entre n (+ d 1) k))))

; firma: natural -> (lista-de natural)
(define (divisores n)
  (divisores-entre n 1 n))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; La intersección nunca es vacía: 1 divide a los dos.
; firma: natural natural -> natural
(define (mcd-por-divisores a b)
  (maximo (interseccion (divisores a) (divisores b))))

; divisiones-de-mcd-iterativa: la misma cuenta, con un let con nombre que
; lleva los dos números y las divisiones hechas.
; firma: natural natural -> natural
(define (divisiones-de-mcd a b)
  (let paso ((x a) (y b) (hechas 0))
    (if (= y 0)
        hechas
        (paso y (remainder x y) (+ hechas 1)))))

; firma: natural natural -> natural
(define (divisiones-de-phi m)
  (let sumar ((r m) (total 0))
    (if (zero? r)
        total
        (sumar (- r 1) (+ total (divisiones-de-mcd r m))))))

; firma: natural natural -> natural
(define (divisiones-de-factores-desde n d)
  (cond ((= n 1) 0)
        ((= (remainder n d) 0)
         (+ 2 (divisiones-de-factores-desde (quotient n d) d)))
        (else (+ 1 (divisiones-de-factores-desde n (+ d 1))))))

; firma: natural -> natural
(define (divisiones-de-phi-mejorada m)
  (divisiones-de-factores-desde m 2))

; La forma cerrada: divisores-entre prueba cada candidato de 1 a n con
; un remainder, n divisiones, y no hace falta recorrer nada para
; contarlas.
; firma: natural natural -> natural
(define (divisiones-de-mcd-por-divisores a b)
  (+ a b))
;;; pruebas
(probar "divisiones-de-mcd: (mcd 12 18)" (divisiones-de-mcd 12 18) 3)
(probar "divisiones-de-mcd: con b = 0" (divisiones-de-mcd 7 0) 0)
(probar "divisiones-de-mcd: dos Fibonacci seguidos, el peor caso"
        (list (divisiones-de-mcd 89 55) (divisiones-de-mcd 55 89))
        '(9 10))
(probar "divisiones-de-mcd: 1071 y 462" (divisiones-de-mcd 1071 462) 3)
(probar "divisiones-de-phi: 10" (divisiones-de-phi 10) 27)
(probar "divisiones-de-phi: 360" (divisiones-de-phi 360) 1882)
(probar "divisiones-de-phi: cinco cifras" (divisiones-de-phi 10800) 86106)
(probar "divisiones-de-phi-mejorada: 360 = 2^3 3^2 5"
        (divisiones-de-phi-mejorada 360)
        15)
(probar "divisiones-de-phi-mejorada: cinco cifras" (divisiones-de-phi-mejorada 10800) 21)
(probar "divisiones-de-phi-mejorada: un primo p cuesta p"
        (map divisiones-de-phi-mejorada '(2 97 10007))
        '(2 97 10007))
(probar "divisiones-de-phi-mejorada: 2^k cuesta 2k"
        (map divisiones-de-phi-mejorada '(2 1024 65536))
        '(2 20 32))
(probar "divisiones-de-phi-mejorada: 1 no divide" (divisiones-de-phi-mejorada 1) 0)
(probar "divisiones-de-mcd-por-divisores: a + b"
        (list (divisiones-de-mcd-por-divisores 1071 462) (divisiones-de-mcd-por-divisores 12 18))
        '(1533 30))
(probar "mcd-por-divisores frente a Euclides, con 1071 y 462"
        (list (mcd-por-divisores 1071 462) (mcd 1071 462)
              (divisiones-de-mcd-por-divisores 1071 462) (divisiones-de-mcd 1071 462))
        '(21 21 1533 3))
;;; clasificar
; opciones: constante, logarítmico, lineal, n log n, cuadrático, exponencial
"Las divisiones de (mcd a b), con b menor que a, en el peor caso, según a" ; ⇒ logarítmico
; Cada dos pasos de Euclides el resto queda en menos de la mitad. El peor caso son dos números de Fibonacci seguidos, y aun así (mcd 89 55) divide 9 veces.
"Las divisiones de (mcd-por-divisores a b), según a + b" ; ⇒ lineal
; Prueba cada candidato de 1 a a y de 1 a b: a + b divisiones, se repartan como se repartan.
"Las divisiones de (phi m), según m" ; ⇒ n log n
; Un mcd por cada r de 1 a m, y cada mcd, del orden de log m divisiones.
"Las divisiones de (phi-mejorada m) cuando m es primo" ; ⇒ lineal
; factores-primos prueba todos los candidatos de 2 a m antes de encontrar el único factor: m divisiones.
"Las divisiones de (phi-mejorada m) cuando m es una potencia de 2" ; ⇒ logarítmico
; Cada factor 2 cuesta dos divisiones, y hay log2 m factores: para 65 536, 32.
