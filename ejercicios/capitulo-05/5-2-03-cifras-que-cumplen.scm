; fuentes: CA-ej-cifras-que-cumplen, CA-5.4, CA-5.5
;;; propuesto
; Las cifras de un entero, con quotient y remainder. El 0 tiene una
; cifra, que es 0, y un negativo tiene las cifras de su opuesto.
; A. cantidad-de-cifras-que: cuántas cifras de n cumplen el predicado p.
; B. Con cantidad-de-cifras-que, en una línea cada una:
;    cuantas-veces-la-cifra y cuantas-impares, del ejercicio 1-8-46, y
;    cantidad-de-cifras, del ejercicio 1-8-06.
; C. cantidad-de-cifras-que-iterativa: la cuenta de A, con un proceso
;    iterativo.
; (cantidad-de-cifras-que odd? 12345) ; ⇒ 3
; (cantidad-de-cifras-que (lambda (c) (= c 6)) 6061966) ; ⇒ 4

; firma: (natural -> booleano) entero -> natural
(define (cantidad-de-cifras-que p n)
  ...)

; firma: natural entero -> natural
(define (cuantas-veces-la-cifra c n)
  ...)

; firma: entero -> natural
(define (cuantas-impares n)
  ...)

; firma: entero -> natural
(define (cantidad-de-cifras n)
  ...)

; firma: (natural -> booleano) entero -> natural
(define (cantidad-de-cifras-que-iterativa p n)
  ...)
;;; solucion
; Un negativo cuenta como su opuesto. Una sola cifra: 1 si cumple p, 0
; si no. Más de una: la última, que es el resto por 10, más las de la
; parte que queda al quitarla.
; firma: (natural -> booleano) entero -> natural
(define (cantidad-de-cifras-que p n)
  (cond ((< n 0) (cantidad-de-cifras-que p (- n)))
        ((< n 10) (if (p n) 1 0))
        (else (+ (if (p (remainder n 10)) 1 0)
                 (cantidad-de-cifras-que p (quotient n 10))))))

; La cifra c es un dato que la lambda usa: cada llamada arma su propio
; predicado.
; firma: natural entero -> natural
(define (cuantas-veces-la-cifra c n)
  (cantidad-de-cifras-que (lambda (cifra) (= cifra c)) n))

; odd? ya es un predicado de un argumento: se pasa tal cual.
; firma: entero -> natural
(define (cuantas-impares n)
  (cantidad-de-cifras-que odd? n))

