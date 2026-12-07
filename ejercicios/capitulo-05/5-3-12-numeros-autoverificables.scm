; fuentes: CA-ej-numeros-autoverificables, CA-5.10, CA-5.11, FRSF-fos2023-verificador
;;; propuesto
; Un número se escribe como la lista de sus cifras, en el orden en que se
; lee: 2026 es (2 0 2 6). Las posiciones se cuentan desde la derecha y
; empiezan en 1: en (2 0 2 6), el 6 está en la posición 1 y el primer 2,
; en la 4. Un número es válido para f y m si la suma de (f i d), sobre
; cada cifra d en la posición i, es divisible por m.
; A. suma-de-cifras-divisible-por-17?: si la suma de las cifras es
;    divisible por 17.
; B. verificador: recibe f y m y devuelve el predicado que dice si una
;    lista de cifras es válida para ellos.
; C. isbn-valido?: el verificador de un código de libro de diez cifras,
;    con f(i, d) = i·d y m = 11, en una línea con verificador. La última
;    cifra del código puede ser una X, que vale 10: en la lista va un 10.
; (suma-de-cifras-divisible-por-17? '(9 8 0 9 8)) ; ⇒ #t
; ((verificador (lambda (i d) d) 3) '(1 2 3)) ; ⇒ #t
; (isbn-valido? '(9 5 0 4 7 1 3 8 2 3)) ; ⇒ #t

; firma: (lista-de natural) -> booleano
(define (suma-de-cifras-divisible-por-17? cifras)
  ...)

; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  ...)

; firma: (lista-de natural) -> booleano
(define isbn-valido?
  ...)
;;; solucion
; firma: (lista-de natural) -> booleano
(define (suma-de-cifras-divisible-por-17? cifras)
  (= 0 (remainder (apply + cifras) 17)))

; La suma recorre las cifras al revés, de la posición 1 en adelante: i
; sube de a uno mientras se avanza. La lambda recibe el número; f y m ya
; quedaron fijos al llamar a verificador.
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma-desde i cifras-al-reves)
    (if (null? cifras-al-reves)
        0
        (+ (f i (car cifras-al-reves))
           (suma-desde (+ i 1) (cdr cifras-al-reves)))))
  (lambda (cifras)
    (= 0 (remainder (suma-desde 1 (reverse cifras)) m))))

; firma: (lista-de natural) -> booleano
(define isbn-valido? (verificador * 11))
;;; alternativa por-largo
; firma: (lista-de natural) -> booleano
(define (suma-de-cifras-divisible-por-17? cifras)
  ((verificador (lambda (i d) d) 17) cifras))

; Sin dar vuelta la lista: la posición de la primera cifra es el largo
; de la lista, porque se cuenta desde la derecha.
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma cifras)
    (if (null? cifras)
        0
        (+ (f (length cifras) (car cifras))
           (suma (cdr cifras)))))
  (lambda (cifras)
    (= 0 (remainder (suma cifras) m))))

; firma: (lista-de natural) -> booleano
(define isbn-valido? (verificador * 11))
;;; alternativa con-map
; firma: (lista-de natural) -> booleano
(define (suma-de-cifras-divisible-por-17? cifras)
  ((verificador (lambda (i d) d) 17) cifras))

; Las posiciones 1, 2, ..., n, para recorrerlas con map junto a las
; cifras dadas vuelta.
; firma: natural -> (lista-de natural-positivo)
(define (posiciones-hasta n)
  (if (= n 0)
      '()
      (append (posiciones-hasta (- n 1)) (list n))))

; map con dos listas aplica f a cada posición con su cifra, y apply +
; suma los términos.
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (lambda (cifras)
    (= 0 (remainder (apply + (map f
                                  (posiciones-hasta (length cifras))
                                  (reverse cifras)))
                    m))))

; firma: (lista-de natural) -> booleano
(define isbn-valido? (verificador * 11))
;;; pruebas
(probar "A: 9+8+0+9+8 = 34" (suma-de-cifras-divisible-por-17? '(9 8 0 9 8)) #t)
(probar "A: 8+9 = 17" (suma-de-cifras-divisible-por-17? '(8 9)) #t)
(probar "A: 9+9+9+8 = 35" (suma-de-cifras-divisible-por-17? '(9 9 9 8)) #f)
(probar "A: una cifra que no es 0" (suma-de-cifras-divisible-por-17? '(7)) #f)
(probar "A: el 0" (suma-de-cifras-divisible-por-17? '(0)) #t)
(probar "B: la suma de las cifras, por 3" ((verificador (lambda (i d) d) 3) '(1 2 3)) #t)
(probar "B: la suma de las cifras, por 3, no" ((verificador (lambda (i d) d) 3) '(1 2 4)) #f)
(probar "B: solo cuenta la posición 1 (la de la derecha)"
        ((verificador (lambda (i d) (if (= i 1) d 0)) 10) '(3 0))
        #t)
(probar "B: la posición 1 es la última de la lista"
        ((verificador (lambda (i d) (if (= i 1) d 0)) 10) '(0 3))
        #f)
(probar "B: solo las posiciones: 1+2+3+4+5 = 15"
        ((verificador (lambda (i d) i) 5) '(0 0 0 0 0))
        #t)
(probar "B: términos negativos"
        ((verificador (lambda (i d) (- d)) 4) '(1 3))
        #t)
(probar "B: dos verificadores a la vez, cada uno con su f y su m"
        (let ((por-7 (verificador (lambda (i d) d) 7))
              (pesado-por-5 (verificador * 5)))
          (list (por-7 '(3 4)) (pesado-por-5 '(3 3)) (por-7 '(1 4)) (pesado-por-5 '(1 3))))
        '(#t #f #f #t))
(probar "B: el resultado es un procedimiento" (procedure? (verificador * 11)) #t)
(probar "C: un código válido" (isbn-valido? '(9 5 0 4 7 1 3 8 2 3)) #t)
(probar "C: otro código válido" (isbn-valido? '(8 4 7 2 1 6 3 0 5 9)) #t)
(probar "C: con una X al final" (isbn-valido? '(7 1 4 2 5 8 3 6 9 10)) #t)
(probar "C: una cifra cambiada" (isbn-valido? '(9 5 0 4 7 1 3 8 2 4)) #f)
(probar "C: dos cifras vecinas intercambiadas" (isbn-valido? '(9 5 0 4 1 7 3 8 2 3)) #f)
(probar "C: otro código, con una cifra cambiada" (isbn-valido? '(6 0 3 1 2 9 4 8 7 1)) #f)
