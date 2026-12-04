; fuentes: UCO-P4-E8, UCO-P4-E9, UCO-P4-E10
;;; propuesto
; primo?, del ejercicio 2-5-02, ya está escrita.
; primos-de: los primos de una lista de enteros, en el orden en que están.
; primos-de-los-argumentos: lo mismo, pero los números llegan como
; argumentos sueltos, tantos como se quiera (sección 1.5).
; primos-entre-cotas: recibe dos cotas, desde y hasta, y después números
; sueltos; devuelve los primos de esos números que están entre las cotas,
; las dos incluidas.
; (primos-de '(4 7 9 11)) ; ⇒ (7 11)
; (primos-de-los-argumentos 4 7 9 11) ; ⇒ (7 11)
; (primos-entre-cotas 5 10 2 3 5 7 11) ; ⇒ (5 7)

; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: (lista-de numero) -> (lista-de numero)
(define (primos-de l)
  ...)

; firma: numero ... -> (lista-de numero)
(define (primos-de-los-argumentos . numeros)
  ...)

; firma: numero numero numero ... -> (lista-de numero)
(define (primos-entre-cotas desde hasta . numeros)
  ...)
;;; solucion
; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: (lista-de numero) -> (lista-de numero)
(define (primos-de l)
  (cond ((null? l) '())
        ((primo? (car l)) (cons (car l) (primos-de (cdr l))))
        (else (primos-de (cdr l)))))

; firma: numero ... -> (lista-de numero)
(define (primos-de-los-argumentos . numeros)
  (primos-de numeros))

; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (primos-en-rango desde hasta l)
  (cond ((null? l) '())
        ((and (<= desde (car l) hasta) (primo? (car l)))
         (cons (car l) (primos-en-rango desde hasta (cdr l))))
        (else (primos-en-rango desde hasta (cdr l)))))

; firma: numero numero numero ... -> (lista-de numero)
(define (primos-entre-cotas desde hasta . numeros)
  (primos-en-rango desde hasta numeros))
;;; pruebas
(probar "primos-de: dos de cuatro" (primos-de '(4 7 9 11)) '(7 11))
(probar "primos-de: ninguno" (primos-de '(0 1 4 6)) '())
(probar "primos-de: la vacía" (primos-de '()) '())
(probar "primos-de: con repetidos y en desorden" (primos-de '(13 2 13 10)) '(13 2 13))
(probar "argumentos sueltos" (primos-de-los-argumentos 4 7 9 11) '(7 11))
(probar "ningún argumento" (primos-de-los-argumentos) '())
(probar "uno solo" (primos-de-los-argumentos 97) '(97))
(probar "entre cotas" (primos-entre-cotas 5 10 2 3 5 7 11) '(5 7))
(probar "entre cotas: sin números" (primos-entre-cotas 1 100) '())
(probar "entre cotas: las cotas se incluyen" (primos-entre-cotas 3 7 3 7 9) '(3 7))
(probar "entre cotas: con apply sobre una lista"
        (apply primos-entre-cotas 10 20 '(11 12 13 23))
        '(11 13))