; Todas las cifras cumplen: el predicado no mira su argumento.
; firma: entero -> natural
(define (cantidad-de-cifras n)
  (cantidad-de-cifras-que (lambda (cifra) #t) n))

; Invariante: cuenta es cuántas de las cifras ya quitadas cumplen p; la
; respuesta es cuenta más las que cumplen entre las cifras de resto.
; firma: (natural -> booleano) entero -> natural
(define (cantidad-de-cifras-que-iterativa p n)
  (let contar ((resto (abs n)) (cuenta 0))
    (if (< resto 10)
        (+ cuenta (if (p resto) 1 0))
        (contar (quotient resto 10)
                (+ cuenta (if (p (remainder resto 10)) 1 0))))))
;;; alternativa como-el-libro
; La forma del libro: una cláusula para la última cifra que cumple y
; otra para la que no, sin el if adentro de la suma. La iterativa, con
; una función auxiliar con nombre en lugar del let con nombre.
; firma: (natural -> booleano) entero -> natural
(define (cantidad-de-cifras-que p n)
  (cond ((< n 0) (cantidad-de-cifras-que p (- n)))
        ((< n 10) (if (p n) 1 0))
        ((p (remainder n 10))
         (+ (cantidad-de-cifras-que p (quotient n 10)) 1))
        (else (cantidad-de-cifras-que p (quotient n 10)))))

; firma: natural entero -> natural
(define (cuantas-veces-la-cifra c n)
  (cantidad-de-cifras-que (lambda (cifra) (= cifra c)) n))

; firma: entero -> natural
(define (cuantas-impares n)
  (cantidad-de-cifras-que odd? n))

; firma: entero -> natural
(define (cantidad-de-cifras n)
  (cantidad-de-cifras-que (lambda (cifra) #t) n))

; Invariante: (cifras-contadas p resto cuenta) es cuenta más cuántas
; cifras de resto cumplen p.
; firma: (natural -> booleano) natural natural -> natural
(define (cifras-contadas p resto cuenta)
  (cond ((< resto 10) (if (p resto) (+ cuenta 1) cuenta))
        ((p (remainder resto 10))
         (cifras-contadas p (quotient resto 10) (+ cuenta 1)))
        (else (cifras-contadas p (quotient resto 10) cuenta))))

; firma: (natural -> booleano) entero -> natural
(define (cantidad-de-cifras-que-iterativa p n)
  (cifras-contadas p (abs n) 0))
;;; pruebas
(probar "A: las impares de 12345" (cantidad-de-cifras-que odd? 12345) 3)
(probar "A: los seis de 6061966" (cantidad-de-cifras-que (lambda (c) (= c 6)) 6061966) 4)
(probar "A: las mayores que 4 en 950172"
        (cantidad-de-cifras-que (lambda (c) (> c 4)) 950172) 3)
(probar "A: los ceros de 10200" (cantidad-de-cifras-que zero? 10200) 3)
(probar "A: el 0 es una cifra par" (cantidad-de-cifras-que even? 0) 1)
(probar "A: el 0 no es impar" (cantidad-de-cifras-que odd? 0) 0)
(probar "A: un negativo, -305" (cantidad-de-cifras-que odd? -305) 2)
(probar "A: ninguna cumple" (cantidad-de-cifras-que (lambda (c) #f) 987) 0)
(probar "A: una cifra que cumple" (cantidad-de-cifras-que (lambda (c) (= c 7)) 7) 1)
(probar "B: (cuantas-veces-la-cifra 7 7177)" (cuantas-veces-la-cifra 7 7177) 3)
(probar "B: (cuantas-veces-la-cifra 0 1007)" (cuantas-veces-la-cifra 0 1007) 2)
(probar "B: (cuantas-veces-la-cifra 0 0)" (cuantas-veces-la-cifra 0 0) 1)
(probar "B: (cuantas-veces-la-cifra 6 1234)" (cuantas-veces-la-cifra 6 1234) 0)
(probar "B: (cuantas-impares 12345)" (cuantas-impares 12345) 3)
(probar "B: (cuantas-impares 0)" (cuantas-impares 0) 0)
(probar "B: (cuantas-impares 2468)" (cuantas-impares 2468) 0)
(probar "B: (cuantas-impares 9)" (cuantas-impares 9) 1)
(probar "B: (cantidad-de-cifras 4721)" (cantidad-de-cifras 4721) 4)
(probar "B: (cantidad-de-cifras 0)" (cantidad-de-cifras 0) 1)
(probar "B: (cantidad-de-cifras 10)" (cantidad-de-cifras 10) 2)
(probar "B: (cantidad-de-cifras -305)" (cantidad-de-cifras -305) 3)
(probar "B: (cantidad-de-cifras 1000000)" (cantidad-de-cifras 1000000) 7)
(probar "C: las impares de 12345" (cantidad-de-cifras-que-iterativa odd? 12345) 3)
(probar "C: los seis de 6061966"
        (cantidad-de-cifras-que-iterativa (lambda (c) (= c 6)) 6061966) 4)
(probar "C: el 0 es una cifra par" (cantidad-de-cifras-que-iterativa even? 0) 1)
(probar "C: el 0 no es impar" (cantidad-de-cifras-que-iterativa odd? 0) 0)
(probar "C: un negativo, -305" (cantidad-de-cifras-que-iterativa odd? -305) 2)
(probar "C: los ceros de 10200" (cantidad-de-cifras-que-iterativa zero? 10200) 3)
(probar "C: todas, en un número de 20 cifras"
        (cantidad-de-cifras-que-iterativa (lambda (c) #t) 12345678901234567890) 20)
