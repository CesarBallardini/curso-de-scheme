; fuentes: 61A-H2.1a, 61A-H2.1b, 61A-H2.1c, PY-fa22-hw08.accumulate
;;; propuesto
; sumatoria (de la sección 5.2) y primo? (del ejercicio 2-5-02) ya están
; escritas.
; A. productoria: el producto (termino a) (termino (siguiente a)) ...
;    de los valores que no pasan de b; el de ninguno es 1.
; B. factorial, con productoria y sin recursión.
; C. acumulacion: como sumatoria y productoria, con la operación op y el
;    valor de ninguno, inicial, como argumentos. Las cuentas se anidan
;    como en sumatoria: (op (termino a) (op ... inicial)).
; D. acumulacion-filtrada: como acumulacion, pero solo con los valores
;    i que cumplen pasa?; los demás se saltean.
; E. suma-de-primos: la suma de los primos entre a y b, con
;    acumulacion-filtrada y sin recursión.
; F. producto-de-coprimos: el producto de los enteros positivos menores
;    que n que no tienen divisores comunes con n (su gcd con n es 1),
;    con acumulacion-filtrada y sin recursión.
; (productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) 5)          ; ⇒ 120
; (factorial 6)                                                   ; ⇒ 720
; (acumulacion + 0 (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 4) ; ⇒ 30
; (suma-de-primos 10 20)                                          ; ⇒ 60
; (producto-de-coprimos 10)                                       ; ⇒ 189

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (productoria termino a siguiente b)
  ...)

; firma: natural -> natural
(define (factorial n)
  ...)

; firma: (b c -> c) c (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion op inicial termino a siguiente b)
  ...)

; firma: (b c -> c) c (entero -> booleano) (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion-filtrada op inicial pasa? termino a siguiente b)
  ...)

; firma: entero entero -> natural
(define (suma-de-primos a b)
  ...)

; firma: natural-positivo -> natural-positivo
(define (producto-de-coprimos n)
  ...)
;;; solucion
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; La sumatoria con dos cambios: 1 en lugar de 0, * en lugar de +.
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (productoria termino a siguiente b)
  (if (> a b)
      1
      (* (termino a)
         (productoria termino (siguiente a) siguiente b))))

; firma: natural -> natural
(define (factorial n)
  (productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) n))

; Los dos cambios pasan a ser parámetros.
; firma: (b c -> c) c (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion op inicial termino a siguiente b)
  (if (> a b)
      inicial
      (op (termino a)
          (acumulacion op inicial termino (siguiente a) siguiente b))))

; Un valor que no pasa no aporta nada: el resultado es el del resto.
; firma: (b c -> c) c (entero -> booleano) (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion-filtrada op inicial pasa? termino a siguiente b)
  (cond ((> a b) inicial)
        ((pasa? a)
         (op (termino a)
             (acumulacion-filtrada op inicial pasa? termino (siguiente a) siguiente b)))
        (else (acumulacion-filtrada op inicial pasa? termino (siguiente a) siguiente b))))

; firma: entero entero -> natural
(define (suma-de-primos a b)
  (acumulacion-filtrada + 0 primo? (lambda (i) i) a (lambda (i) (+ i 1)) b))

; firma: natural-positivo -> natural-positivo
(define (producto-de-coprimos n)
  (acumulacion-filtrada * 1
                        (lambda (i) (= (gcd i n) 1))
                        (lambda (i) i)
                        1 (lambda (i) (+ i 1)) (- n 1)))
;;; alternativa con-plegado
; Las acumulaciones como tubería, como en el ejemplo
; 5-6-sumatoria-con-plegar: la lista de los valores de i, el filtro, el
; término de cada uno y el plegado.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El intervalo de la sección 3.6, con un paso cualquiera.
; firma: entero (entero -> entero) entero -> (lista-de entero)
(define (valores-desde a siguiente b)
  (if (> a b)
      '()
      (cons a (valores-desde (siguiente a) siguiente b))))

; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: (b c -> c) c (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion op inicial termino a siguiente b)
  (plegar-derecha op inicial (map termino (valores-desde a siguiente b))))

; firma: (b c -> c) c (entero -> booleano) (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion-filtrada op inicial pasa? termino a siguiente b)
  (plegar-derecha op inicial (map termino (filtrar pasa? (valores-desde a siguiente b)))))

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (productoria termino a siguiente b)
  (acumulacion * 1 termino a siguiente b))

; firma: natural -> natural
(define (factorial n)
  (productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) n))

; firma: entero entero -> natural
(define (suma-de-primos a b)
  (acumulacion-filtrada + 0 primo? (lambda (i) i) a (lambda (i) (+ i 1)) b))

