; fuentes: CS017-F07-Proy-Bignum, CS017-F17-Proy-Bignum
;;; propuesto
; Un entero grande es un natural escrito como la lista de sus cifras en
; base 10, de la menos significativa a la más, como los bits del ejercicio
; 3-4-27: 1903 es (3 0 9 1). El cero es la lista vacía, y la última cifra
; de la lista nunca es 0.
; suma-grande: la suma de dos enteros grandes, cifra por cifra, con el
; acarreo como argumento de un auxiliar.
; por-cifra: el producto de un entero grande por una cifra de 0 a 9.
; producto-grande: el producto de dos enteros grandes.
; valor y cifras, ya escritas, pasan de una representación a la otra, para
; probar.
; (suma-grande '(9 9) '(3)) ; ⇒ (2 0 1)
; (producto-grande '(2 1) '(2 1)) ; ⇒ (4 4 1)

; firma: (lista-de cifra) -> numero
(define (valor n)
  (if (null? n)
      0
      (+ (car n) (* 10 (valor (cdr n))))))

; firma: numero -> (lista-de cifra)
(define (cifras k)
  (if (= k 0)
      '()
      (cons (remainder k 10) (cifras (quotient k 10)))))

; firma: (lista-de cifra) (lista-de cifra) -> (lista-de cifra)
(define (suma-grande a b)
  ...)

; firma: (lista-de cifra) cifra -> (lista-de cifra)
(define (por-cifra a d)
  ...)

; firma: (lista-de cifra) (lista-de cifra) -> (lista-de cifra)
(define (producto-grande a b)
  ...)
;;; solucion
; firma: (lista-de cifra) -> numero
(define (valor n)
  (if (null? n)
      0
      (+ (car n) (* 10 (valor (cdr n))))))

; firma: numero -> (lista-de cifra)
(define (cifras k)
  (if (= k 0)
      '()
      (cons (remainder k 10) (cifras (quotient k 10)))))

; primera-o-cero: la primera cifra de n, o 0 si n es el cero.
; firma: (lista-de cifra) -> cifra
(define (primera-o-cero n)
  (if (null? n) 0 (car n)))

; resto-o-vacia: n sin su primera cifra, o la vacía si n es el cero.
; firma: (lista-de cifra) -> (lista-de cifra)
(define (resto-o-vacia n)
  (if (null? n) '() (cdr n)))

; suma-con-acarreo: a + b + acarreo, con el acarreo 0 o 1. En cada
; posición, la cifra es el resto de dividir por 10, y el cociente pasa
; como acarreo a la siguiente.
; firma: (lista-de cifra) (lista-de cifra) numero -> (lista-de cifra)
(define (suma-con-acarreo a b acarreo)
  (if (and (null? a) (null? b))
      (if (= acarreo 0) '() (list acarreo))
      (let ((s (+ (primera-o-cero a) (primera-o-cero b) acarreo)))
        (cons (remainder s 10)
              (suma-con-acarreo (resto-o-vacia a)
                                (resto-o-vacia b)
                                (quotient s 10))))))

; firma: (lista-de cifra) (lista-de cifra) -> (lista-de cifra)
(define (suma-grande a b)
  (suma-con-acarreo a b 0))

; por-cifra-con-acarreo: a por d, más el acarreo, que va de 0 a 8.
; firma: (lista-de cifra) cifra numero -> (lista-de cifra)
(define (por-cifra-con-acarreo a d acarreo)
  (if (null? a)
      (if (= acarreo 0) '() (list acarreo))
      (let ((p (+ (* (car a) d) acarreo)))
        (cons (remainder p 10)
              (por-cifra-con-acarreo (cdr a) d (quotient p 10))))))

; firma: (lista-de cifra) cifra -> (lista-de cifra)
(define (por-cifra a d)
  (if (= d 0)
      '()
      (por-cifra-con-acarreo a d 0)))

; por-diez: n multiplicado por 10, que corre las cifras un lugar. El cero
; sigue siendo la vacía.
; firma: (lista-de cifra) -> (lista-de cifra)
(define (por-diez n)
  (if (null? n) '() (cons 0 n)))

; a por b es a por la primera cifra de b, más diez veces a por el resto
; de b.
; firma: (lista-de cifra) (lista-de cifra) -> (lista-de cifra)
(define (producto-grande a b)
  (if (null? b)
      '()
      (suma-grande (por-cifra a (car b))
                   (por-diez (producto-grande a (cdr b))))))
;;; pruebas
(probar "suma con acarreo final" (suma-grande '(9 9) '(3)) '(2 0 1))
(probar "suma sin acarreo" (suma-grande '(1 2) '(3 4)) '(4 6))
(probar "suma con el cero" (suma-grande '(5 4) '()) '(5 4))
(probar "suma de ceros" (suma-grande '() '()) '())
(probar "suma de largos distintos" (suma-grande '(1) '(9 9 9 9)) '(0 0 0 0 1))
(probar "por una cifra" (por-cifra '(7 3) 9) '(3 3 3))
(probar "por cero" (por-cifra '(7 3) 0) '())
(probar "producto" (producto-grande '(2 1) '(2 1)) '(4 4 1))
(probar "producto por el cero" (producto-grande '(2 1) '()) '())
(probar "producto con una cifra cero en el medio" (producto-grande '(5 2) '(1 0 1)) '(5 2 5 2))
(probar "suma de números grandes"
        (valor (suma-grande (cifras 98765432109876543210) (cifras 12345678901234567890)))
        111111111011111111100)
(probar "producto de números grandes"
        (valor (producto-grande (cifras 123456789123456789) (cifras 987654321987654321)))
        (* 123456789123456789 987654321987654321))
(probar "el resultado no termina en cero"
        (producto-grande (cifras 125) (cifras 8))
        '(0 0 0 1))