; firma: natural-positivo -> natural-positivo
(define (producto-de-coprimos n)
  (acumulacion-filtrada * 1
                        (lambda (i) (= (gcd i n) 1))
                        (lambda (i) i)
                        1 (lambda (i) (+ i 1)) (- n 1)))
;;; alternativa desde-la-filtrada
; La acumulación es la filtrada con un filtro que deja pasar a todos, y
; la productoria, la acumulación con * y 1.
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: (b c -> c) c (entero -> booleano) (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion-filtrada op inicial pasa? termino a siguiente b)
  (cond ((> a b) inicial)
        ((pasa? a)
         (op (termino a)
             (acumulacion-filtrada op inicial pasa? termino (siguiente a) siguiente b)))
        (else (acumulacion-filtrada op inicial pasa? termino (siguiente a) siguiente b))))

; firma: (b c -> c) c (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion op inicial termino a siguiente b)
  (acumulacion-filtrada op inicial (lambda (i) #t) termino a siguiente b))

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (productoria termino a siguiente b)
  (acumulacion * 1 termino a siguiente b))

; firma: natural -> natural
(define (factorial n)
  (productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) n))

; firma: entero entero -> natural
(define (suma-de-primos a b)
  (acumulacion-filtrada + 0 primo? (lambda (i) i) a (lambda (i) (+ i 1)) b))

; firma: natural-positivo -> natural-positivo
(define (producto-de-coprimos n)
  (acumulacion-filtrada * 1
                        (lambda (i) (= (gcd i n) 1))
                        (lambda (i) i)
                        1 (lambda (i) (+ i 1)) (- n 1)))
;;; pruebas
(probar "A: de 1 a 5" (productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) 5) 120)
(probar "A: ninguno da 1" (productoria (lambda (i) i) 3 (lambda (i) (+ i 1)) 2) 1)
(probar "A: cuadrados de 1 a 3" (productoria (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 3) 36)
(probar "A: de dos en dos" (productoria (lambda (i) i) 1 (lambda (i) (+ i 2)) 7) 105)
(probar "A: fracciones que se cancelan"
        (productoria (lambda (k) (/ (+ k 1) k)) 1 (lambda (k) (+ k 1)) 4)
        5)

(probar "B: factorial de 6" (factorial 6) 720)
(probar "B: factorial de 0" (factorial 0) 1)
(probar "B: factorial de 1" (factorial 1) 1)
(probar "B: factorial de 10" (factorial 10) 3628800)

(probar "C: suma de cuadrados" (acumulacion + 0 (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 4) 30)
(probar "C: un producto" (acumulacion * 1 (lambda (i) i) 2 (lambda (i) (+ i 1)) 5) 120)
(probar "C: ninguno da inicial" (acumulacion + 7 (lambda (i) i) 5 (lambda (i) (+ i 1)) 4) 7)
(probar "C: con cons, la lista de términos"
        (acumulacion cons '() (lambda (i) (* 10 i)) 1 (lambda (i) (+ i 1)) 4)
        '(10 20 30 40))
(probar "C: la resta se anida a la derecha"
        (acumulacion - 0 (lambda (i) i) 1 (lambda (i) (+ i 1)) 4)
        -2)
(probar "C: el máximo" (acumulacion max 0 (lambda (i) (remainder (* i 7) 10)) 1 (lambda (i) (+ i 1)) 5) 8)

(probar "D: cuadrados de los impares"
        (acumulacion-filtrada + 0 odd? (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 5)
        35)
(probar "D: todos pasan"
        (acumulacion-filtrada * 1 (lambda (i) #t) (lambda (i) i) 1 (lambda (i) (+ i 1)) 4)
        24)
(probar "D: ninguno pasa"
        (acumulacion-filtrada + 0 negative? (lambda (i) i) 1 (lambda (i) (+ i 1)) 9)
        0)
(probar "D: el filtro mira el valor, no el término"
        (acumulacion-filtrada cons '() even? (lambda (i) (+ i 1)) 1 (lambda (i) (+ i 1)) 6)
        '(3 5 7))

(probar "E: entre 10 y 20" (suma-de-primos 10 20) 60)
(probar "E: entre 1 y 10" (suma-de-primos 1 10) 17)
(probar "E: sin primos" (suma-de-primos 24 28) 0)
(probar "E: los extremos cuentan" (suma-de-primos 7 7) 7)

(probar "F: menores que 10" (producto-de-coprimos 10) 189)
(probar "F: un primo" (producto-de-coprimos 7) 720)
(probar "F: menores que 12" (producto-de-coprimos 12) 385)
(probar "F: el 2" (producto-de-coprimos 2) 1)
